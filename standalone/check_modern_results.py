#!/usr/bin/env python3
"""CPU check of the --modern-results CONNECT policy (src/terminal/modern_results.inc).

The exact include is assembled into a flat 8086 image with its own slot table
and run under Unicorn. Each byte first goes through a Python model of the
recovered first-completion matcher (the model check_modem_responses.py proves
against the linked original), as connection.asm does. See docs/CONNECT_RESULTS.md.
Run: ./tools/dev --command python3 standalone/check_modern_results.py
"""
import json,subprocess,sys,tempfile
from pathlib import Path
from unicorn import Uc,UC_ARCH_X86,UC_MODE_16
from unicorn.x86_const import *
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'standalone'))
SEG=0x1000;BASE=SEG*16;SLOTS=0x8000
HARNESS=f"""BITS 16
CPU 8086
ORG 0
modem_response_slots equ {SLOTS}
entry_feed:
 call modern_results_feed
 hlt
entry_reset:
 call modern_results_reset
 hlt
%include "modern_results.inc"
"""
def model(slots,state,ch):
 for i,slot in enumerate(slots):
  pos=state[i]
  if pos==len(slot):continue
  if ch==slot[pos]:
   state[i]+=1
   if state[i]==len(slot):return i
  else:state[i]=int(bool(slot) and ch==slot[0])
 return 65535
class Policy:
 def __init__(self,image,syms):
  self.uc=Uc(UC_ARCH_X86,UC_MODE_16);self.uc.mem_map(BASE&~0xfff,0x20000)
  self.uc.mem_write(BASE,image);self.syms=syms
  for r in (UC_X86_REG_CS,UC_X86_REG_DS,UC_X86_REG_SS,UC_X86_REG_ES):self.uc.reg_write(r,SEG)
 def call(self,entry,ax=0,bl=0):
  self.uc.reg_write(UC_X86_REG_SP,0xfff0);self.uc.reg_write(UC_X86_REG_AX,ax)
  marks={UC_X86_REG_BX:0x4200|bl,UC_X86_REG_CX:0x4343,UC_X86_REG_DX:0x4444,UC_X86_REG_SI:0x1234,UC_X86_REG_DI:0x5678,UC_X86_REG_BP:0xbabe}
  for r,v in marks.items():self.uc.reg_write(r,v)
  start=BASE+self.syms[entry];self.uc.emu_start(start,start+3,count=20000)
  assert self.uc.reg_read(UC_X86_REG_IP)==self.syms[entry]+3,'did not return'
  for r,v in marks.items():assert self.uc.reg_read(r)==v,('register clobbered',r)
  assert self.uc.reg_read(UC_X86_REG_SP)==0xfff0
  return self.uc.reg_read(UC_X86_REG_AX)
 def attempt(self,slots,text):
  self.uc.mem_write(BASE+SLOTS,b''.join(s+b'\0'*(16-len(s)) for s in slots));self.call('entry_reset')
  state=[0]*11
  for c in text:
   r=self.call('entry_feed',model(slots,state,c),c)
   if r!=0xffff:return r
def build():
 work=Path(tempfile.mkdtemp(prefix='modern-results-'));src=work/'h.asm';src.write_text(HARNESS)
 subprocess.run(['nasm','-fbin','-I',str(ROOT/'src/terminal')+'/',str(src),'-o',str(work/'h.bin')],check=True)
 syms={'entry_feed':0,'entry_reset':4}
 image=(work/'h.bin').read_bytes();assert len(image)<SLOTS
 return image,syms
RATES=['300','1200','2400','4800','9600','19200','38400','57600','115200']
def describe(r):
 if r is None:return 'pending'
 if r<=6:return 'slot%d'%r
 if r<=10:return 'failure%d'%r
 if r==0x1ff:return 'connect-keep'
 return 'connect-'+RATES[r-0x100] if r-0x100<len(RATES) else hex(r)
