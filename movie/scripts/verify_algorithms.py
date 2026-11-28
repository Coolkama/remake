#!/usr/bin/env python3
"""Compare reconstructed RNG and keyboard mapping against original Z80 routines.

Isolated test RAM is patched to set seeds/return addresses. Saved reference
snapshots are never changed. Requires SkoolKit 10.2.
"""
import contextlib
import io
import json
from pathlib import Path

from skoolkit import CSimulator
from skoolkit.simulator import Simulator
from skoolkit.simutils import from_snapshot
from skoolkit.snapshot import Snapshot
from skoolkit.trace import Tracer
from run_keys import ROWS

ROOT = Path(__file__).resolve().parents[1]


def run_routine(snapshot, start, patches, keyboard=None):
    sim = from_snapshot(CSimulator or Simulator, snapshot)
    tracer = Tracer(sim, snapshot.border, snapshot.out7ffd, snapshot.outfffd,
                    list(snapshot.ay), snapshot.outfe, False)
    sim.set_tracer(tracer)
    tracer.keyboard = keyboard or [0] * 8
    for address, value in patches.items(): sim.memory[address] = value
    sim.registers[12] = 0x9000
    sim.memory[0x9000:0x9002] = [0xFF, 0xFF]
    with contextlib.redirect_stdout(io.StringIO()):
        tracer.run(start, 0xFFFF, 10000, 100000, False, None, set(),
                   None, None, '$', '02X', '04X')
    assert sim.registers[24] == 0xFFFF
    return sim


def main():
    snap = Snapshot.get(str(ROOT / 'snapshots/movie_original_entry.z80'))
    for seed in range(256):
        sim = run_routine(snap, 0xE54E, {0xE54F: seed})
        expected = (21 * (seed + 1)) & 255
        assert sim.memory[0xE54F] == expected
        assert sim.registers[0] == expected >> 4
    keys = {'CS': 2, 'Z': 1, 'Q': 8, 'ENTER': 4, '0': 16}
    results = []
    for key, expected in keys.items():
        keyboard = [0] * 8
        for row, names in enumerate(ROWS):
            if key in names: keyboard[row] = 1 << names.index(key)
        sim = run_routine(snap, 0xEF13, {0xEF16: 1}, keyboard)
        actual = sim.registers[0]
        assert actual == expected, (key, actual, expected)
        results.append({'key': key, 'control_mask': actual})
    result = {'rng_seeds_verified': 256, 'keyboard_checks': results,
              'reference_snapshots_modified': False}
    (ROOT / 'analysis/algorithm_validation.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result))


if __name__ == '__main__': main()
