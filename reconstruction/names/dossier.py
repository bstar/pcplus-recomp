#!/usr/bin/env python3
"""Analyst step: write one naming dossier per lifted region to a directory outside
Git. Each function in reconstruction/{zmodem,overlays,gaps} gets its lifted
assembly, REA pseudocode, callers, callees and the DS strings it points at.

The dossiers quote original program text and REA output, so they must not be
committed; only the names and summaries an analyst derives from them are
(reconstruction/names/functions.json). Run inside ./tools/dev (needs nasm).

  python3 reconstruction/names/dossier.py OUTDIR
"""
import json,re,subprocess,sys,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'reconstruction'))
import lift
DS_FILE=0x1200+0x1e620   # DGROUP = SS 0x1e62 in the MZ header; DS=SS throughout
LIFTED=['zmodem','overlays','gaps']

def files():
 """(asm path, region) for every lifted source."""
 out=[]
 for d in LIFTED:
  prov=json.loads((ROOT/'reconstruction'/d/'provenance.json').read_text())
  for u in prov.get('files') or prov.get('units'):
   region=u.get('region',u.get('overlay'))
   out.append((ROOT/u['file'],region))
 return list(dict.fromkeys(out))

def label_map(path):
 """Label -> CS-relative address, from NASM's own symbol map."""
 with tempfile.TemporaryDirectory(prefix='dossier-') as d:
  w=Path(d)/'w.asm';m=Path(d)/'w.map'
  w.write_text('[map symbols %s]\n%%include "%s"\n'%(m,path))
  subprocess.run(['nasm','-fbin','-I',lift.INCLUDE,'-I',lift.INCLUDE2,str(w),'-o',str(Path(d)/'w.bin')],check=True)
  out={}
  for line in m.read_text().splitlines():
   f=line.split()
   if len(f)==3 and re.fullmatch(r'[0-9A-F]+',f[1]):out[f[2]]=int(f[1],16)
  return out

def chain(region):
 if region=='resident':return ['resident']
 out=[];n=region
 while n:out.append(n);n=lift.overlay(n)['parent_id']
 return out+['resident']

def string_at(img,off):
 p=DS_FILE+off
 if not 0<=p<len(img):return None
 e=img.find(b'\0',p,p+200)
 if e-p<4:return None
 s=img[p:e]
 if sum(32<=c<127 for c in s)<0.9*len(s):return None
 return s.decode('latin-1')[:70]

def main():
 out=Path(sys.argv[1]);out.mkdir(parents=True,exist_ok=True)
 img=lift.image()
 regions={}   # region -> list of (path, labels, lines)
 for path,region in files():
  regions.setdefault(region,[]).append((path,label_map(path),path.read_text().splitlines()))
 # function labels: every label at a REA/lifter function entry (fn_, entry_, named)
 funcs={}     # (region, addr) -> dict
 for region,parts in regions.items():
  for path,labels,lines in parts:
   cur=None
   for line in lines:
    m=re.match(r'^([A-Za-z_]\w*):\s*$',line)
    if m and not m[1].startswith('L_'):
     cur=(region,labels[m[1]]);funcs[cur]=dict(region=region,address=labels[m[1]],label=m[1],file=str(path.relative_to(ROOT)),lines=[])
     continue
    if line.startswith('SECTION '):cur=None;continue
    if cur and (line.startswith('L_') or line.startswith('        ') or line.startswith(';')):funcs[cur]['lines'].append(line)
 # names visible per region, for resolving ext_XXXX and cross-file calls
 byaddr={}
 for (region,a),f in funcs.items():byaddr[region,a]=f['label']
 sym={int(a,16):v['name'] for a,v in json.loads((ROOT/'reconstruction/symbols.json').read_text())['functions'].items()}
 def resolve(region,a):
  for r in chain(region):
   if (r,a) in byaddr:return r,byaddr[r,a]
  if a in sym:return 'resident',sym[a]
  return None,None
 callers={}
 for key,f in funcs.items():
  calls=[]
  for line in f['lines']:
   m=re.search(r'\b(call|jmp)\s+(?:near\s+)?([A-Za-z_]\w*)\s*$',line)
   if not m:continue
   name=m[2];a=None
   if re.fullmatch(r'ext_[0-9a-f]{4}',name):a=int(name[4:],16)
   else:
    for path,labels,_ in regions[f['region']]:
     if name in labels:a=labels[name];break
    if a is None:a=next((x for x,n in sym.items() if n==name),None)
   if a is None:continue
   r,n=resolve(f['region'],a)
   if r is None or (m[1]=='jmp' and (r,a)==key):continue
   if m[1]=='jmp' and r==f['region'] and not (r,a) in funcs:continue
   calls.append((r,a,n))
   callers.setdefault((r,a),set()).add(key)
  f['calls']=sorted(set(calls),key=lambda x:(str(x[0]),x[1]))
 rea={}
 for region in regions:
  _,_,_,d=lift.region(region)
  for p in d.glob('*.c'):rea[region,int(p.stem,16)-0x10000]=p
 for region,parts in sorted(regions.items(),key=lambda x:str(x[0])):
  doc=['# Naming dossier: %s'%('resident code' if region=='resident' else 'overlay %d'%region),
   'Not for Git: quotes original strings and REA output.','']
  for key in sorted(k for k in funcs if k[0]==region):
   f=funcs[key];a=key[1]
   strings=[]
   for line in f['lines']:
    for x in re.findall(r'(?<![\[\w+-])0x([0-9a-f]{3,4})\b(?![\]])',line):
     s=string_at(img,int(x,16))
     if s and (x,s) not in strings:strings.append((x,s))
   doc+=['','## %s  (%s 0x%04x)'%(f['label'],'resident' if region=='resident' else 'ov%d'%region,a),
    'file: %s'%f['file'],
    'callers: '+(', '.join(sorted('%s'%funcs[c]['label'] if funcs[c]['region']==region else '%s(ov%s)'%(funcs[c]['label'],funcs[c]['region']) for c in callers.get(key,()))) or 'none direct (table, pointer or overlay entry)'),
    'calls: '+(', '.join(n for _,_,n in f['calls']) or 'none')]
   if strings:doc.append('DS strings: '+'; '.join('0x%s=%r'%s for s in strings))
   doc+=['```asm',*f['lines'][:400],'```']
   c=rea.get(key)
   if c:
    body=c.read_text().split('\n',2)[-1].strip()
    doc+=['REA pseudocode:','```c',*body.splitlines()[:250],'```']
  name='resident' if region=='resident' else 'overlay%02d'%region
  (out/(name+'.md')).write_text('\n'.join(doc)+'\n')
 todo=[dict(region=k[0],address='0x%04x'%k[1],label=f['label']) for k,f in sorted(funcs.items(),key=lambda x:(str(x[0][0]),x[0][1]))]
 (out/'functions.json').write_text(json.dumps(todo,indent=0)+'\n')
 print('%d functions in %d regions -> %s'%(len(funcs),len(regions),out))
if __name__=='__main__':main()
