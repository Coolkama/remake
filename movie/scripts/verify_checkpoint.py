#!/usr/bin/env python3
"""Check saved source hashes, disassembly fidelity and playable-state evidence."""
import hashlib
import json
from pathlib import Path

from skoolkit.snapshot import Snapshot, get_snapshot

ROOT = Path(__file__).resolve().parents[1]


def main():
    manifest = json.loads((ROOT / 'analysis/source_manifest.json').read_text())
    for item in manifest:
        data = (ROOT / item['path']).read_bytes()
        assert len(data) == item['bytes'], item['path']
        assert hashlib.sha256(data).hexdigest() == item['sha256'], item['path']
    source = get_snapshot(str(ROOT / 'snapshots/movie_original_entry.z80'))
    actual = (ROOT / 'disassembly/movie_reassembled.bin').read_bytes()
    assert actual == bytes(source[0x5B00:])
    tap = get_snapshot(str(ROOT / 'snapshots/movie_tap_entry.z80'))
    differences = [{'address_hex': f'{a:04X}', 'tzx': source[a], 'tap': tap[a]}
                   for a in range(0x5B00, 65536) if source[a] != tap[a]]
    assert differences == [{'address_hex': 'FCDC', 'tzx': 0, 'tap': 96}]
    (ROOT / 'analysis/entry_image_comparison.json').write_text(json.dumps({
        'range': '5B00-FFFF', 'reference_pc': 'E000', 'differences': differences,
        'note': 'FCDC is a mutable beeper read-pointer operand; cause of its differing initial value is not established.'}, indent=2) + '\n')
    ready = Snapshot.get(str(ROOT / 'snapshots/movie_new_game_ready.z80'))
    assert ready.pc == 0xE59B
    before = get_snapshot(str(ROOT / 'snapshots/movie_new_game_ready.z80'))
    after = get_snapshot(str(ROOT / 'snapshots/movie_move_test.z80'))
    assert before[0x8154] == after[0x8154] == 0x96
    assert (before[0x8202], after[0x8202]) == (72, 70)
    result = {'source_and_snapshot_hashes_checked': len(manifest),
              'disassembly_bytes_checked': len(actual), 'disassembly_byte_exact': True,
              'entry_image_differing_bytes': len(differences),
              'new_game_pc': 'E59B', 'new_game_room': '96',
              'movement_input': 'Q:0.4 then NONE:0.4',
              'position_x_before': 72, 'position_x_after': 70,
              'position_y_before': before[0x8204], 'position_y_after': after[0x8204]}
    (ROOT / 'analysis/checkpoint_validation.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result))


if __name__ == '__main__': main()
