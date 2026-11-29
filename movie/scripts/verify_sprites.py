#!/usr/bin/env python3
"""Compare every extracted sprite with the original renderer at F29B.

Uses isolated RAM, three backgrounds and both horizontal orientations. This
checks masking, compositing and byte reversal, not clipping or scene occlusion.
"""
import json
from collections import Counter
from PIL import Image

from movie_binary import ROOT, memory, word
from extract_sprites import composite, decode_sprite, png, render_original


def main():
    source = memory()
    catalogue = json.loads((ROOT / 'analysis/sprites.json').read_text())
    counts = Counter()
    checks = 0
    for sprite in catalogue['sprites']:
        decoded = decode_sprite(source, word(source, 0xD000 + sprite['id'] * 2))
        assert all(decoded[k] == sprite[k] for k in decoded), sprite['id']
        counts[sprite['kind']] += 1
        for background in (0, 0x55, 0xFF):
            for flip in (0, 1):
                expected = composite(sprite, background, bool(flip))
                actual = render_original(sprite['pointer'], sprite, background, flip)
                assert actual == expected, (sprite['id'], background, flip)
                checks += 1
        # Alpha PNGs must produce the same black/white pixels on both backgrounds.
        with Image.open(ROOT / 'assets/sprites' / sprite['file']) as saved:
            assert saved.mode == 'RGBA' and saved.size == (sprite['width'], sprite['height'])
            assert saved.tobytes() == png(sprite).tobytes(), sprite['file']
            for background in (0, 255):
                canvas = Image.new('RGBA', saved.size, (background,) * 3 + (255,))
                pixels = Image.alpha_composite(canvas, saved).load()
                expected = composite(sprite, background)
                for y in range(sprite['height']):
                    for x in range(sprite['width']):
                        value = 255 if expected[y * sprite['width_bytes'] + x // 8] & (128 >> (x & 7)) else 0
                        assert pixels[x, y] == (value, value, value, 255)
    result = {'decoded_lookup_entries': len(catalogue['sprites']),
              'format_counts': dict(sorted(counts.items())),
              'rejected_lookup_slots': len(catalogue['rejected_lookup_slots']),
              'original_renderer_comparisons': checks, 'pngs_verified': len(catalogue['sprites']),
              'backgrounds': [0, 85, 255], 'horizontal_orientations': [0, 1],
              'scope': 'Aligned, unclipped draws. Vertical flags, shifts and full-scene occlusion are not validated.',
              'mismatches': 0}
    (ROOT / 'analysis/sprite_validation.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