STD=[b'CONNECT',b'CONNECT 1200',b'CONNECT 2400',b'CONNECT 4800',b'CONNECT 9600',b'CONNECT 19200',b'CONNECT 38400',b'NO CARRIER',b'BUSY',b'VOICE',b'NO DIALTONE']
CR=[b'CONNECT\r']+STD[1:]
ODD=[b'\r\nCONNECT\r\n',b'',b'CONNECT 2400/ARQ',b'',b'',b'',b'',b'NO CARRIER',b'BUSY',b'',b'ERROR']
CASES=[
 ('A1 suffix, plain slot',STD,b'ATDT5551212\r\r\nCONNECT 14400/ARQ/V42BIS\r\n','connect-keep'),
 ('A2 carrier rate, CR slot',CR,b'\r\nCONNECT 14400\r\n','connect-keep'),
 ('A3 2400 not preempted',STD,b'\r\nCONNECT 2400\r\n','slot2'),
 ('A3 2400 CR slot',CR,b'\r\nCONNECT 2400\r\n','slot2'),
 ('A4 14400 plain slot',STD,b'\r\nCONNECT 14400\r\n','connect-keep'),
 ('A5 W2 sequence',STD,b'\r\nCARRIER 14400\r\n\r\nPROTOCOL: LAP-M\r\n\r\nCOMPRESSION: V.42BIS\r\n\r\nCONNECT 38400\r\n','slot6'),
 ('38400 suffix',STD,b'\r\nCONNECT 38400/ARQ\r\n','slot6'),
 ('57600 DTE rate',STD,b'\r\nCONNECT 57600\r\n','connect-57600'),
 ('115200 suffix',STD,b'\r\nCONNECT 115200/V42BIS\r\n','connect-115200'),
 ('bare CONNECT',STD,b'\r\nCONNECT\r\n','slot0'),
 ('bare CONNECT, CR slot',CR,b'\r\nCONNECT\r\n','slot0'),
 ('trailing spaces',STD,b'\r\nCONNECT 9600  \r\n','slot4'),
 ('slot with suffix text wins',ODD,b'\r\nCONNECT 2400/ARQ\r\n','slot2'),
 ('framed slot0',ODD,b'\r\nCONNECT\r\n','slot0'),
 ('rate parsed without slot',ODD,b'\r\nCONNECT 9600\r\n','connect-9600'),
 ('A6 NO CARRIER immediate',STD,b'\r\nNO CARRIER','failure7'),
 ('A6 BUSY immediate',STD,b'\r\nBUSY','failure8'),
 ('lowercase is not CONNECT',STD,b'\r\nconnect 2400\r\n',None),
 ('CONNECTED is not a rate',STD,b'\r\nCONNECTED\r\n',None),
 ('unknown rate keeps DTE',STD,b'\r\nCONNECT 31200/REL\r\n','connect-keep'),
 ('informational only',STD,b'\r\nCARRIER 14400\r\nPROTOCOL: LAP-M\r\n',None),
 ('line overflow ignored',STD,b'\r\n'+b'X'*60+b'CONNECT 2400\r\n',None),
 ('overflow then real line',STD,b'\r\n'+b'X'*60+b'\r\nCONNECT 2400\r\n','slot2'),
 ('LF-only framing',STD,b'\nCONNECT 4800\n','slot3'),
 ('numeric ATV0 unsupported',STD,b'\r\n10\r',None),
]
def main():
 image,syms=build();p=Policy(image,syms);results=[]
 for name,slots,text,want in CASES:
  got=describe(p.attempt(slots,text));want=want or 'pending'
  results.append({'case':name,'expected':want,'actual':got,'passed':got==want})
  print(('PASS ' if got==want else 'FAIL ')+name+': '+got+('' if got==want else ' (expected '+want+')'))
 ok=all(r['passed'] for r in results)
 print(json.dumps({'passed':ok,'cases':len(results),'image_bytes':len(image)}))
 sys.exit(0 if ok else 1)
if __name__=='__main__':main()
