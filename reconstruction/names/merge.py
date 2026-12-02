#!/usr/bin/env python3
"""Analyst step: validate analyst naming batches and merge them into
reconstruction/names/names.json, the committed table of function names,
summaries and DS global names for the lifted sources.

Checks: every function the dossier listed (functions.json from dossier.py, and
targets.json from targets.py when present) is present once; names are valid,
unique across regions and do not collide with reconstruction/symbols.json
names for other addresses; summaries do not reproduce four or more consecutive
words of original program text (the original is read for this check only).

  python3 reconstruction/names/merge.py DOSSIER_DIR BATCH.json [BATCH.json...]
"""
import json,re,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
OUT=ROOT/'reconstruction/names/names.json'
NAME=re.compile(r'^[a-z][a-z0-9]*_[a-z0-9_]+$')
RESERVED={'byte','word','dword','short','near','far','ptr','seg','wrt','strict','times','section','segment','org','bits','cpu'}

def words(s):return re.findall(r"[A-Za-z0-9']+",s)

def main():
 dossier=Path(sys.argv[1]);batches=[Path(p) for p in sys.argv[2:]]
 todo=json.loads((dossier/'functions.json').read_text())
 if (dossier/'targets.json').exists():todo+=json.loads((dossier/'targets.json').read_text())   # targets.py
 want={(str(t['region']),int(t['address'],16)):t['label'] for t in todo}
 module={(str(t['region']),int(t['address'],16)):t['recovered_by'] for t in todo if t.get('recovered_by')}
 sym=json.loads((ROOT/'reconstruction/symbols.json').read_text())
 symname={v['name']:int(a,16) for a,v in sym['functions'].items()}
 symglob={int(a,16) for a in sym['globals']}
 original=(ROOT/'analysis/pcplus-originals/PCPLUS-main-2.01.EXE').read_bytes().decode('latin-1')
 orig_lower=original.lower()
 funcs={};regions={};globs={};problems=[]
 for b in batches:
  d=json.loads(b.read_text())
  for r,t in d.get('regions',{}).items():regions.setdefault(str(r),[]).append(t)
  for f in d['functions']:
   key=(str(f['region']),int(f['address'],16))
   if key not in want:problems.append('%s: %s %s not in dossier'%(b.name,*key));continue
   if key in funcs:problems.append('%s: duplicate %s %x'%(b.name,*key));continue
   funcs[key]=dict(name=f['name'],summary=f['summary'].strip(),confidence=f.get('confidence','medium'))
   if key in module:funcs[key]['recovered_by']=module[key]
  for g in d.get('globals',[]):
   a=int(g['address'],16)
   if a in symglob:continue
   if a not in globs or {'high':2,'medium':1,'low':0}[g.get('confidence','medium')]>{'high':2,'medium':1,'low':0}[globs[a]['confidence']]:
    globs[a]=dict(name=g['name'],bytes=int(g.get('bytes',2)),summary=g['summary'].strip(),confidence=g.get('confidence','medium'))
 missing=[k for k in want if k not in funcs]
 for k in missing:problems.append('missing %s %x (%s)'%(k[0],k[1],want[k]))
 # names: validity and global uniqueness
 used={}
 for key,f in sorted(funcs.items(),key=lambda x:(x[0][0]!='resident',x[0])):
  n=f['name']
  if not NAME.match(n) or len(n)>40 or n in RESERVED or re.search(r'(?<![a-z])[0-9a-f]{4}(?![0-9a-z])',n):
   problems.append('bad name %r at %s %x'%(n,*key));continue
  taken=used.get(n) or ((('resident',symname[n]) if n in symname else None))
  if taken and taken!=key:
   suffix='_ov%s'%key[0] if key[0]!='resident' else '_r'
   alt=n[:40-len(suffix)]+suffix;i=2
   while alt in used or alt in symname:alt='%s%d'%(n[:37],i);i+=1
   f['name']=alt;n=alt
  used[n]=key
 gnames={}
 for a,g in sorted(globs.items()):
  n=g['name']
  if not NAME.match(n) or len(n)>40 or n in used or n in symname:
   n=n if NAME.match(n) else 'g_'+re.sub(r'[^a-z0-9_]','_',n.lower())
   n=(n+'_var')[:40] if n in used or n in symname else n
  while n in gnames:n=n[:37]+'_2'
  g['name']=n;gnames[n]=a
 spans=sorted((a,a+g['bytes']) for a,g in globs.items())
 for (a,e),(b,_) in zip(spans,spans[1:]):
  if e>b:problems.append('overlapping globals %x..%x and %x'%(a,e,b));globs[a]['bytes']=b-a
 # summaries must paraphrase: flag 4+ word runs that occur in the original
 texts=[('%s %x'%k,f['summary']) for k,f in funcs.items()]+[('global %x'%a,g['summary']) for a,g in globs.items()]
 texts+=[('region %s'%r,' '.join(t)) for r,t in regions.items()]
 for where,text in texts:
  w=words(text)
  for i in range(len(w)-3):
   run=' '.join(w[i:i+4])
   if len(run)>=16 and run.lower() in orig_lower:problems.append('summary quotes original at %s: %r'%(where,run))
 OUT.write_text(json.dumps(dict(
  scope='Analyst names and one-line summaries for functions in the lifted sources (reconstruction/zmodem, overlays, gaps), '
   'for entry points in analysed modules that lifted code calls, and DS globals they use. Derived from the lifted code, REA pseudocode and feature documents; not original symbols.',
  regions={r:' '.join(t) for r,t in sorted(regions.items())},
  functions={'%s:%04x'%k:v for k,v in sorted(funcs.items(),key=lambda x:(x[0][0]!='resident',int(x[0][0]) if x[0][0].isdigit() else 0,x[0][1]))},
  globals={'%04x'%a:g for a,g in sorted(globs.items())}),indent=1)+'\n')
 low=sum(f['confidence']=='low' for f in funcs.values())
 print('%d functions (%d low confidence), %d globals, %d regions; %d problems'%(len(funcs),low,len(globs),len(regions),len(problems)))
 for p in problems[:80]:print('  '+p)
 return 1 if problems else 0
if __name__=='__main__':sys.exit(main())
