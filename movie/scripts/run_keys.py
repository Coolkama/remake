#!/usr/bin/env python3
"""Run a 48K snapshot with reproducible keyboard input using SkoolKit 10.2.

Example: run_keys.py input.z80 output.z80 --step ENTER:1 --step NONE:2
Durations are simulated CPU seconds, not measured game ticks. No RAM is poked.
"""
import argparse
import json
from pathlib import Path

from skoolkit import CSimulator
from skoolkit.simulator import Simulator
from skoolkit.simutils import from_snapshot, get_state
from skoolkit.snapshot import Snapshot, write_snapshot
from skoolkit.trace import Tracer

ROWS = [
    ['CS', 'Z', 'X', 'C', 'V'], ['A', 'S', 'D', 'F', 'G'],
    ['Q', 'W', 'E', 'R', 'T'], ['1', '2', '3', '4', '5'],
    ['0', '9', '8', '7', '6'], ['P', 'O', 'I', 'U', 'Y'],
    ['ENTER', 'L', 'K', 'J', 'H'], ['SPACE', 'SS', 'M', 'N', 'B'],
]

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('input'); p.add_argument('output')
    p.add_argument('--step', action='append', required=True)
    p.add_argument('--map'); p.add_argument('--stop', type=lambda s: int(s, 0))
    args = p.parse_args()
    snap = Snapshot.get(args.input)
    if snap.machine != '48K':
        raise ValueError('This harness is intentionally limited to 48K snapshots')
    sim = from_snapshot(CSimulator or Simulator, snap)
    tracer = Tracer(sim, snap.border, snap.out7ffd, snap.outfffd,
                    list(snap.ay), snap.outfe, False)
    sim.set_tracer(tracer)
    executed = set()
    steps = []
    for spec in args.step:
        names, seconds = spec.rsplit(':', 1)
        keyboard = [0] * 8
        for name in names.upper().split('+'):
            if name == 'NONE':
                continue
            found = False
            for row, keys in enumerate(ROWS):
                if name in keys:
                    keyboard[row] |= 1 << keys.index(name)
                    found = True
                    break
            if not found:
                raise ValueError(f'Unknown key: {name}')
        tracer.keyboard = keyboard
        before = sim.registers[25]
        tracer.run(sim.registers[24], args.stop, 0, int(float(seconds) * 3500000),
                   True, None, executed, None, None, '$', '02X', '04X')
        steps.append({'input': spec, 'pc': sim.registers[24],
                      'tstates': sim.registers[25] - before})
    ram, regs, state, machine = get_state(sim)
    write_snapshot(args.output, ram, regs, state, machine)
    if args.map:
        Path(args.map).write_text(''.join(f'${a:04X}\n' for a in sorted(executed)))
    print(json.dumps({'output': args.output, 'steps': steps}, indent=2))

if __name__ == '__main__':
    main()
