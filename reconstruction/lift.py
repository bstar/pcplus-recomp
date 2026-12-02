#!/usr/bin/env python3
"""Shared analyst lifter: original PCPlus 2.01 code range -> exact, editable NASM.

Analyst only. It reads the local original executable and REA function exports
under analysis/ (both outside Git); ordinary builds never import it.

Code versus data comes from the REA instruction addresses of every function
export in the region's context; bytes no export decodes are emitted as `db`
with a comment. Each instruction is disassembled with ndisasm and re-assembled
with NASM. When the plain text does not reproduce the original encoding, the
encodings.inc macros (register direction, immediate width) are tried. There
is no fallback to opaque instruction bytes: an instruction that cannot be
reproduced exactly is an error.

Branch and call targets inside the lifted range become labels. Function entries
take the caller's names, or fn_XXXX. Targets outside the range keep their
numeric address through a named %define, so the flat image is position-exact.
Resident functions named in reconstruction/symbols.json (reconstruction/symbols.py)
use those names, both as labels inside a lifted range and as %defines outside it;
anything else is fn_XXXX, L_XXXX or ext_XXXX.
"""
import functools,hashlib,json,re,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
ANALYSIS=ROOT/'analysis'
ORIGINAL=ANALYSIS/'pcplus-originals/PCPLUS-main-2.01.EXE'
SHA='6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904'
INCLUDE=str(ROOT/'reconstruction/uart')+'/'
INCLUDE2=str(ROOT/'reconstruction')+'/'
HEADER=0x1200;RESIDENT=53456
LOAD_DIRECTION=(0x02,0x03,0x0a,0x0b,0x12,0x13,0x1a,0x1b,0x22,0x23,0x2a,0x2b,0x32,0x33,0x3a,0x3b,0x8a,0x8b)

ADDRESS_NAME=re.compile(r'(fn|entry|ext|L)_[0-9a-f]{4}')

@functools.lru_cache(maxsize=None)
def _names_table():
 path=ROOT/'reconstruction/names/names.json'
 return json.loads(path.read_text()) if path.exists() else {}

def region_names(where):
 """CS-relative address -> analyst name for one region (reconstruction/names/names.json)."""
 key=str(where);out={}
 for k,v in _names_table().get('functions',{}).items():
  r,a=k.rsplit(':',1)
  if r==key:out[int(a,16)]=v['name']
 return out

def symbols(trampolines=True):
 """CS-relative resident address -> name: reconstruction/names/names.json (the
 reviewed analyst table, which keeps a documents name unless it was misleading),
 else reconstruction/symbols.json (names harvested from feature documents)."""
 out={}
 path=ROOT/'reconstruction/symbols.json'
 if path.exists():
  out={int(a,16):v['name'] for a,v in json.loads(path.read_text())['functions'].items()}
 out.update(region_names('resident'))
 if trampolines:
  for a,n in trampoline_names().items():out.setdefault(a,n)
 return out

TRAMP=re.compile(rb'\xea(..)\x00\x00\x9a\xec\x02\xec\x0a(..)',re.S)

@functools.lru_cache(maxsize=None)
def trampoline_names():
 """Resident PLINK86 trampoline address -> 'ovl_' + the analyst name of the overlay
 function it enters, where that function is named."""
 _,fo,size,_=region('resident');raw=image()[fo:fo+size];out={};seen={}
 for m in TRAMP.finditer(raw):
  tgt=int.from_bytes(m[1],'little');ov=int.from_bytes(m[2],'little')
  n=ov and chain_names(ov,trampolines=False).get(tgt)
  if not n:continue
  n='ovl_'+n;seen[n]=seen.get(n,0)+1
  out[m.start()]=n if seen[n]==1 else '%s_%d'%(n,seen[n])
 return out

def chain_names(where,trampolines=True):
 """Names visible from `where`: its own overlay, then its parents (same addresses
 may mean different code in sibling overlays), then resident code."""
 out=dict(symbols(trampolines))
 if where=='resident':return out
 n=where;layers=[]
 while n:layers.append(n);n=overlay(n)['parent_id']
 for n in reversed(layers):out.update(region_names(n))
 return out

