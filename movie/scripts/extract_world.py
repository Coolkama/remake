#!/usr/bin/env python3
"""Decode packed room placements and compare them with the original room loader.

The loader is called in isolation for all 255 non-placeholder IDs. These are
synthetic inspection states, not proof that those rooms are reachable in play.
"""
import hashlib
import json

from movie_binary import ROOT, memory, word, oracle, call
from extract_sprites import composite, decode_sprite, png, render_original


def records(m, base, count):
    result = []; p = base
    for _ in range(count):
        size = m[p]; result.append((p, size)); p += size
    return result


def position(m, p):
    value = m[p]
    if value & 1: return (m[p + 1], m[p + 2], value >> 1), p + 3
    packed = word(m, 0xB846 + value)
    x = ((packed & 63) << 1) + 64
    y = (((packed >> 6) & 63) << 1) + 64
    return (x, y, 32), p + 1


def room_header(m, p, size):
    if size < 3: return None
    flags = m[p + 2]; direction_bytes = (flags >> 5) + 1
    placements = []; q = p + 3 + direction_bytes
    if size > 3:
        for _ in range(flags & 15):
            pos, q = position(m, q); placements.append(pos)
    return {'template_id': (m[p + 1] & 31) ^ ((flags & 16) << 1),
            'palette_selector': m[p + 1] >> 5, 'flags': flags,
            'movable_count': flags & 15, 'initial_placements': placements,
            'direction_bytes': list(m[p + 3:p + 3 + direction_bytes]) if size > 3 else [],
            'object_stream': q if size > 3 else p + size}


def initialise_rooms(m):
    m = list(m)
    for p, size in records(m, 0x5B00, 256):
        h = room_header(m, p, size)
        if not h: continue
        q = h['object_stream']
        for x, y, z in h['initial_placements']:
            assert m[q] != 255, 'Unexpected link among mutable placement slots'
            m[q + 1:q + 4] = [2 * z + 1, x, y]
            q += 4
    return m


def object_stream(m, start, length, path=()):
    if start in path: raise ValueError('Recursive object-list link')
    p = start; end = start + length
    while p < end:
        address = p; kind = m[p]; p += 1
        if kind == 255:
            pointer = word(m, p); size = m[p + 2]; p += 3
            yield from object_stream(m, pointer, size, path + (start,))
        else:
            coords, p = position(m, p)
            yield {'source_address': address, 'source_kind': kind,
                   'x': coords[0], 'y': coords[1], 'z': coords[2],
                   'source_bytes': list(m[address:p])}
    assert p == end


def runtime_records(m):
    rows = []; p = 0x8220
    while m[p]:
        if p >= 0x8400: raise ValueError('Room object list exceeded its expected arena')
        size = 32 if m[p] & 8 else 16
        data = list(m[p:p + size])
        rows.append({'address': p, 'size': size, 'flags': data[0],
                     'sprite_id': data[1], 'x': data[2], 'extent_x': data[3],
                     'y': data[4], 'extent_y': data[5], 'z': data[6],
                     'extent_z': data[7], 'raw': data})
        p += size
    return rows


def expected_bounds(m, obj, movable):
    """Reconstruct 6EB6 dimensions and the 6DD4/6E3E loader overrides."""
    packed = word(m, 0x7D00 + 2 * obj['source_kind'])
    dx, dy, dz = packed & 31, (packed >> 5) & 31, packed >> 10
    if obj['orientation_code'] in (1, 2):
        dx, dy = dy, dx
    z = 0x44 if obj['source_kind'] in m[0x87EC:0x87EE] else obj['z']
    if movable and obj['source_kind'] < 0xA6:
        if z < 32:
            dz = 0  # Removed actor slot; its graphic is also changed to ID 00.
        else:
            dx, dy, dz = 3, 3, 36
    return [obj['x'], dx, obj['y'], dy, z, dz]


def door_records(codes, geometry):
    """Reconstruct each three-record doorway from 6C5D-6CFF."""
    result = []
    for code in codes:
        along = 0x60 + ((code & 12) << 3)
        axis = bool(code & 2)
        x, y = ((along, geometry[3] + 4 if code & 1 else 0x3C) if axis
                else (geometry[2] + 4 if code & 1 else 0x3C, along))
        flags = 0x80 | (code & 2)
        second_sprite = 0xE3 if (code + 1) & 2 else 0xE5
        side_dx, side_dy = (3, 6) if axis else (6, 3)
        offsets = ((12, 0), (-12, 0)) if axis else ((0, -12), (0, 12))
        rows = [[flags, 0xE2, x, 2, y, 2, 0x47, 6]]
        for sprite_id, (ox, oy) in zip((second_sprite, 0xE4), offsets):
            rows.append([flags, sprite_id, x + ox, side_dx, y + oy, side_dy, 0x21, 0x31])
        result.extend(row + [0] * 8 for row in rows)
    return result


