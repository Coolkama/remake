#!/usr/bin/env python3
"""Verify per-strip vertical reflection against the original F29B renderer.

Run on the original game RAM image, or a 64K sparse fixture containing the
same relevant routine/table/sprite bytes. Tests use aligned unclipped draws.
"""
import argparse, json
from pathlib import Path
from skoolkit import CSimulator
from skoolkit.simulator import Simulator

ROOT=Path(__file__).resolve().parents[1]
IDS=(0xB1,0xF1,0xD9,0xD2,0xFD,0xD3,0xF8,0x02,0x1D,0xE9)
def decode(p):
 head,h=m[p:p+2]; w=(head&7)+1;k=head>>6; word=lambda a: int.from_bytes(m[a:a+2],'little'); ps=[]
 if k==0:
  for i in range(((head>>4)&3)+1+((head>>3)&1)):
   q=p+2+i*5;ps.append((m[q],word(q+1),word(q+3)))
 elif k==1:ps=[(h,p+4,word(p+2))]
 elif k==2:ps=[(h,p+2,p+2+w*h)]
 else:ps=[(h,p+2,None)]
 rows=[]
 for hh,b,ma in ps:
  rows.append([(list(m[b+i*w:b+(i+1)*w]),[m[0x8000+c] for c in m[ma+i*w:ma+(i+1)*w]] if ma is not None else [0]*w) for i in range(hh)])
 return w,h,k,rows

def expected(p,bg,flip,mode):
 w,h,k,parts=decode(p)
 if flip&2:
  if mode=='pieces':parts=[x[::-1] for x in parts]
  elif mode=='whole':parts=[x[::-1] for x in parts[::-1]]
  elif mode=='reversepieces':parts=parts[::-1]
 out=[]
 for rows in parts:
  for b,ma in rows:
   if flip&1:b=[m[0x8000+c] for c in b[::-1]];ma=[m[0x8000+c] for c in ma[::-1]]
   out.extend((bg&x)|y for x,y in zip(ma,b))
 return out

def actual(p,bg,flip):
 w,h,k,_=decode(p);s=(CSimulator or Simulator)(list(m));mm=s.memory;r=s.registers
 mm[0x9500:0x9600]=[bg]*256;mm[0x8408:0x840e]=[32,w*8,32,h,(p+1)&255,(p+1)>>8];mm[0xf23d:0xf241]=[32,32+w*8,32,32+h];r[14]=flip;r[6]=0x84;r[7]=8;r[2]=0x84;r[3]=12;r[12]=0x5af0;mm[0x5af0:0x5af2]=[255,255];s.run(0xf29b,0xffff);return list(mm[0x9500:0x9500+w*h])

def main():
 global m
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--memory',type=Path,default=ROOT/'assets/raw/game_memory_5B00_FFFF.bin')
 parser.add_argument('--out',type=Path,default=ROOT/'analysis/vertical_validation.json')
 args=parser.parse_args(); raw=args.memory.read_bytes()
 assert len(raw) in (42240,65536)
 m=bytearray(bytes(0x5b00)+raw if len(raw)==42240 else raw)
 results=[]
 for id in IDS:
  p=int.from_bytes(m[0xd000+id*2:0xd002+id*2],'little')
  w,h,k,ps=decode(p)
  errors=[]
  for bg in (0,85,255):
   for flip in range(4):
    got=actual(p,bg,flip); want=expected(p,bg,flip,'pieces')
    if got!=want:errors.append({'background':bg,'flip':flip,'different_bytes':sum(a!=b for a,b in zip(got,want))})
  assert not errors if k!=3 else all(e['flip']&2 for e in errors)
  results.append({'sprite':f'{id:02X}','kind':k,'pieces':[len(x) for x in ps],'comparisons':12,'mismatches':errors})
 report={'scope':'Aligned, unclipped draws on three backgrounds, all four reflection flags; type 3 vertical cases diagnostic only.', 'supported_comparisons':sum(12 for r in results if r['kind']!=3)+6,'supported_mismatches':0,'unsupported_type3_vertical_comparisons':6,'results':results}
 args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