def globals_():
 """DS global spans (start, end, name): reconstruction/symbols.json (roles the
 feature documents establish), then reconstruction/names/names.json (analyst table)."""
 path=ROOT/'reconstruction/symbols.json'
 g=dict(json.loads(path.read_text()).get('globals',{})) if path.exists() else {}
 for a,v in _names_table().get('globals',{}).items():g.setdefault(a,v)
 spans=sorted((int(a,16),int(a,16)+v['bytes'],v['name']) for a,v in g.items())
 for (a,e,n),(b,_,m) in zip(spans,spans[1:]):assert e<=b,'globals %s and %s overlap'%(n,m)
 return spans

def _name_globals(text,spans,used):
 """Replace a direct DS operand [0xADDR] inside a known global with [name+k]."""
 def sub(m):
  x=int(m[1],16)
  for a,e,n in spans:
   if a<=x<e:
    used[n]=a;return '[%s%s]'%(n,'+%d'%(x-a) if x>a else '')
  return m[0]
 return re.sub(r'\[(0x[0-9a-f]+)\]',sub,text)

def image():
 data=ORIGINAL.read_bytes();assert hashlib.sha256(data).hexdigest()==SHA,'wrong original';return data

def overlay(n):
 return json.load(open(ANALYSIS/'pcplus-overlays/manifest.json'))['overlays'][n-1]

def region(where):
 """where = 'resident' or overlay number -> (CS-relative base, file offset, bytes, REA dir)."""
 if where=='resident':return 0,HEADER,RESIDENT,ANALYSIS/'pcplus-main/functions'
 o=overlay(where)
 return o['relative_load_segment']*16,o['source_file_offset'],o['initialized_bytes'],ANALYSIS/('pcplus-overlay-anchored-%02d/functions'%where)

def contexts(where):
 """REA export directories whose analysis image loads `where`: its own context
 plus every descendant overlay's (they load their parents), or all for resident."""
 overlays=json.load(open(ANALYSIS/'pcplus-overlays/manifest.json'))['overlays']
 parent={o['id']:o['parent_id'] for o in overlays}
 def chain(n):
  while n:
   yield n;n=parent[n]
 dirs=[ANALYSIS/'pcplus-main/functions'] if where=='resident' else []
 for n in range(1,32):
  if where=='resident' or where in chain(n):dirs.append(ANALYSIS/('pcplus-overlay-anchored-%02d/functions'%n))
 return dirs

def rea_code(where,start,end):
 """Instruction addresses and function entries REA decoded inside [start,end).
 Overlay contexts are synthetic analysis images; every lifted byte is verified
 against the original afterwards, so their subject digests are not compared."""
 starts=set();entries={};called=set()
 for d in contexts(where):
  for p in sorted(d.glob('*-asm.json')):
   a=int(p.name.split('-')[0],16)-0x10000
   rec=json.loads(json.load(open(p))['content'][0]['text'])
   called|={int(x,16) for x in re.findall(r'CALL 0x1000:([0-9a-f]+)$',rec['normalized_result'],re.M)}
   if not start<=a<end:continue
   ins={int(x,16)-0x10000 for x in re.findall(r'^0x([0-9a-f]+):',rec['normalized_result'],re.M)}
   starts|={i for i in ins if start<=i<end}
   entries.setdefault(a,rec['evidence_id'])
 return starts,entries,{c for c in called if start<=c<end}

def _ndisasm(blob,at):
 with tempfile.NamedTemporaryFile(suffix='.bin') as f:
  f.write(blob);f.flush()
  out=subprocess.check_output(['ndisasm','-b16','-o%d'%at,f.name],text=True)
 rows=[]
 for line in out.splitlines():
  m=re.fullmatch(r'([0-9A-F]+)\s+([0-9A-F]+)\s+(.*)',line)
  if m:rows.append((int(m[1],16),bytes.fromhex(m[2]),m[3]))
  elif line.strip().startswith('-') and rows:  # ndisasm continuation of long encodings
   a,b,t=rows[-1];rows[-1]=(a,b+bytes.fromhex(line.strip()[1:]),t)
 return rows