def main():
    source = memory(); initialised = initialise_rooms(source)
    sim, tracer = oracle(); call(sim, tracer, 0x6FEF)
    native_initialised = list(sim.memory[0x5B00:0x695F])
    assert initialised[0x5B00:0x695F] == native_initialised, 'Initial placement conversion differs from Z80'
    template_index = records(source, 0x7F00, 38)
    rooms = []; compared_objects = 0; variant_images = {}; variant_checks = 0
    variant_dir = ROOT / 'assets/room_variants'; variant_dir.mkdir(exist_ok=True)
    for room_id, (p, size) in enumerate(records(source, 0x5B00, 256)):
        if size < 3: continue
        header = room_header(initialised, p, size)
        tp, tn = template_index[header['template_id']]
        template = list(source[tp:tp + tn]); size_id = template[2] & 15
        geometry = list(source[0x7FC0 + 4 * size_id:0x7FC4 + 4 * size_id])
        objects = list(object_stream(initialised, header['object_stream'],
                                     p + size - header['object_stream']))
        for index, obj in enumerate(objects):
            raw_direction = (header['direction_bytes'][index // 4] >> (2 * (index & 3))) & 3
            packed = word(source, 0x7D00 + 2 * obj['source_kind'])
            dx, dy, dz = packed & 31, (packed >> 5) & 31, packed >> 10
            if raw_direction in (1, 2): dx, dy = dy, dx
            obj.update(orientation_code=raw_direction,
                       descriptor_axes_swapped=raw_direction in (1, 2),
                       movable_slot=index < header['movable_count'],
                       descriptor_extent_x=dx, descriptor_extent_y=dy,
                       descriptor_extent_z=dz)
        sim, tracer = oracle()
        sim.memory[0x5B00:0x695F] = native_initialised
        sim.memory[0x8154] = room_id
        call(sim, tracer, 0x6B00)
        expanded = runtime_records(sim.memory)
        door_count = len(template[3:])
        assert len(expanded) == 3 * door_count + len(objects), (room_id, len(expanded), len(objects))
        expected_doors = door_records(template[3:], geometry)
        assert expected_doors == [row['raw'] for row in expanded[:3 * door_count]], room_id
        assert sim.memory[0xF049] == geometry[0], room_id
        assert sim.memory[0xF058] == geometry[1] + (2 if room_id >= 0xFC else 0), room_id
        for obj, native in zip(objects, expanded[3 * door_count:]):
            bounds = expected_bounds(source, obj, obj['movable_slot'])
            assert bounds == native['raw'][2:8], (room_id, obj, native)
            obj['loaded_bounds'] = dict(zip(('x', 'extent_x', 'y', 'extent_y', 'z', 'extent_z'), bounds))
            obj['runtime'] = native
            compared_objects += 1
        room = {'id': room_id, 'id_hex': f'{room_id:02X}', 'record_address': p,
                **header, 'size_id': size_id, 'geometry_bytes': geometry,
                'projection_offset_x': sim.memory[0xF049],
                'projection_offset_y': sim.memory[0xF058],
                'wall_graphic_id': 0xE9 + ((template[2] >> 4) & 7),
                'wall_mask': template[1] & 15, 'door_codes': template[3:],
                'wall_runtime_records': expanded[:3 * door_count], 'objects': objects}
        variants = []
        for sprite_id in [0xE5]:
            pointer = word(sim.memory, 0xD000 + 2 * sprite_id)
            sprite = decode_sprite(sim.memory, pointer)
            raw = bytes(sprite['bitmap'] + sprite['mask'])
            digest = hashlib.sha256(raw).hexdigest()
            key = f'{sprite_id:02X}_{digest[:12]}'
            if key not in variant_images:
                for background in (0, 0x55, 0xFF):
                    for flip in (0, 1):
                        assert render_original(pointer, sprite, background, flip, sim.memory) == composite(sprite, background, bool(flip)), key
                        variant_checks += 1
                filename = f'sprite_{key}.png'; png(sprite).save(variant_dir / filename)
                variant_images[key] = {'id': key, 'sprite_id': sprite_id,
                                       'sha256_pixels_and_mask': digest, 'file': filename,
                                       'width': sprite['width'], 'height': sprite['height']}
            variants.append(key)
        room['runtime_graphics_variants'] = variants
        rooms.append(room)
    result = {'source': 'Original entry image, then room initialisation at 6FEF',
              'scope': '255 table IDs inspected by isolated calls, not a reachability claim. '
                       'Runtime actor facing can depend on R. Door and object records retain raw bytes.',
              'rooms': rooms, 'runtime_graphics_variants': list(variant_images.values())}
    (ROOT / 'analysis/world.json').write_text(json.dumps(result, indent=2) + '\n')
    report = {'room_initialisation_bytes_compared': len(native_initialised),
              'room_initialisation_byte_exact': True, 'room_loader_calls': len(rooms),
              'object_placements_compared': compared_objects,
              'object_position_and_dimension_bytes_compared': 6 * compared_objects,
              'door_records_byte_exact': sum(len(r['wall_runtime_records']) for r in rooms),
              'projection_offsets_compared': 2 * len(rooms),
              'runtime_graphics_variants': len(variant_images),
              'runtime_variant_renderer_checks': variant_checks, 'mismatches': 0}
    (ROOT / 'analysis/world_validation.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report))


if __name__ == '__main__': main()
