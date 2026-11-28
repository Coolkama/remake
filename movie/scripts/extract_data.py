#!/usr/bin/env python3
"""Extract verified structures from Movie's original-tape entry snapshot.

Requires SkoolKit 10.2 and Pillow. Run from any working directory.
This does not claim that every indexed room is reachable or decode all sprites.
"""
import csv
import hashlib
import json
from pathlib import Path

from PIL import Image, ImageDraw
from skoolkit.snapshot import get_snapshot

ROOT = Path(__file__).resolve().parents[1]


def save_json(name, value):
    path = ROOT / 'analysis' / name
    path.write_text(json.dumps(value, indent=2) + '\n')


def main():
    snapshot = ROOT / 'snapshots/movie_original_entry.z80'
    m = get_snapshot(str(snapshot))
    out = ROOT / 'assets'
    (out / 'font').mkdir(parents=True, exist_ok=True)
    (out / 'raw').mkdir(exist_ok=True)

    rooms = []
    address = 0x5B00
    for index in range(256):
        size = m[address]
        assert size and address + size <= 0x695F
        raw = m[address:address + size]
        record = {'id': index, 'id_hex': f'{index:02X}',
                  'address': address, 'address_hex': f'{address:04X}',
                  'length': size, 'raw_hex': bytes(raw).hex(' ')}
        if size >= 3:
            record.update(descriptor=raw[1], flags=raw[2],
                          palette_selector=raw[1] >> 5,
                          template_id=(raw[1] & 31) ^ ((raw[2] & 16) << 1))
        rooms.append(record)
        address += size
    assert address == 0x695F and m[address] == 0
    save_json('room_records.json', {
        'source': snapshot.name, 'base': 0x5B00, 'end_exclusive': address,
        'interpretation': '256 indexed records; reachability is not established. '
                          'Record 00 is a one-byte placeholder. Flags and object '
                          'payloads are only partly decoded.',
        'records': rooms})
    (out / 'raw/room_records_5B00_695E.bin').write_bytes(bytes(m[0x5B00:address]))
    with (ROOT / 'analysis/room_index.csv').open('w', newline='') as f:
        fields = ['id', 'id_hex', 'address_hex', 'length', 'descriptor',
                  'flags', 'palette_selector', 'template_id']
        writer = csv.DictWriter(f, fieldnames=fields, extrasaction='ignore')
        writer.writeheader(); writer.writerows(rooms)

    templates = []
    address = 0x7F00
    while m[address]:
        size = m[address]
        assert size >= 3 and address + size <= 0x7FB5
        templates.append({'id': len(templates), 'address': address,
                          'address_hex': f'{address:04X}', 'length': size,
                          'raw_hex': bytes(m[address:address + size]).hex(' ')})
        address += size
    assert len(templates) == 38 and address == 0x7FB5
    save_json('room_templates.json', templates)
    (out / 'raw/room_templates_7F00_7FB4.bin').write_bytes(bytes(m[0x7F00:address]))

    transitions = []
    address = 0xA01C
    while m[address]:
        source, proposed, destination = m[address:address + 3]
        transitions.append({'address_hex': f'{address:04X}',
                            'from_room': source, 'proposed_room': proposed,
                            'actual_room': destination})
        address += 3
        assert address <= 0xA0A6
    assert len(transitions) == 46
    save_json('transition_remaps.json', {
        'routine': 'E650-E690',
        'rule': 'Candidate room is current room plus +16, -16, +1 or -1 '
                'modulo 256. Matching triples replace that candidate. '
                'This table does not establish which doors can be used.',
        'records': transitions})
    with (ROOT / 'analysis/transition_remaps.csv').open('w', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=list(transitions[0]))
        writer.writeheader(); writer.writerows(transitions)

    # Only the verified SPACE and A-Z glyphs. Each is six stored rows,
    # six significant high bits; a zero is black ink on the white bubble.
    glyphs = []
    atlas = Image.new('RGB', (9 * 74, 3 * 74 + 42), 'white')
    draw = ImageDraw.Draw(atlas)
    draw.text((10, 10), 'MOVIE: extracted 6 x 6 speech font (space and A-Z)', fill='black')
    for code in range(3, 30):
        address = 0x9DEE + 6 * code
        rows = m[address:address + 6]
        char = 'SPACE' if code == 3 else chr(code + 61)
        glyph = Image.new('RGBA', (6, 6), (0, 0, 0, 0))
        for y, bits in enumerate(rows):
            for x in range(6):
                if not bits & (0x80 >> x): glyph.putpixel((x, y), (0, 0, 0, 255))
        filename = f'glyph_{code:02X}_{char}.png'
        glyph.save(out / 'font' / filename)
        glyphs.append({'code': code, 'character': ' ' if code == 3 else char,
                       'address_hex': f'{address:04X}',
                       'rows_hex': bytes(rows).hex(' '), 'file': filename})
        i = code - 3; x = (i % 9) * 74 + 12; y = (i // 9) * 74 + 40
        draw.text((x, y), f'{code:02X} {char}', fill='black')
        scaled = glyph.resize((36, 36), Image.Resampling.NEAREST)
        atlas.paste(scaled, (x, y + 18), scaled)
    atlas.save(out / 'font_atlas.png')
    save_json('font.json', {'glyphs': glyphs, 'row_stride': 6,
                           'note': 'Renderer at 7210 appends a seventh blank row. '
                                   'Control codes and other glyphs are not exported.'})

    def decode(raw):
        return ''.join(' ' if b == 3 else chr(b + 61) if 4 <= b <= 29
                       else f'<{b:02X}>' for b in raw)
    texts = []
    for address in range(0xEC8A, 0xECDB, 9):
        raw = m[address:address + 9]
        texts.append({'address_hex': f'{address:04X}',
                      'raw_hex': bytes(raw).hex(' '), 'decoded': decode(raw)})
    save_json('intro_text.json', {
        'encoding': '03=space; 04..1D=A..Z. Other values remain explicit tokens.',
        'note': 'Intro text only; complete dialogue dictionary not yet recovered. '
                'The on-screen options prompt encodes letter O, whereas the '
                'archived manual says digit 0. Do not silently normalise them.',
        'lines': texts})

    # F07B indexes D000 with an 8-bit ID. Export the full addressable window;
    # zero entries and pointers outside sprite data are NOT valid decoded sprites.
    pointers = []
    for index in range(256):
        address = 0xD000 + 2 * index
        pointer = m[address] + 256 * m[address + 1]
        pointers.append({'index': index, 'pointer': pointer,
                         'pointer_hex': f'{pointer:04X}'})
    save_json('graphics_pointer_window.json', {
        'routine': 'F07B-F087', 'base': 0xD000,
        'note': 'Raw addressable lookup window; validity, runtime updates and '
                'sprite layout are not fully decoded.', 'entries': pointers})

    (out / 'raw/game_memory_5B00_FFFF.bin').write_bytes(bytes(m[0x5B00:]))
    manifest = []
    for folder in ['inputs', 'snapshots']:
        for path in sorted((ROOT / folder).iterdir()):
            if path.is_file():
                data = path.read_bytes()
                manifest.append({'path': str(path.relative_to(ROOT)),
                                 'bytes': len(data),
                                 'sha256': hashlib.sha256(data).hexdigest()})
    save_json('source_manifest.json', manifest)
    print(json.dumps({'room_records': len(rooms), 'templates': len(templates),
                      'remaps': len(transitions), 'font_glyphs': len(glyphs)}))


if __name__ == '__main__':
    main()