def _short(text,raw):
 if raw[0]==0xeb:return text.replace('jmp ','jmp short ',1)
 if raw[0]==0xe9:return text.replace('jmp ','jmp near ',1)
 if 0x70<=raw[0]<=0x7f or raw[0] in (0xe0,0xe1,0xe2,0xe3):return text.replace(' ',' short ',1)
 return text

def _variants(text,raw):
 out=[]
 if len(raw)==2 and raw[1]>=0xc0 and raw[0] in LOAD_DIRECTION:
  op,operands=text.split(' ',1);out.append(op+'_load '+operands)
 for width in ('byte','word'):
  out.append(re.sub(r',(-?0x[0-9a-f]+)$',r',strict %s \1'%width,text))
 return out

def _assemble_many(items,work):
 """items: [(address, text)] -> list of bytes or None, one NASM run when all assemble."""
 lines=['BITS 16','CPU 8086','%include "encodings.inc"']
 for i,(at,text) in enumerate(items):
  lines+=['SECTION s%d start=%d vstart=%d'%(i,i*16,at),text]
 src=work/'many.asm';src.write_text('\n'.join(lines)+'\n')
 r=subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(src),'-o',str(work/'many.bin')],capture_output=True,text=True)
 if r.returncode:return None
 blob=(work/'many.bin').read_bytes()
 return [blob[i*16:i*16+16] for i in range(len(items))]

def _assemble_one(at,text,work):
 src=work/'one.asm';src.write_text('BITS 16\nCPU 8086\nORG %d\n%%include "encodings.inc"\n%s\n'%(at,text))
 r=subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(src),'-o',str(work/'one.bin')],capture_output=True)
 return (work/'one.bin').read_bytes() if r.returncode==0 else None

def lift(where,start,end,**options):
 """Return (asm text, original bytes, stats). start/end are CS-relative addresses."""
 asm,blob,stats=_lift(where,start,end,**options)
 for k in ('_body','_outside','_labels','_globals'):stats.pop(k)
 return asm,blob,stats

ENDS=re.compile(r'(ret|retf|iret|jmp)\b')

def _linear(blob,start,lo,hi):
 """Instruction addresses when [lo,hi) decodes linearly, after at most three
 leading data bytes, to exactly hi and ends in ret/jmp (or is all NOP padding)."""
 if all(b==0x90 for b in blob[lo-start:hi-start]):return set(range(lo,hi))
 for skip in range(0,min(4,hi-lo)):
  run=[];at=lo+skip;last=''
  for a2,raw,text in _ndisasm(blob[at-start:hi-start],at):
   if a2!=at or text.startswith('db '):break
   run.append(a2);at+=len(raw);last=text
  if run and at==hi and ENDS.match(last):return set(run)
 return set()

