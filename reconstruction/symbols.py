#!/usr/bin/env python3
"""Analyst step: collect the names the feature documents already give resident
functions into reconstruction/symbols.json, so lifted sources use them.

Names come from three places, most trusted first:
- SHARED: generic names for widely shared services;
- CRT: C runtime routines identified by behaviour in the documents and modules
  that use them (fopen, strcpy, setjmp...), named crt_*;
- docs/*.md table rows pairing a name with a resident address
  (`| name | addr |` or `| addr..end | name |`), weighted 2 per document;
- `%define name 0xADDR` in src/ and reconstruction/ modules (not the generated
  lifts), weighted 1 per file.
A name is kept only when REA exported a resident function at exactly that
address, so data addresses and sizes in the same tables are ignored. Names that
embed the address (keyboard_service_1bbe) are only a last resort. The best
scored name wins; the others are kept as aliases. Reads the REA exports (outside Git); the default
build never runs this.

  python3 reconstruction/symbols.py
"""
import collections,json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'reconstruction/symbols.json'
RESIDENT=53456
A=r'`?(?:0x1?)?([0-9a-fA-F]{4,5})(?:\s*\.\.\s*`?(?:0x1?)?[0-9a-fA-F]{4,5})?[^|`]*`?'
N=r'`?([a-z][a-z0-9]*_[a-z0-9_]+)`?'
NAME_FIRST=re.compile(r'^\|\s*'+N+r'\s*\|\s*'+A+r'\s*\|')
ADDR_FIRST=re.compile(r'^\|\s*'+A+r'\s*\|\s*'+N+r'\s*\|')
DEFINE=re.compile(r'^\s*%define\s+([a-z][a-z0-9]*_[a-z0-9_]+)\s+(?:0x)?([0-9a-fA-F]{4})h?\s*(?:;.*)?$',re.M)

# Shared services whose callers in many modules each named them after their own
# use; these generic names were chosen from those documents' descriptions.
SHARED={0x3226:'ui_status_message',0x31bb:'ui_notice',0x3fc7:'ui_window_save',0x4015:'ui_window_restore',
 0x4056:'ui_window_draw',0x427f:'ui_error_message',0x6b42:'ui_cursor_pop',0x6b5a:'ui_cursor_push',
 0x75e8:'ui_printf',0x3f4b:'keyboard_escape_pressed',0xabca:'uart_clear_receive_buffer',
 0x5ca0:'uart_header_byte',0x376d:'sound_beep'}
# C runtime routines linked into the resident image; each is identified by its
# callers in the cited modules, not by original symbols.
CRT={0x8268:'strcpy',0x82b6:'sprintf',0x8318:'fclose',0x83c6:'strrchr',0x841a:'fopen',
 0x8436:'putc',0x845a:'fread',0x853a:'fseek',0x85b4:'memmove',0x86ac:'fwrite',0x896a:'system',
 0x8bea:'strcat',0x8c2a:'strchr',0x8c54:'fflush',0x8d18:'strlen',0x8e12:'getenv',0x8e6c:'itoa',
 0x8e88:'fputs',0x8ed8:'ftell',0x9048:'setjmp',0x9065:'longjmp',0x9086:'unlink',0x9128:'strupr',
 0x93de:'strcmpi',0x984e:'atoi',0x9be8:'strlwr',0x9c06:'strncmp'}

