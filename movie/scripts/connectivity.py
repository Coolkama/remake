#!/usr/bin/env python3
"""Extract structural room connections; verify masks, boundary and remap code.

Uses the original 42,240-byte game memory image. The test actor is synthetic:
its horizontal extents and boundary-enable bit match the saved new-game player.
This is not a normal-play reachability proof (collision and state are bypassed).
"""
import argparse
from collections import Counter, deque
import csv
import json
from pathlib import Path
from skoolkit import CSimulator
from skoolkit.simulator import Simulator

SIDES = ('x_low', 'x_high', 'y_low', 'y_high')
FLAGS = (0x10, 0x20, 0x40, 0x80)
DELTAS = (-1, 1, -16, 16)
WALL_BITS = (8, 4, 2, 1)
ROOT = Path(__file__).resolve().parents[1]


def records(m, base, count):
    for _ in range(count):
        n = m[base]
        assert n > 0
        yield base, n
        base += n


def rol(v, n):
    n %= 8
    return ((v << n) | (v >> (8 - n))) & 255


def side_masks(t, g):
    masks = [(1 << ((g[a] - 64) // 16)) - 1 for a in (3, 3, 2, 2)]
    for d in t[3:]:
        masks[d & 3] &= rol(0x7E, 2 * ((d & 12) // 4 + 1))
    return masks


def allowed(t, masks, side, other):
    return not (t[1] & WALL_BITS[side]) or not (masks[side] & rol(0x80, ((other - 0x30) & 255) >> 4))


def intervals(values):
    out = []
    for v in values:
        if out and out[-1][1] + 1 == v:
            out[-1][1] = v
        else:
            out.append([v, v])
    return ';'.join(f'{lo}-{hi}' for lo, hi in out)


def ret(s, pc):
    s.registers[12] = 0x5AF0
    s.memory[0x5AF0:0x5AF2] = b'\xff\xff'
    s.run(pc, 0xFFFF)


def loader_oracle(m, t, g):
    s = (CSimulator or Simulator)(list(m)); r = s.registers; mm = s.memory
    mm[0x6B9A] = g[2]; mm[0x6BAE] = g[3]
    mm[0xF049] = g[0]; mm[0xF058] = g[1]
    # Alternate HL points at the template size selector; alternate B is length-2.
    # This is the register state expected at 6B99, after the room loader's EXX.
    r[18] = t[0] - 2; r[22] = 0x90; r[23] = 2
    mm[0x9000:0x9000 + len(t)] = bytes(t)
    s.run(0x6B99, 0x6C17)
    assert [mm[0x8432 + 3*i] for i in range(4)] == side_masks(t, g)
    return s


def boundary_oracle(s, t, g, side, other, enabled=True, distance=None):
    mm = s.memory; r = s.registers
    mm[0xF1B5] = t[1] & 15
    # x/y clamp: low=70, high=maximum-6 for extent 3.
    axis = 2 + side // 2
    limit = g[axis] - 6 if side & 1 else 70
    if distance is None:
        distance = 14 if side & 1 else 20
    cross = limit + distance if side & 1 else limit - distance
    x, y = (cross, other) if side < 2 else (other, cross)
    mm[0x8200:0x8220] = bytes(32)
    mm[0x8202:0x8208] = bytes([x, 3, y, 3, 32, 36])
    mm[0x821E] = 2 if enabled else 0
    r[6] = 0x82; r[7] = 0
    ret(s, 0xE4A5)
    return mm[0x821E] & 0xF0


def extract(m):
    templates = []; boundary_tests = 0; threshold_tests = 0
    for p, n in records(m, 0x7F00, 38):
        t = list(m[p:p+n]); g = list(m[0x7FC0+4*(t[2]&15):0x7FC4+4*(t[2]&15)])
        masks = side_masks(t, g); s = loader_oracle(m, t, g)
        per_side = []
        for side in range(4):
            samples = []
            for other in range(70, g[3 if side < 2 else 2] - 5):
                ok = allowed(t, masks, side, other)
                assert boundary_oracle(s, t, g, side, other) == (FLAGS[side] if ok else 0), (t, side, other)
                boundary_tests += 1
                if ok: samples.append(other)
            if samples:
                other = samples[len(samples)//2]
                for distance in (1, 11, 12, 13):
                    expected = FLAGS[side] if not t[1] & WALL_BITS[side] or distance >= 12 else 0
                    assert boundary_oracle(s, t, g, side, other, distance=distance) == expected
                    threshold_tests += 1
                assert boundary_oracle(s, t, g, side, other, enabled=False) == 0
                threshold_tests += 1
            per_side.append(intervals(samples))
        templates.append((t, g, masks, per_side))
    remaps = {}
    p = 0xA01C
    while m[p]:
        key = (m[p], m[p+1]); assert key not in remaps
        remaps[key] = m[p+2]; p += 3
    assert len(remaps) == 46 and p == 0xA0A6
    rows = []; edges = {}; remaps_used = set(); open_edges = set(); transition_tests = 0
    s = (CSimulator or Simulator)(list(m))
    for i, (p, n) in enumerate(records(m, 0x5B00, 256)):
        if n < 3: continue
        tid = (m[p+1] & 31) ^ ((m[p+2] & 16) << 1)
        t, g, masks, ranges = templates[tid]; edges[i] = []
        for side in range(4):
            raw = (i + DELTAS[side]) & 255; dest = remaps.get((i, raw), raw)
            s.memory[0x8154] = i; s.memory[0x821E] = FLAGS[side]
            s.registers[8] = 0x81; s.registers[9] = 0xC0
            ret(s, 0xE65D)
            assert s.memory[0x8154] == dest and s.registers[1] & 1
            transition_tests += 1
            wall = bool(t[1] & WALL_BITS[side]); permitted = bool(ranges[side])
            rows.append([f'{i:02X}',tid,SIDES[side],f'{FLAGS[side]:02X}',int(wall),f'{masks[side]:02X}',ranges[side],f'{raw:02X}',f'{dest:02X}',int(permitted)])
            if permitted:
                edges[i].append(dest)
                if not wall: open_edges.add((i,dest))
                if (i,raw) in remaps: remaps_used.add((i,raw))
    all_edges = {(a,b) for a,ds in edges.items() for b in ds}
    assert len(all_edges) == sum(map(len,edges.values()))
    seen = {0x96}; q = deque(seen)
    while q:
        for dest in edges.get(q.popleft(), []):
            if dest not in seen: seen.add(dest); q.append(dest)
    parent = {i:i for i in edges}
    def root(i):
        while i != parent[i]: i = parent[i]
        return i
    for a,b in open_edges: parent[root(a)] = root(b)
    report = {'scope':'Structural connectivity only; no collision, state-dependent blockers or ordinary traversal proof.',
              'template_masks_compared':len(templates)*4, 'boundary_coordinate_tests':boundary_tests,
              'threshold_and_enable_tests':threshold_tests, 'transition_tests':transition_tests,
              'room_ids':len(edges),'sides':len(rows),'allowed_directed_edges':len(all_edges),
              'blocked_sides':len(rows)-len(all_edges),'reciprocal_pairs':sum((b,a) in all_edges for a,b in all_edges)//2,
              'nonreciprocal_edges':sum((b,a) not in all_edges for a,b in all_edges),
              'open_directed_edges':len(open_edges),'doorway_directed_edges':len(all_edges)-len(open_edges),
              'open_reciprocal_pairs':sum((b,a) in open_edges for a,b in open_edges)//2,
              'open_boundary_components':len({root(i) for i in edges}),
              'open_component_size_histogram':dict(sorted(Counter(Counter(root(i) for i in edges).values()).items())),
              'remaps_used':len(remaps_used),'start_room':'96','structurally_reachable':len(seen),
              'structurally_unreachable':[f'{i:02X}' for i in sorted(set(edges)-seen)],
              'start_destinations':[f'{i:02X}' for i in edges[0x96]],'mismatches':0}
    return rows, report


def main():
    parser = argparse.ArgumentParser(); parser.add_argument('--memory', type=Path, default=ROOT/'assets/raw/game_memory_5B00_FFFF.bin'); parser.add_argument('--out', type=Path, default=ROOT/'analysis'); args = parser.parse_args()
    raw = args.memory.read_bytes(); assert len(raw)==42240
    rows, report = extract(bytes(0x5B00)+raw); args.out.mkdir(parents=True, exist_ok=True)
    with (args.out/'connectivity.csv').open('w',newline='') as f:
        w=csv.writer(f,lineterminator='\n'); w.writerow(['room','template','side','flag','wall','mask','allowed_other_axis_ranges','raw_destination','destination','permitted']); w.writerows(rows)
    (args.out/'connectivity_validation.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__': main()
