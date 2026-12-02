#!/usr/bin/env python3
"""Recovery coverage ledger: which original PCPlus 2.01 functions have recovered source.

Analyst only: reads the local original executable and the REA function exports
under analysis/ (both outside Git). Writes docs/validation/recovery-coverage.json,
which holds only offsets, counts and names, never original bytes.

A recovered range is any byte range in a committed JSON record that carries
the SHA-256 of the original bytes it reproduces. Every range is located in the
original image and accepted only when that hash matches there, so the many
provenance schemas need no per-module parsing.

Coverage unit: decoded instructions in the REA function exports (resident image,
plus each overlay's own functions from its anchored context). A function is
"recovered" at >= 90% of its instructions, "partial" above 0%.

Run: python3 reconstruction/coverage.py [--list-open N]
"""
import argparse,hashlib,json,re,subprocess,sys
from collections import defaultdict
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
ANALYSIS=ROOT/'analysis'
ORIGINAL=ANALYSIS/'pcplus-originals/PCPLUS-main-2.01.EXE'
HEADER=0x1200;RESIDENT=53456
OUT=ROOT/'docs/validation/recovery-coverage.json'
# Mechanical whole-range lifts (address names only) versus named, analysed modules.
LIFTED=('reconstruction/gaps/','reconstruction/overlays/','reconstruction/zmodem/')

def inner(p):
 return json.loads(json.load(open(p))['content'][0]['text'])

def regions():
 """(name, ghidra-linear base, file offset, size); resident first."""
 m=json.load(open(ANALYSIS/'pcplus-overlays/manifest.json'))
 out=[('resident',0x10000,HEADER,RESIDENT)]
 for o in m['overlays']:
  if o['id']==32:continue  # startup data overlay, no code
  out.append(('overlay %d'%o['id'],0x10000+o['relative_load_segment']*16,o['source_file_offset'],o['initialized_bytes']))
 return out

def walk(node,sink,path):
 if isinstance(node,dict):
  sha=node.get('sha256')
  if isinstance(sha,str) and re.fullmatch(r'[0-9a-f]{64}',sha):sink.append((node,path))
  for k,v in node.items():walk(v,sink,path)
 elif isinstance(node,list):
  for v in node:walk(v,sink,path)

def nums(v):
 """Every plausible reading of v; unprefixed strings may be decimal or hex."""
 if isinstance(v,int) and not isinstance(v,bool):return [v]
 out=[]
 if isinstance(v,str):
  v=v.strip().lower()
  if v.startswith('0x'):v=v[2:];bases=(16,)
  else:bases=(10,16)
  for b in bases:
   try:out.append(int(v,b))
   except ValueError:pass
 return out

OVERLAYS=None
def candidates(node,regs):
 global OVERLAYS
 if OVERLAYS is None:OVERLAYS=json.load(open(ANALYSIS/'pcplus-overlays/manifest.json'))['overlays']
 starts=nums(node.get('start'))+nums(node.get('entry'))
 ends=nums(node.get('end_exclusive'))+nums(node.get('end'))
 sizes=set(nums(node.get('size'))+nums(node.get('bytes')))
 sizes|={e-s for s in starts for e in ends if e>s}
 sizes={z for z in sizes if 0<z<0x10000}
 offs=nums(node.get('file_offset'))+nums(node.get('source_file_offset'))
 for s in starts:
  offs.append(HEADER+s)  # resident CS-relative
  for o in OVERLAYS:      # every overlay whose load range holds the address
   base=o['relative_load_segment']*16
   if base<=s<base+o['initialized_bytes']:offs.append(o['source_file_offset']+s-base)
 return [(o,z) for o in offs for z in sizes]

def recovered_ranges(image,regs,exclude=()):
 hits=[];unmatched=[]
 files=subprocess.run(['git','ls-files','--cached','--others','--exclude-standard','*.json'],cwd=ROOT,capture_output=True,text=True,check=True).stdout.split()
 files=[f for f in files if f!=str(OUT.relative_to(ROOT)) and f not in exclude]
 for rel in files:
  nodes=[]
  try:walk(json.load(open(ROOT/rel)),nodes,rel)
  except (json.JSONDecodeError,UnicodeDecodeError):continue
  for node,_ in nodes:
   found=None
   for off,size in candidates(node,regs):
    if 0<=off and off+size<=len(image) and hashlib.sha256(image[off:off+size]).hexdigest()==node['sha256']:
     found=(off,off+size);break
   if found:hits.append((found[0],found[1],rel))
   elif candidates(node,regs):unmatched.append(rel)
 return hits,unmatched,len(set(h[2] for h in hits))

