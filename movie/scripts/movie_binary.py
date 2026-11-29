"""Shared helpers for analysing Movie with an isolated original-code oracle."""
import contextlib
import io
from pathlib import Path

from skoolkit import CSimulator
from skoolkit.simulator import Simulator
from skoolkit.simutils import from_snapshot
from skoolkit.snapshot import Snapshot, get_snapshot
from skoolkit.trace import Tracer

ROOT = Path(__file__).resolve().parents[1]
ENTRY = ROOT / 'snapshots/movie_original_entry.z80'


def memory(): return get_snapshot(str(ENTRY))


def word(m, p): return m[p] | (m[p + 1] << 8)


def oracle():
    snap = Snapshot.get(str(ENTRY))
    sim = from_snapshot(CSimulator or Simulator, snap)
    tracer = Tracer(sim, snap.border, snap.out7ffd, snap.outfffd,
                    list(snap.ay), snap.outfe, False)
    tracer.keyboard = [0] * 8
    sim.set_tracer(tracer)
    return sim, tracer


def call(sim, tracer, pc, *, a=None, bc=None, de=None, hl=None, ix=None,
         iy=None, max_ops=1000000, max_tstates=10000000):
    for value, high, low in [(bc, 2, 3), (de, 4, 5), (hl, 6, 7),
                             (ix, 8, 9), (iy, 10, 11)]:
        if value is not None:
            sim.registers[high] = value >> 8
            sim.registers[low] = value & 255
    if a is not None: sim.registers[0] = a
    # Test-only return address in screen attributes, away from game graphics.
    sim.registers[12] = 0x5AF0
    sim.memory[0x5AF0:0x5AF2] = [255, 255]
    with contextlib.redirect_stdout(io.StringIO()):
        tracer.run(pc, 0xFFFF, max_ops, max_tstates, False, None, set(),
                   None, None, '$', '02X', '04X')
    if sim.registers[24] != 0xFFFF:
        raise RuntimeError(f'Routine {pc:04X} did not return: PC={sim.registers[24]:04X}')
    return sim


CHARS = {3: ' ', 30: '.', 31: ',', 32: '?', 33: '!', 34: "'"}


def char(value):
    return chr(value + 61) if 4 <= value <= 29 else CHARS.get(value, f'<{value:02X}>')


def encode(text):
    inverse = {v: k for k, v in CHARS.items()}
    return [ord(c) - 61 if 'A' <= c <= 'Z' else inverse[c] for c in text.upper()]
