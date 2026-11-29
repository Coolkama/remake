#!/usr/bin/env python3
"""Isolated Z80 tests for collision interval, projection/depth and animation helpers."""
import argparse, json, random
from pathlib import Path
from collections import Counter
from skoolkit import CSimulator
from skoolkit.simulator import Simulator

IDS=(0,1,2,10,29,67,88,106,166,168,177,199,218,226,229)
ROOT=Path(__file__).resolve().parents[1]

def rol(a,n): return ((a<<n)|(a>>(8-n)))&255

def interval(a,ea,b,eb):
    # E48B: earlier coordinate's forward extent; on equality use HL extent.
    return (abs(a-b)-(ea if a<b else eb))&255, abs(a-b)<(ea if a<b else eb)

def projection(m,kind,flags,x,ex,y,ey,z,ox,oy):
    p=0x6997 if flags&2 else 0x695f
    group=254
    while True:
        p+=1; a=m[p]
        if a==0: group=0; break
        if a==255: group=(group+1)&255
        if a==kind: break
    group=(group+(2 if kind<0xa4 else 0))&255
    sx=(x-ex+y-ey+ox-128-group)&255
    if sx==0: sx=1
    q=(y-ey-x-ex)&255
    sy=((q if q<128 else q-256)//2+z+oy)&255
    p=m[0xd000+2*kind]+256*m[0xd001+2*kind]
    width=8*((m[p]&7)+1)
    if sx+width>=256: sx,width=0,0 # previous X and width in these test records
    return [sx,width,sy,m[p+1],(p+1)&255,(p+1)>>8]

def depth(m,a,b):
    # a=DE, b=HL; horizontal centred extents, vertical upward extents.
    c=0
    for k in (0,2,4):
        ap,ae=a[k:k+2]; bp,be=b[k:k+2]
        if k==4: amin,amax,bmin,bmax=ap,ap+ae,bp,bp+be
        else: amin,amax,bmin,bmax=ap-ae,ap+ae,bp-be,bp+be
        trit=0 if amin>=bmax else 2 if bmin>=amax else 1
        c=3*c+trit
    return c,m[0xf6be+c]

def verify(m):
    s=(CSimulator or Simulator)(list(m)); r=s.registers; mm=s.memory
    def call(pc,stop=65535):
        r[12]=0x5af0; mm[0x5af0:0x5af2]=b'\xff\xff'; s.run(pc,stop)
    def ptr(reg,a): r[reg]=a>>8; r[reg+1]=a&255
    count=Counter(); rng=random.Random(1986)
    for a in range(0,256,7):
        for b in range(0,256,7):
            for ea,eb in ((0,0),(1,3),(3,3),(8,12),(36,6)):
                mm[0x9000:0x9002]=bytes([a,ea]); mm[0x9100:0x9102]=bytes([b,eb]); ptr(4,0x9000);ptr(6,0x9100);call(0xe48b)
                val,carry=interval(a,ea,b,eb)
                assert (r[0],bool(r[1]&1))==(val,carry),(a,ea,b,eb)
                count['collision_interval']+=1
    for kind in IDS:
        for flags in (1,3,9,11):
            for _ in range(50):
                x,y,z=rng.randrange(70,185),rng.randrange(70,185),rng.randrange(32,90)
                ex,ey=rng.randrange(0,13),rng.randrange(0,13)
                ox,oy=rng.randrange(0,25),rng.randrange(35,60)
                mm[0x8140:0x8180]=bytes(64);mm[0x8140:0x8148]=bytes([flags,kind,x,ex,y,ey,z,36]);mm[0xf049]=ox;mm[0xf058]=oy;call(0xf000)
                actual=list(mm[0x8148:0x814c])+list(mm[0x814c:0x814e])
                expected=projection(m,kind,flags,x,ex,y,ey,z,ox,oy)
                assert actual==expected,(kind,flags,x,y,actual,expected)
                count['projection']+=1
    # Every relative arrangement plus random legal-range extents, with no arithmetic wrap.
    trits=Counter()
    for _ in range(6000):
        a=[rng.randrange(70,170),rng.randrange(1,15),rng.randrange(70,170),rng.randrange(1,15),rng.randrange(32,110),rng.randrange(1,37)]
        b=[rng.randrange(70,170),rng.randrange(1,15),rng.randrange(70,170),rng.randrange(1,15),rng.randrange(32,110),rng.randrange(1,37)]
        mm[0x9000:0x9006]=bytes(a);mm[0x9100:0x9106]=bytes(b);ptr(4,0x9000);ptr(6,0x9100);r[3]=0;call(0xf668,0xf6af)
        key,val=depth(m,a,b); assert (r[3],r[0])==(key,val),(a,b,key,val,r[3],r[0]);trits[key]+=1;count['depth_pair']+=1
    assert len(trits)==27
    starts=[p for p in range(0xe003,0xe071) if m[p]&128]
    sequences=[]
    for i,p in enumerate(starts):
        r[0]=i;call(0xe260);assert (r[6]<<8|r[7])==p;count['sequence_lookup']+=1
        end=starts[i+1] if i+1<len(starts) else 0xe071
        sequences.append({'index':i,'address':f'{p:04X}','bytes_hex':bytes(m[p:end]).hex(),'frame_offsets':[m[p]&127,*m[p+1:end]]})
    for flags in range(256):
        for base in (0,1,12,128,200):
            mm[0x9000:0x9020]=bytes(32);mm[0x9000]=flags;mm[0x9017]=1;mm[0x901c]=base;ptr(4,0x9000);call(0xe193)
            idle=(base+(1 if ((rol(flags,3)+1)&2) else 0x58))&255
            assert mm[0x9001]==idle and mm[0x9017]==0;count['idle_selection']+=1
    for flags in range(256):
        for frame,base in ((2,0),(0x1d,10),(0x73,0x80)):
            mm[0x9000:0x9020]=bytes(32);mm[0x9000]=flags;mm[0x901c]=base;ptr(4,0x9000);ptr(6,0x9015);ptr(2,0xe003);r[0]=frame;call(0xe120)
            expected_flags=(flags&~2)| (0 if flags&32 else 2)|1
            assert mm[0x9000]==expected_flags and mm[0x9001]==(frame+base)&255 and list(mm[0x9015:0x9017])==[4,0xe0];count['animation_advance']+=1
    return {'scope':'Isolated routine checks; not complete movement, occlusion, or animation state machine.', 'comparisons':dict(count), 'depth_trit_cases':dict(sorted(trits.items())), 'depth_table_hex':bytes(m[0xf6be:0xf6d9]).hex(), 'sprite_ids':list(IDS),'sequences':sequences,'mismatches':0}

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--memory',type=Path,default=ROOT/'assets/raw/game_memory_5B00_FFFF.bin');p.add_argument('--out',type=Path,default=ROOT/'analysis/mechanics_validation.json');a=p.parse_args()
    raw=a.memory.read_bytes();assert len(raw)==42240
    report=verify(bytes(0x5b00)+raw);a.out.parent.mkdir(parents=True,exist_ok=True);a.out.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