def functions(regs):
 """{(region, linear address): [file offsets of instructions]}"""
 out={}
 contexts=[('resident',ANALYSIS/'pcplus-main/functions')]+[
  ('overlay %d'%n,ANALYSIS/('pcplus-overlay-anchored-%02d/functions'%n)) for n in range(1,32)]
 byname={r[0]:r for r in regs}
 for name,d in contexts:
  _,lin,fo,sz=byname[name]
  for p in sorted(d.glob('*-asm.json')):
   addr=int(p.name.split('-')[0],16)
   if not lin<=addr<lin+sz:continue
   text=inner(p)['normalized_result']
   ins=[int(m.group(1),16) for m in re.finditer(r'^0x([0-9a-f]+):',text,re.M)]
   ins=[fo+a-lin for a in ins if lin<=a<lin+sz]
   if ins:out[(name,addr)]=ins
 return out

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--list-open',type=int,default=0)
 a=ap.parse_args()
 image=ORIGINAL.read_bytes()
 regs=regions();hits,unmatched,nfiles=recovered_ranges(image,regs)
 covered=bytearray(len(image));analyzed=bytearray(len(image))
 for s,e,f in hits:
  covered[s:e]=b'\1'*(e-s)
  if not f.startswith(LIFTED):analyzed[s:e]=b'\1'*(e-s)
 funcs=functions(regs)
 per=defaultdict(lambda:dict(functions=0,recovered=0,partial=0,instructions=0,covered_instructions=0))
 rows=[]
 for (reg,addr),ins in sorted(funcs.items()):
  c=sum(covered[i] for i in ins);r=per[reg]
  r['functions']+=1;r['instructions']+=len(ins);r['covered_instructions']+=c
  frac=c/len(ins)
  if frac>=0.9:r['recovered']+=1
  elif c:r['partial']+=1
  rows.append(dict(region=reg,address='0x%x'%addr,file_offset=min(ins),instructions=len(ins),covered=c))
 tot=dict(functions=0,recovered=0,partial=0,instructions=0,covered_instructions=0)
 for r in per.values():
  for k in tot:tot[k]+=r[k]
 # documented: an analysed module, or a lifted function with an analyst name and
 # summary in reconstruction/names/names.json (docs/recovered/)
 names_path=ROOT/'reconstruction/names/names.json'
 named=set()
 if names_path.exists():
  for k in json.loads(names_path.read_text())['functions']:
   reg,adr=k.rsplit(':',1);named.add(('resident' if reg=='resident' else 'overlay %s'%reg,0x10000+int(adr,16)))
 documented=sum(len(ins) if key in named else sum(analyzed[i] for i in ins) for key,ins in funcs.items())
 code_bytes={n:sz for n,_,_,sz in regs}
 byte_cov={n:sum(covered[fo:fo+sz]) for n,_,fo,sz in regs}
 result=dict(
  original_sha256=hashlib.sha256(image).hexdigest(),
  record_files=nfiles,verified_ranges=len(hits),unverified_hashed_ranges=len(unmatched),
  verified_original_bytes=sum(covered),
  totals=tot,
  instruction_coverage=round(tot['covered_instructions']/tot['instructions'],4),
  analyzed_instructions=sum(analyzed[i] for ins in funcs.values() for i in ins),
  analyzed_instruction_coverage=round(sum(analyzed[i] for ins in funcs.values() for i in ins)/tot['instructions'],4),
  lifted_sources=list(LIFTED),
  documented_functions=sum(1 for key,ins in funcs.items() if key in named or sum(analyzed[i] for i in ins)>=0.9*len(ins)),
  documented_instructions=documented,
  documented_instruction_coverage=round(documented/tot['instructions'],4),
  code_region_bytes=sum(code_bytes.values()),covered_code_region_bytes=sum(byte_cov.values()),
  analyzed_code_region_bytes=sum(sum(analyzed[fo:fo+sz]) for n,_,fo,sz in regs),
  regions={n:dict(per[n],region_bytes=code_bytes[n],covered_bytes=byte_cov[n]) for n,_,_,_ in regs},
  open_functions=[r for r in rows if r['covered']<0.9*r['instructions']],
 )
 OUT.write_text(json.dumps(result,indent=1)+'\n')
 print('record files %d, verified ranges %d (unverified %d), original bytes %d'%(nfiles,len(hits),len(unmatched),sum(covered)))
 print('documented (analysed module, or named and summarised lift): %d functions, %d instructions = %.1f%%'%(
  result['documented_functions'],documented,100*result['documented_instruction_coverage']))
 print('analysed modules alone: %d instructions = %.1f%%'%(result['analyzed_instructions'],100*result['analyzed_instruction_coverage']))
 print('functions %d: recovered %d, partial %d; instructions %d/%d = %.1f%%'%(
  tot['functions'],tot['recovered'],tot['partial'],tot['covered_instructions'],tot['instructions'],100*result['instruction_coverage']))
 print('code region bytes %d/%d = %.1f%% (analysed %.1f%%)'%(result['covered_code_region_bytes'],result['code_region_bytes'],
  100*result['covered_code_region_bytes']/result['code_region_bytes'],100*result['analyzed_code_region_bytes']/result['code_region_bytes']))
 for n,_,_,_ in regs:
  r=per[n]
  if r['functions']:print('  %-11s %4d fn  %4d rec  %3d part  %5d/%5d ins'%(n,r['functions'],r['recovered'],r['partial'],r['covered_instructions'],r['instructions']))
 if a.list_open:
  for r in sorted(result['open_functions'],key=lambda r:-(r['instructions']-r['covered']))[:a.list_open]:print(r)
 if unmatched:print('unverified:',sorted(set(unmatched)))

if __name__=='__main__':main()
