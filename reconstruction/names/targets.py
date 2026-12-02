#!/usr/bin/env python3
"""Analyst step: write a naming dossier for the targets lifted code still calls by
address (ext_XXXX). These are entry points inside analysed modules that neither
REA's function list nor a feature-document table names: resident routines REA
folded into a larger function, and overlay services recovered by named modules.

Each target gets its region, the lifted functions that call it, the feature
documents and module sources that cite it, and a disassembly of the original.
Like dossier.py the output quotes the original, so it stays outside Git; the
names derived from it go into reconstruction/names/names.json via merge.py,
which reads OUTDIR/targets.json alongside the function dossier. Run inside
./tools/dev (needs ndisasm).

  python3 reconstruction/names/targets.py OUTDIR
"""
import json,re,subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'reconstruction'))
import coverage,lift
from dossier import chain,files

def owner(region,a):
 """The region in `region`'s load chain whose image holds address a."""
 for r in chain(region):
  base,_,size,_=lift.region(r)
  if base<=a<base+size:return r
 return None

def main():
 out=Path(sys.argv[1]);out.mkdir(parents=True,exist_ok=True)
 img=lift.image()
 hits,_,_=coverage.recovered_ranges(img,coverage.regions())
 lifted={'reconstruction/%s/provenance.json'%d for d in ('zmodem','overlays','gaps')}
 targets={}
 for path,region in files():
  cur=None
  for line in path.read_text().splitlines():
   m=re.match(r'^([A-Za-z_]\w*):\s*$',line)
   if m and not m[1].startswith('L_'):cur=m[1]
   if line.startswith('SECTION '):cur='section start'
   for x in re.findall(r'\bext_([0-9a-f]{4})\b',line):
    a=int(x,16);r=owner(region,a)
    if r is None:continue
    targets.setdefault((r,a),set()).add('%s (%s)'%(cur,region if region=='resident' else 'ov%d'%region))
 docs=[(p,p.read_text(errors='replace').splitlines()) for p in sorted((ROOT/'docs').glob('*.md'))]
 doc=['# Naming dossier: entry points lifted code calls by address','Not for Git: quotes original bytes.','']
 todo=[]
 for (r,a),callers in sorted(targets.items(),key=lambda x:(str(x[0][0]),x[0][1])):
  base,fo,size,_=lift.region(r);off=fo+a-base
  srcs=sorted({src for s,e,src in hits if s<=off<e}-lifted)
  pat=re.compile(r'(?<![0-9a-fA-F])(?:0x1?)?%04x(?![0-9a-fA-F])'%a,re.I)
  cites=['%s: %s'%(p.name,l.strip()[:220]) for p,ls in docs for l in ls if pat.search(l)][:8]
  dis=subprocess.run(['ndisasm','-b16','-o','0x%x'%a,'-'],input=img[off:off+160],capture_output=True,check=True).stdout.decode().splitlines()
  lines=[]
  for l in dis:
   lines.append(l)
   if len(lines)>=45 or re.search(r'\s(ret|retf|iret)\b',l):break
  doc+=['','## ext_%04x  (%s 0x%04x)'%(a,r if r=='resident' else 'ov%d'%r,a),
   'called from: '+', '.join(sorted(callers)),
   'recovered by: '+(', '.join(srcs) or 'unknown'),
   *(['cited in:',*('  '+c for c in cites)] if cites else ['cited in: no feature document']),
   '```asm',*lines,'```']
  todo.append(dict(region=r,address='0x%04x'%a,label='ext_%04x'%a,recovered_by=srcs))
 (out/'targets.md').write_text('\n'.join(doc)+'\n')
 (out/'targets.json').write_text(json.dumps(todo,indent=0)+'\n')
 print('%d targets -> %s'%(len(todo),out))
if __name__=='__main__':main()