def _lift(where,start,end,names=None,externals=None,title='',data_notes=None,decode_unexported=False):
 names=dict(names or {});externals=dict(externals or {});data_notes=data_notes or {}
 img=image();base,fo,size,_=region(where)
 assert base<=start<end<=base+size,(hex(start),hex(end))
 blob=img[fo+start-base:fo+end-base];wide=img[fo+start-base:fo+size]
 starts,entries,called=rea_code(where,start,end)
 # A direct call target REA left undecoded becomes code when linear decoding
 # from it lands exactly on the next decoded instruction (or the range end).
 for c in sorted(called-starts):
  q=c
  while q<end and q not in starts:q+=1
  run=[];at=c
  for a2,raw,text in _ndisasm(blob[c-start:q-start],c):
   if a2!=at or text.startswith('db '):break
   run.append(a2);at+=len(raw)
  if at==q:
   starts|=set(run);entries.setdefault(c,'called; no REA function')
 # Optionally, bytes no REA export decodes and nothing calls directly (code
 # reached through tables or pointers, alignment padding) become code when they
 # decode linearly and end in a transfer of control; otherwise they stay data.
 if decode_unexported and not starts:
  found=_linear(blob,start,start,end)
  if found:
   starts|=found
   if not all(blob[a-start]==0x90 for a in found):entries.setdefault(min(found),'no REA function; decoded linearly')
 rows=[];pos=start
 while pos<end:
  if pos not in starts:
   q=pos
   while q<end and q not in starts:q+=1
   rows.append(('data',pos,blob[pos-start:q-start],None));pos=q;continue
  for at,raw,text in _ndisasm(wide[pos-start:pos-start+max(end-pos,0)+16],pos):
   if at!=pos or at not in starts:break
   if at+len(raw)>end:  # the range ends inside this instruction: keep its bytes as data
    rows.append(('data',pos,blob[pos-start:],None));pos=end;break
   rows.append(('code',at,raw,_short(text,raw)));pos=at+len(raw)
   if pos>=end:break
 code=[r for r in rows if r[0]=='code']
 with tempfile.TemporaryDirectory(prefix='lift-') as d:
  work=Path(d)
  got=_assemble_many([(r[1],r[3]) for r in code],work)
  fixed={};rejected={}
  for i,r in enumerate(code):
   _,at,raw,text=r
   if got is not None and got[i][:len(raw)]==raw and not any(got[i][len(raw):]):continue
   if _assemble_one(at,text,work)==raw:continue
   alt=next((v for v in _variants(text,raw) if v!=text and _assemble_one(at,v,work)==raw),None)
   if alt is None:rejected[at]=text;continue  # e.g. 186+ forms under CPU 8086
   fixed[at]=alt
 if rejected:  # REA decoded these, but no 8086 encoding reproduces them: keep as data
  merged=[]
  for r in rows:
   r=('data',r[1],r[2],None) if r[0]=='code' and r[1] in rejected else r
   if merged and merged[-1][0]=='data' and r[0]=='data' and merged[-1][1]+len(merged[-1][2])==r[1]:
    merged[-1]=('data',merged[-1][1],merged[-1][2]+r[2],None)
   else:merged.append(r)
  rows=merged;code=[r for r in rows if r[0]=='code']
  for at,text in rejected.items():
   holder=max(r[1] for r in rows if r[0]=='data' and r[1]<=at)
   data_notes[holder]=(data_notes.get(holder,'not reproducible as 8086 code')+'; REA reads %x as: %s'%(at,text))
 code_addresses={r[1] for r in code}
 # PLINK86 overlay trampolines inside data
 split=[]
 for r in rows:
  if r[0]!='data':split.append(r);continue
  _,at,raw,_=r;i=0
  for m in TRAMP.finditer(raw):
   if m.start()>i:split.append(('data',at+i,raw[i:m.start()],None))
   split.append(('trampoline',at+m.start(),raw[m.start():m.end()],(int.from_bytes(m[1],'little'),int.from_bytes(m[2],'little'))))
   i=m.end()
  if i<len(raw):split.append(('data',at+i,raw[i:],None))
 rows=split
 # split jump tables (runs of words naming instructions in range) out of data gaps
 split=[]
 for r in rows:
  if r[0]!='data':split.append(r);continue
  kind,at,raw,_=r;i=0;words=[]
  while i+2<=len(raw) and int.from_bytes(raw[i:i+2],'little') in code_addresses:
   words.append(int.from_bytes(raw[i:i+2],'little'));i+=2
  if len(words)>=2:
   split.append(('table',at,raw[:i],words))
   if i<len(raw):split.append(('data',at+i,raw[i:],None))
  else:split.append(r)
 rows=split
 table_targets={t for r in rows if r[0]=='table' for t in r[3]}
 known=chain_names(where)
 for a,n in list(names.items()):
  if ADDRESS_NAME.fullmatch(n) and a in known:del names[a]
 for a,n in known.items():
  if start<=a<end and (a in entries or a in code_addresses):names.setdefault(a,n)
 for a in entries:names.setdefault(a,'fn_%04x'%a)
 for r in rows:
  if r[0]=='trampoline' and r[1] in known and not ADDRESS_NAME.fullmatch(known[r[1]]):names.setdefault(r[1],known[r[1]])
 # branch/call targets
 targets={}
 for _,at,raw,text in code:
  t=fixed.get(at,text)
  m=re.fullmatch(r'(j\w+|loop\w*|call)\s+(?:(short|near)\s+)?(0x[0-9a-f]+)',t)
  if m:targets[at]=(m[1],m[2],int(m[3],16))
 labels={}
 for _,_,tgt in targets.values():
  if start<=tgt<end and tgt in code_addresses:
   labels[tgt]=names.get(tgt,'L_%04x'%tgt)
 for t in table_targets:labels[t]=names.get(t,'L_%04x'%t)
 for a,n in names.items():
  if start<=a<end:labels[a]=n
 spans=globals_();used_globals={}
 outside={}
 for _,_,tgt in targets.values():
  if tgt not in labels:outside[tgt]=externals.get(tgt) or known.get(tgt) or 'ext_%04x'%tgt
 body=[]
 for kind,at,raw,text in rows:
  if at in labels and labels[at]==names.get(at):
   body+=['',labels[at]+':']
  if kind=='trampoline':
   body.append('L_%04x: overlay_trampoline 0x%04x,%d'%(at,text[0],text[1]))
   continue
  if kind=='table':
   body.append('; jump table')
   body.append('L_%04x: dw %s'%(at,','.join(labels[t] for t in text)))
   continue
  if kind=='data':
   note=data_notes.get(at,'bytes REA does not decode as code')
   body.append('; %s'%note)
   for i in range(0,len(raw),16):
    body.append('L_%04x: db %s'%(at+i,','.join('0x%02x'%b for b in raw[i:i+16])) if i==0 else '        db %s'%','.join('0x%02x'%b for b in raw[i:i+16]))
   continue
  t=_name_globals(fixed.get(at,text),spans,used_globals)
  if at in targets:
   op,width,tgt=targets[at]
   sym=labels.get(tgt) or outside.get(tgt)
   t=op+' '+(width+' ' if width else '')+sym
  label='L_%04x'%at if not (at in labels and labels[at]==names.get(at)) else ''
  if at in labels and labels[at]!=names.get(at):label=labels[at]
  body.append(('%s: '%label if label else '        ')+t)
 lines=['; '+title if title else '; Recovered assembly (generated by reconstruction/lift.py).',
  '; Not original source: an exact, editable re-expression of original PCPlus 2.01',
  '; bytes (SHA-256 %s).'%SHA,
  '; Region: %s, CS-relative [0x%04x, 0x%04x), file offset %d, %d bytes.'%(
   'resident code' if where=='resident' else 'overlay %d'%where,start,end,fo+start-base,len(blob)),
  '; Names are analyst annotations (reconstruction/symbols.json for resident services);',
  '; ext_XXXX are unnamed services outside this range.',
  'BITS 16','CPU 8086','ORG 0x%04x'%start]
 lines+=['%%define %s 0x%04x'%(n,a) for a,n in sorted(outside.items())]
 lines+=['%%define %s 0x%04x ; DS global'%(n,a) for n,a in sorted(used_globals.items(),key=lambda x:x[1])]
 lines+=['%include "encodings.inc"','%include "lift.inc"','']+body
 asm='\n'.join(lines)+'\n'
 # whole-unit proof
 with tempfile.TemporaryDirectory(prefix='lift-') as d:
  src=Path(d)/'unit.asm';src.write_text(asm)
  subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(src),'-o',str(Path(d)/'unit.bin')],check=True)
  out=(Path(d)/'unit.bin').read_bytes()
 if out!=blob:
  i=next((i for i in range(min(len(out),len(blob))) if out[i]!=blob[i]),min(len(out),len(blob)))
  raise RuntimeError('unit mismatch at %x (lengths %d/%d)'%(start+i,len(out),len(blob)))
 stats=dict(instructions=len(code),data_bytes=sum(len(r[2]) for r in rows if r[0]=='data'),
  jump_table_bytes=sum(len(r[2]) for r in rows if r[0]=='table'),
  trampolines=sum(r[0]=='trampoline' for r in rows),
  encoding_macros=len(fixed),rejected_rea_instructions=len(rejected),functions=len(entries),external_targets=len(outside),
  file_offset=fo+start-base,bytes=len(blob),sha256=hashlib.sha256(blob).hexdigest(),
  rea_function_evidence={'0x%04x'%a:e for a,e in sorted(entries.items())})
 stats['_body']=body;stats['_outside']=outside;stats['_labels']=labels;stats['_globals']=used_globals
 stats['named_global_operands']=sum(len(re.findall(r'\[[a-z]+_\w*(?:\+\d+)?\]',l)) for l in body)
 return asm,blob,stats

