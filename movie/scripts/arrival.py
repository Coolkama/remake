#!/usr/bin/env python3
"""Verify the original room-exit metadata and destination arrival calculation.

Synthetic boundary crossings: deliberately bypass movement, collision, and NPC
state. Uses the same template mask construction as connectivity.py.
"""
import argparse
import csv
import json
from collections import Counter
from pathlib import Path
from connectivity import ROOT, SIDES, FLAGS, DELTAS, WALL_BITS, records, side_masks, allowed, loader_oracle, boundary_oracle, ret, intervals as _intervals


def exit_metadata(mask, wall, other):
    if not wall:
        return 0xF9, 0xFF
    slot = ((other - 0x30) & 255) >> 4
    # Count zero bits up to and including the selected opening.
    return 4, sum(not (mask & (1 << (i % 8))) for i in range(slot)) - 1


def arrival(side, other, offset, ordinal, g, masks):
    axis = 2 + side // 2
    cross = (0x40 - offset if side & 1 else g[axis] + offset) & 255
    if ordinal != 0xFF:
        # Select the corresponding free 16-unit slot in the opposite wall.
        free = [i for i in range(8) if not masks[side ^ 1] & (1 << i)]
        # Z80 SRL fills with zero, so slots above 8 are also free.
        free += list(range(8, 256))
        other = ((0x40 + 16 * free[ordinal]) & 255) | (other & 15)
    return (cross, other) if side < 2 else (other, cross)


def extract(m):
    templates = []
    for p, n in records(m, 0x7F00, 38):
        t = list(m[p:p+n]); g = list(m[0x7FC0+4*(t[2]&15):0x7FC4+4*(t[2]&15)])
        templates.append((t, g, side_masks(t, g), loader_oracle(m, t, g)))
    rooms = {i:(m[p+1]&31)^((m[p+2]&16)<<1) for i,(p,n) in enumerate(records(m,0x5B00,256)) if n>=3}
    remaps={}; p=0xA01C
    while m[p]:
        remaps[m[p],m[p+1]]=m[p+2]; p+=3
    rows=[]; counts=Counter(); examples=[]; edge_kinds=Counter(); issues=[]; outside_edges=[]
    counts.update({'arrival_other_axis_outside_interior':0,'arrival_other_axis_blocked_by_destination_wall_mask':0})
    for room, tid in rooms.items():
        t,g,masks,s=templates[tid]
        for side in range(4):
            others=[o for o in range(70,g[3 if side<2 else 2]-5) if allowed(t,masks,side,o)]
            if not others: continue
            dest=remaps.get((room,(room+DELTAS[side])&255),(room+DELTAS[side])&255)
            dt,dg,dm,ds=templates[rooms[dest]]
            wall=bool(t[1]&WALL_BITS[side]); dwall=bool(dt[1]&WALL_BITS[side^1])
            edge_kinds['doorway' if wall else 'open']+=1
            if wall!=dwall: issues.append([room,side,dest,'different wall type'])
            # Collect one output range per directed edge; verify every source coordinate.
            outputs=[]; outside=[]
            for other in others:
                assert boundary_oracle(s,t,g,side,other)==FLAGS[side]
                offset,ordinal=exit_metadata(masks[side],wall,other)
                assert tuple(s.memory[0x8155:0x8157])==(offset,ordinal),(room,side,other,offset,ordinal,list(s.memory[0x8155:0x8157]))
                counts['exit_metadata_cases']+=1
                # Copy just the handoff data into the destination loader state.
                # The source and destination may share the same template/simulator.
                ds.memory[0x8200:0x8220]=bytes(32)
                ds.memory[0x8202:0x8208]=bytes([0 if side<2 else other,3,other if side<2 else 0,3,32,36])
                ds.memory[0x8155:0x8157]=bytes([offset,ordinal])
                ds.memory[0x821E]=FLAGS[side]|2
                # E5F2 sets IX for the player, and clears the transition nibble.
                ret(ds,0xE5F2)
                expected=arrival(side,other,offset,ordinal,dg,dm)
                actual=ds.memory[0x8202],ds.memory[0x8204]
                assert actual==expected,(room,side,other,dest,expected,actual)
                assert ds.memory[0x821E]==2
                counts['arrival_cases']+=1
                mapped=actual[1 if side<2 else 0]
                if not (70<=mapped<=dg[3 if side<2 else 2]-6):
                    counts['arrival_other_axis_outside_interior']+=1
                    outside.append(other)
                if not allowed(dt,dm,side^1,mapped):
                    counts['arrival_other_axis_blocked_by_destination_wall_mask']+=1
                outputs.append((other,*actual,offset,ordinal))
            counts['directed_edges']+=1
            if outside:
                outside_edges.append({'room':f'{room:02X}','side':SIDES[side],'dest':f'{dest:02X}','wall':wall,'source_other_ranges':_intervals(outside),'cases':len(outside)})
            rows.append([f'{room:02X}',SIDES[side],f'{dest:02X}',int(wall),len(outputs),min(o[0] for o in outputs),max(o[0] for o in outputs),min(o[1] for o in outputs),max(o[1] for o in outputs),min(o[2] for o in outputs),max(o[2] for o in outputs),';'.join(f'{x:02X}' for x in sorted({o[4] for o in outputs}))])
            if room==0x96 or dest==0x96:
                examples.append({'room':f'{room:02X}','side':SIDES[side],'dest':f'{dest:02X}','samples':[outputs[0],outputs[len(outputs)//2],outputs[-1]]})
    return rows, {'scope':'Synthetic boundary-to-arrival checks, not ordinary traversal; no collision or NPC simulation.',**dict(sorted(counts.items())),'edge_kinds':dict(sorted(edge_kinds.items())),'wall_type_differences':issues,'outside_edges':outside_edges,'start_examples':examples,'mismatches':0}


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--memory',type=Path,default=ROOT/'assets/raw/game_memory_5B00_FFFF.bin');p.add_argument('--out',type=Path,default=ROOT/'analysis');a=p.parse_args()
    raw=a.memory.read_bytes();assert len(raw)==42240
    rows,report=extract(bytes(0x5B00)+raw);a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/'arrival.csv').open('w',newline='') as f:
        w=csv.writer(f,lineterminator='\n');w.writerow(['room','side','destination','wall','cases','source_other_min','source_other_max','arrival_x_min','arrival_x_max','arrival_y_min','arrival_y_max','exit_ordinals_hex']);w.writerows(rows)
    (a.out/'arrival_validation.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))

if __name__=='__main__':main()
