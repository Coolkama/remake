#!/usr/bin/env python3
"""Decode Movie's packed bitmap/mask sprites, including composite frames."""
import json

from PIL import Image, ImageDraw
from movie_binary import ROOT, memory, word, oracle, call


def decode_sprite(m, pointer):
    if not 0x5B00 <= pointer < 0xE000: raise ValueError('pointer outside graphics RAM')
    header, height = m[pointer:pointer + 2]
    width = (header & 7) + 1
    kind = header >> 6
    if not 1 <= height <= 64: raise ValueError('height outside observed sprite range')
    pieces = []
    if kind == 0:
        count = ((header >> 4) & 3) + 1 + ((header >> 3) & 1)
        p = pointer + 2
        for _ in range(count):
            h = m[p]; bitmap = word(m, p + 1); mask = word(m, p + 3)
            pieces.append({'height': h, 'bitmap': bitmap, 'mask': mask})
            p += 5
        if sum(x['height'] for x in pieces) != height:
            raise ValueError('composite heights do not sum to total')
    elif kind == 1:
        pieces = [{'height': height, 'bitmap': pointer + 4, 'mask': word(m, pointer + 2)}]
    elif kind == 2:
        pieces = [{'height': height, 'bitmap': pointer + 2,
                   'mask': pointer + 2 + width * height}]
    else:
        if width not in (1, 2): raise ValueError('unmasked renderer supports one or two bytes')
        pieces = [{'height': height, 'bitmap': pointer + 2, 'mask': None}]
    pixels = []; masks = []
    for piece in pieces:
        n = width * piece['height']; p = piece['bitmap']; q = piece['mask']
        if not n or not 0x5B00 <= p < p + n <= 0xE000:
            raise ValueError('bitmap range invalid')
        if q is not None and not 0x5B00 <= q < q + n <= 0xE000:
            raise ValueError('mask range invalid')
        pixels.extend(m[p:p + n])
        # The Z80 renderer looks stored mask bytes up through the bit-reversal
        # table at 8000. Bitmap bytes are already in their normal bit order.
        masks.extend([int(f'{b:08b}'[::-1], 2) for b in m[q:q + n]]
                     if q is not None else [0] * n)
    return {'pointer': pointer, 'header': header, 'kind': kind, 'width_bytes': width,
            'width': width * 8, 'height': height, 'pieces': pieces,
            'bitmap': pixels, 'mask': masks}


def render_original(pointer, sprite, background=0, flip=0, source=None):
    sim, tracer = oracle(); m = sim.memory
    if source is not None:
        m[:] = source
    width, height = sprite['width_bytes'], sprite['height']
    m[0x9500:0x9600] = [background] * 256
    m[0x8408:0x840E] = [32, width * 8, 32, height,
                        (pointer + 1) & 255, (pointer + 1) >> 8]
    m[0xF23D:0xF241] = [32, 32 + width * 8, 32, 32 + height]
    sim.registers[14] = flip
    call(sim, tracer, 0xF29B, hl=0x8408, bc=0x840C)
    return list(m[0x9500:0x9500 + width * height])


def composite(sprite, background=0, flip_x=False):
    """Reconstruct an aligned draw, independently of the original Z80 renderer."""
    width = sprite['width_bytes']
    result = []
    for offset in range(0, len(sprite['bitmap']), width):
        pixels = sprite['bitmap'][offset:offset + width]
        masks = sprite['mask'][offset:offset + width]
        if flip_x:
            pixels = [int(f'{b:08b}'[::-1], 2) for b in reversed(pixels)]
            masks = [int(f'{b:08b}'[::-1], 2) for b in reversed(masks)]
        result.extend((background & mask) | pixel for pixel, mask in zip(pixels, masks))
    return result


def png(sprite):
    image = Image.new('RGBA', (sprite['width'], sprite['height']))
    for y in range(sprite['height']):
        for x in range(sprite['width']):
            i = y * sprite['width_bytes'] + x // 8; bit = 0x80 >> (x & 7)
            colour = 255 if sprite['bitmap'][i] & bit else 0
            opaque = not sprite['mask'][i] & bit or colour == 255
            image.putpixel((x, y), (colour, colour, colour, 255 if opaque else 0))
    return image


def main():
    m = memory(); records = []; rejected = []
    output = ROOT / 'assets/sprites'; output.mkdir(exist_ok=True)
    for index in range(256):
        p = word(m, 0xD000 + 2 * index)
        if p == 0:
            rejected.append({'id': index, 'pointer': p, 'reason': 'zero pointer'}); continue
        try: sprite = decode_sprite(m, p)
        except ValueError as error:
            rejected.append({'id': index, 'pointer': p, 'reason': str(error)}); continue
        sprite['id'] = index; sprite['id_hex'] = f'{index:02X}'
        sprite['file'] = f'sprite_{index:02X}.png'
        png(sprite).save(output / sprite['file'])
        records.append(sprite)
    for page in range((len(records) + 63) // 64):
        subset = records[page * 64:(page + 1) * 64]
        atlas = Image.new('RGB', (8 * 112, 8 * 148 + 38), '#30343b')
        draw = ImageDraw.Draw(atlas)
        draw.text((12, 12), f'MOVIE original sprites: page {page + 1}', fill='white')
        for i, sprite in enumerate(subset):
            x = (i % 8) * 112 + 8; y = (i // 8) * 148 + 40
            draw.text((x, y), f"{sprite['id_hex']}  {sprite['width']}x{sprite['height']}", fill='white')
            image = png(sprite).resize((sprite['width'] * 2, sprite['height'] * 2), Image.Resampling.NEAREST)
            atlas.paste(image, (x, y + 18), image)
        atlas.save(output / f'contact_sheet_{page + 1:02}.png')
    (ROOT / 'analysis/sprites.json').write_text(json.dumps({
        'source': 'snapshots/movie_original_entry.z80',
        'scope': 'Decodable entries in the D000 lookup window at entry. This is not '
                 'a complete runtime animation catalogue. Some graphics are modified by room loading.',
        'pixel_rule': '(background AND mask) OR bitmap; stored masks are bit-reversed per byte',
        'sprites': records, 'rejected_lookup_slots': rejected}, indent=2) + '\n', encoding='utf-8')
    print(json.dumps({'decoded': len(records), 'rejected': len(rejected)}))


if __name__ == '__main__': main()
