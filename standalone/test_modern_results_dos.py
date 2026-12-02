#!/usr/bin/env python3
"""Actual DOS dial checks of the --modern-results CONNECT policy (docs/CONNECT_RESULTS.md).

Each case dials the synthetic serial modem in test_connection_dos.py, which
answers with a 14.4-style result string followed by the usual banner in the
same write. Slots use the standard Hayes labels. Pass --binary for the parent.
"""
import argparse,json,struct,subprocess,tempfile
from pathlib import Path
import test_connection_dos as dos
from modem_fixtures import fixture
SLOTS=[b'CONNECT',b'CONNECT 1200',b'CONNECT 2400',b'CONNECT 4800',b'CONNECT 9600',b'CONNECT 19200',b'CONNECT 38400',b'NO CARRIER',b'BUSY',b'VOICE',b'NO DIALTONE']
FULL_PARENT=False
def prm(slot0=b'CONNECT',autobaud=0):
 data=bytearray(fixture(autobaud=autobaud))
 if FULL_PARENT:
  # Display, mouse and sound words a full packaged parent imports; the fixture's
  # A5A5 filler otherwise stops it at startup (lab/bbs/test_dos.py).
  for at,value in [(0x4e4,8),(0x4e6,4),(0x1c2,0),(0x1c8,2),(0x1ca,25),(0x4ec,0),(0x1bc,0),(0x1be,0),(0x1e6,0)]:struct.pack_into('<H',data,at,value)
 for i,text in enumerate([slot0]+SLOTS[1:]):data[0xc4+i*16:0xc4+(i+1)*16]=text.ljust(16,b'\0')
 return bytes(data)
# (name, PRM, modem result, expected DTE rates seen while the port is active)
# The fixture's configured rate is 38400.
def cases():
 return [
 ('mr-a1-suffix',prm(),b'\r\nCONNECT 14400/ARQ/V42BIS\r\n',[38400]),
 ('mr-a2-cr-slot',prm(b'CONNECT\r'),b'\r\nCONNECT 14400\r\n',[38400]),
 ('mr-a3-autobaud-2400',prm(autobaud=1),b'\r\nCONNECT 2400\r\n',[2400,38400]),
 ('mr-a4-autobaud-14400',prm(autobaud=1),b'\r\nCONNECT 14400\r\n',[38400]),
 ('mr-a5-w2',prm(autobaud=1),b'\r\nCARRIER 14400\r\n\r\nPROTOCOL: LAP-M\r\n\r\nCONNECT 38400\r\n',[38400]),
 ('mr-autobaud-57600',prm(autobaud=1),b'\r\nCONNECT 57600/V42BIS\r\n',[38400,57600]),
]
ROOT=Path(__file__).resolve().parents[1]
DIVISORS=[384,96,48,24,12,6,3,2,1] # 300..115200, connection_rates order
def baud_watch():
 """port_watch.asm with its three-rate divisor bitmap widened to all nine DTE rates."""
 text=(ROOT/'standalone/port_watch.asm').read_text()
 start=text.index(' cmp ax,96\n');end=text.index('.next:\n')
 table=""" push si
 xor si,si
.rate:
 cmp ax,[cs:rate_divisors+si]
 je .hit
 add si,2
 cmp si,18
 jb .rate
 pop si
 jmp .next
.hit:
 mov ax,1
 push cx
 mov cx,si
 shr cx,1
 shl ax,cl
 pop cx
 or [di+2],ax
 pop si
"""
 text=text[:start]+table+text[end:]
 assert text.count(' loop .port\n')==1
 text=text.replace(' loop .port\n',' dec cx\n jz .ports_done\n jmp .port\n.ports_done:\n')
 text=text.replace('resident_end:','rate_divisors: dw '+','.join(map(str,DIVISORS))+'\nresident_end:',1)
 work=Path(tempfile.mkdtemp(prefix='baud-watch-'));(work/'w.asm').write_text(text)
 subprocess.run(['nasm','-fbin',str(work/'w.asm'),'-o',str(work/'W.COM')],check=True)
 return (work/'W.COM').read_bytes()
def rates_seen(out):
 raw=(out/'WATCH.BIN').read_bytes();bitmap=int.from_bytes(raw[6:8],'little')
 return [r for i,r in enumerate([300,1200,2400,4800,9600,19200,38400,57600,115200]) if bitmap>>i&1]
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--binary',type=Path,required=True);p.add_argument('--only');p.add_argument('--full-parent',action='store_true',help='Add the PRM words a full packaged parent imports');a=p.parse_args()
 global FULL_PARENT;FULL_PARENT=a.full_parent
 dos.BINARY=a.binary.resolve();results=[]
 watch=baud_watch()
 for name,payload,result,rates in cases():
  if a.only and a.only!=name:continue
  r=dos.run(name,'success','p1000 enter p7000 a-x' if FULL_PARENT else 'p4000 a-x',prm=payload,connect_result=result,timeout=90,observer='WATCH',files={'WATCH.COM':watch})
  seen=rates_seen(dos.ROOT/'build/connection-dos'/name);r['dte_rates_seen']=seen;r['checks']['expected_DTE_rates']=seen==rates
  r['passed']=all(r['checks'].values())
  results.append(r);print(name,'PASS' if r['passed'] else 'FAIL','rates',seen,{k:v for k,v in r['checks'].items() if not v})
 print(json.dumps({'passed':all(r['passed'] for r in results),'binary':str(a.binary),'cases':len(results)}))
if __name__=='__main__':main()