# DS globals: (address, bytes, name, document that establishes the role).
# Lifted code names direct [addr] operands inside these spans (name+k).
GLOBALS=[
 (0x3996,2,'transfer_protocol','docs/TRANSFER_SESSION.md'),
 (0x39c0,2,'transfer_buffer','docs/TRANSFER_SESSION.md'),
 (0xcd34,2,'transfer_buffer_used','docs/TRANSFER_SESSION.md'),
 (0xcc9a,2,'transfer_block_number','docs/TRANSFER_SESSION.md'),
 (0xcd80,2,'transfer_accepted_count','docs/TRANSFER_SESSION.md'),
 (0xcd8a,2,'transfer_error_count','docs/TRANSFER_SESSION.md'),
 (0x8ffa,4,'transfer_received_bytes','docs/TRANSFER_SESSION.md'),
 (0xcb2c,4,'transfer_session_bytes','docs/TRANSFER_SESSION.md'),
 (0x9006,4,'transfer_declared_length','docs/TRANSFER_SESSION.md'),
 (0xcbaa,2,'transfer_file','docs/TRANSFER_SESSION.md'),
 (0xcd94,10,'transfer_abort_context','docs/TRANSFER_SESSION.md'),
 (0xcdcc,2,'transfer_streaming','docs/TRANSFER_SESSION.md'),
 (0xce06,4,'transfer_start_time','docs/TRANSFER_SESSION.md'),
 (0x905a,4,'transfer_rate','docs/TRANSFER_SESSION.md'),
 (0x1d1e,2,'transfer_flow_gate','docs/TRANSFER_SESSION.md'),
 (0x8fea,2,'zm_tx_frame_mode','docs/ZMODEM_NATIVE.md'),
 (0x8ff2,2,'zm_tx_crc32','docs/ZMODEM_NATIVE.md'),
 (0xd112,2,'zm_rx_frame_type','docs/ZMODEM_NATIVE.md'),
 (0x9000,2,'zm_rx_crc32','docs/ZMODEM_NATIVE.md'),
 (0xd006,2,'zm_escape_controls','docs/ZMODEM_NATIVE.md'),
 (0x9002,2,'zm_last_sent','docs/ZMODEM_NATIVE.md'),
 (0xcd26,4,'zm_rx_header','docs/ZMODEM_NATIVE.md'),
 (0xcd2e,4,'zm_tx_header','docs/ZMODEM_NATIVE.md'),
 (0xcb60,4,'zs_position','docs/ZMODEM_NATIVE.md'),
 (0x904e,4,'zs_acked_position','docs/ZMODEM_NATIVE.md'),
 (0x9052,4,'zr_position','docs/ZMODEM_NATIVE.md'),
 (0xd11a,2,'zr_payload_count','docs/ZMODEM_NATIVE.md'),
 (0x905e,4,'zr_file_size','docs/ZMODEM_NATIVE.md'),
 (0xcb64,4,'zr_file_mtime','docs/ZMODEM_NATIVE.md'),
]

def entries():
 out=set()
 for p in (ROOT/'analysis/pcplus-main/functions').glob('*-asm.json'):
  a=int(p.name.split('-')[0],16)-0x10000
  if 0<=a<RESIDENT:out.add(a)
 return out

def main():
 seen=collections.defaultdict(set)
 known=entries();cites=collections.defaultdict(collections.Counter);docs=collections.defaultdict(set)
 for path in sorted([*ROOT.glob('src/**/*.asm'),*ROOT.glob('src/**/*.inc'),*ROOT.glob('reconstruction/**/*.asm'),*ROOT.glob('reconstruction/**/*.inc')]):
  rel=str(path.relative_to(ROOT))
  if re.match(r'reconstruction/(gaps|overlays|zmodem)/',rel):continue
  for m in DEFINE.finditer(path.read_text(errors='replace')):
   a=int(m[2],16)
   if a in known and rel not in docs[a]|seen[a,m[1]]:cites[a][m[1]]+=1;seen[a,m[1]].add(rel);docs[a].add(rel)
 for p in sorted((ROOT/'docs').glob('*.md')):
  for line in p.read_text(errors='replace').splitlines():
   m=NAME_FIRST.match(line)
   if m:name,addr=m[1],m[2]
   else:
    m=ADDR_FIRST.match(line)
    if not m:continue
    addr,name=m[1],m[2]
   a=int(addr,16)
   if len(addr)==5:
    if not addr.startswith('1'):continue
    a-=0x10000
   if a not in known or name.startswith('ev_'):continue
   rel=str(p.relative_to(ROOT))
   if rel not in seen[a,name]:cites[a][name]+=2;seen[a,name].add(rel);docs[a].add(rel)
 table={};used={}
 for a,n in CRT.items():cites[a]['crt_'+n]+=1000
 for a,n in SHARED.items():cites[a][n]+=1000
 for a in sorted(cites):
  def score(n):return ('%04x'%a in n,-cites[a][n],len(n),n)
  ranked=sorted(cites[a],key=score);name=ranked[0]
  if name in used:name='%s_%04x'%(name,a)
  used[name]=a
  table['%04x'%a]=dict(name=name,aliases=ranked[1:],docs=sorted(docs[a]))
 OUT.write_text(json.dumps(dict(
  scope='Resident function names cited by feature documents, keyed by CS-relative address. Analyst annotations, not original symbols.',
  functions=table,
  globals={'%04x'%a:dict(name=n,bytes=b,docs=[d]) for a,b,n,d in sorted(GLOBALS)}),indent=1)+'\n')
 spans=sorted((a,a+b) for a,b,_,_ in GLOBALS)
 assert all(x[1]<=y[0] for x,y in zip(spans,spans[1:])),'overlapping globals'
 print('%d resident function names (%d with aliases)'%(len(table),sum(1 for v in table.values() if v['aliases'])))
if __name__=='__main__':main()