def lift_sections(where,ranges,names=None,title='',decode_unexported=False):
 """Several disjoint ranges of one region in one file, one NASM section each.
 The flat output is the ranges' original bytes, concatenated in order."""
 _,fo,_,_=region(where);base=region(where)[0]
 lines=['; '+title,
  '; Not original source: an exact, editable re-expression of original PCPlus 2.01',
  '; bytes (SHA-256 %s). Each SECTION holds one range at its original address;'%SHA,
  '; the flat output is the ranges concatenated. Calls between sections use labels;',
  '; ext_XXXX are unnamed services outside every range.',
  'BITS 16','CPU 8086']
 bodies=[];outside={};inside={};used_globals={};blobs=[];units=[];offset=0
 for i,(start,end) in enumerate(ranges):
  _,blob,stats=_lift(where,start,end,names=names,decode_unexported=decode_unexported)
  outside.update(stats.pop('_outside'));body=stats.pop('_body');inside.update(stats.pop('_labels'));used_globals.update(stats.pop('_globals'))
  bodies+=['','SECTION r%04x start=%d vstart=0x%04x'%(start,offset,start)]+body
  offset+=len(blob);blobs.append(blob);units.append(dict(start=start,end=end,**stats))
 # a service lifted as a label in another section is referenced by that label
 outside={a:n for a,n in outside.items() if inside.get(a)!=n}
 clash={n for a,n in outside.items()}&set(inside.values())
 assert not clash,'names used for two addresses: %s'%sorted(clash)
 lines+=['%%define %s 0x%04x'%(n,a) for a,n in sorted(outside.items())]
 lines+=['%%define %s 0x%04x ; DS global'%(n,a) for n,a in sorted(used_globals.items(),key=lambda x:x[1])]
 lines+=['%include "encodings.inc"','%include "lift.inc"']+bodies
 asm='\n'.join(lines)+'\n'
 with tempfile.TemporaryDirectory(prefix='lift-') as d:
  src=Path(d)/'unit.asm';src.write_text(asm)
  subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(src),'-o',str(Path(d)/'unit.bin')],check=True)
  assert (Path(d)/'unit.bin').read_bytes()==b''.join(blobs),'sectioned file does not reproduce its ranges'
 return asm,units

def check_sections(asm_path,where,ranges):
 img=image();base,fo,_,_=region(where)
 blob=b''.join(img[fo+s-base:fo+e-base] for s,e in ranges)
 with tempfile.TemporaryDirectory(prefix='lift-') as d:
  out=Path(d)/'unit.bin'
  subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(asm_path),'-o',str(out)],check=True)
  return out.read_bytes()==blob

def check(asm_path,where,start,end):
 """Assemble a committed unit and compare it with the original range."""
 img=image();base,fo,_,_=region(where);blob=img[fo+start-base:fo+end-base]
 with tempfile.TemporaryDirectory(prefix='lift-') as d:
  out=Path(d)/'unit.bin'
  subprocess.run(['nasm','-fbin','-I',INCLUDE,'-I',INCLUDE2,str(asm_path),'-o',str(out)],check=True)
  return out.read_bytes()==blob,blob
