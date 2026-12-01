#!/usr/bin/env python3
"""Actual DOS automatic dial/control against a synthetic serial modem peer."""
import hashlib,json,os,socket,subprocess,threading,time
from pathlib import Path
from modem_fixtures import fixture
from test_terminal import SAMPLER
from directory_test_support import accounting_check
ROOT=Path(__file__).resolve().parents[1];BINARY=ROOT/'build/terminal/TERMINAL.EXE'
def run(name,mode,keys,*,directory=None,prm=None,prm_expected=None,arguments=None,com=1,profile=6,target=b'CaseTest:23',expected=0,directory_entry=1,directory_expected=None,accounting_delta=None,recovery_conflict=False,files=None,banner=None,working_drive="c",environment=None,observer=None,online_updates=(),online_triggers=(),cpu='386',irq=None,timeout=20,emulated_modem=False,dial_action=None,online_actions=(),auxiliary=(),flow_updates=(),flow_inflight=b'',keyboard_program='ADDKEY',observer_high=False,connect_result=b'CONNECT\r\n'):
 assert keyboard_program in ('ADDKEY','Z:\\BIN\\ADDKEY.COM')
 assert cpu in ('8086','286','386','486')
 assert irq is None or irq in (3,4,5,7)
 assert working_drive in ("c","d")
 assert not flow_inflight or flow_updates
 assert all(isinstance(data,bytes) and delay>=0 for delay,data in flow_updates)
 assert all(a[0]<=b[0] for a,b in zip(flow_updates,flow_updates[1:]))
 assert observer is None or (observer.isalnum() and observer.isupper() and len(observer)<=8 and observer+'.COM' in (files or {}))
 for helper in auxiliary:assert helper.isalnum() and helper.isupper() and len(helper)<=8 and helper+'.COM' in (files or {})
 auxiliary_start='\n'.join('D:\\'+helper+' T' for helper in auxiliary)
 auxiliary_stop='\n'.join('D:\\'+helper for helper in reversed(auxiliary))
 observer_start=('D:\\'+observer+' T') if observer else ''
 if observer and observer_high:observer_start='LH '+observer_start
 observer_stop=('D:\\'+observer) if observer else ''
 out=ROOT/'build/connection-dos'/name;out.mkdir(parents=True,exist_ok=True)
 for p in ('PASS.TXT','FAIL.TXT','BEFORE.BIN','AFTER.BIN','SCREEN.BIN'):(out/p).unlink(missing_ok=True)
 # These are owned synthetic fixture directories, never a user's directory.
 for p in ('PCPSTG.$$$','PCPBAK.$$$'):(out/p).unlink(missing_ok=True)
 if recovery_conflict:(out/'PCPBAK.$$$').write_bytes(b'SYNTHETIC RECOVERY CONFLICT')
 payload=prm if prm is not None else fixture(timeout=2 if mode=='silence' else 5)
 (out/'TEST.PRM').write_bytes(payload)
 if directory is not None:(out/'TEST.DIR').write_bytes(directory)
 for filename,data in (files or {}).items():
  relative=Path(filename)
  assert relative.parts and not relative.is_absolute() and '..' not in relative.parts and '\\' not in filename and filename not in ('TEST.DIR','TEST.PRM')
  target_file=out/relative;target_file.parent.mkdir(parents=True,exist_ok=True);target_file.write_bytes(data)
 environment_lines=['set PCPLUS=']
 for variable,value in (environment or {}).items():
  assert variable and all(c in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_' for c in variable)
  assert not any(c in value for c in '\r\n\0%<>|&')
  environment_lines.append('set '+variable+'='+value)
 environment_commands='\n'.join(environment_lines)
 sampler=SAMPLER;base=(0x3f8,0x2f8,0x3e8,0x2e8)[com-1]
 for offset in (0,1,3,4):sampler=sampler.replace(hex(0x3f8+offset),hex(base+offset))
 (out/'sampler.asm').write_text(sampler)
 subprocess.run(['nasm','-f','bin',str(out/'sampler.asm'),'-o',str(out/'SNAP.COM')],check=True)
 server=socket.socket();server.bind(('127.0.0.1',0));server.listen(1);server.settimeout(5)
 if emulated_modem:
  server.settimeout(timeout)
  assert directory is not None and directory_expected is None
  target=('127.0.0.1:'+str(server.getsockname()[1])).encode()
  staged=bytearray(directory);at=250+(directory_entry-1)*114+25
  assert len(target)<=20;staged[at:at+21]=target.ljust(21,b'\0');directory=bytes(staged)
  (out/'TEST.DIR').write_bytes(directory)

 wire=bytearray();commands=[];errors=[];stop=threading.Event();checks={};attempts=0;triggered=0;trigger_chunks_expected=0;trigger_chunks_sent=0;actions_run=0
 flow_events=[];flow_sends=[];flow_payload=bytearray();flow_index=0;inflight_sent=False
 def peer():
  nonlocal attempts,triggered,trigger_chunks_expected,trigger_chunks_sent,actions_run,flow_index,inflight_sent
  try:
   conn,_=server.accept()
   with conn:
    conn.settimeout(.05);line=bytearray();online=False;probe=bytearray();next_probe=0;online_at=0;update_at=0;scheduled=[];flow_paused=False;inflight_at=0
    if emulated_modem:
     checks['emulated_modem_connected_to_selected_endpoint']=True;online=True;online_at=time.monotonic()
     conn.sendall(banner if banner is not None else b'\x1b[2J\x1b[HFIRST BYTE SAFE\x1b[6n\x1b[0c')
    while not stop.is_set():
     if online and flow_updates:
      now=time.monotonic()
      if inflight_at and not inflight_sent and now>=inflight_at:
       conn.sendall(flow_inflight);inflight_sent=True;flow_payload.extend(flow_inflight)
       flow_sends.append(dict(kind='bounded-inflight',at=now-online_at,count=len(flow_inflight),paused=flow_paused))
      if not flow_paused and (not flow_inflight or inflight_sent) and flow_index<len(flow_updates) and now-online_at>=flow_updates[flow_index][0]:
       data=flow_updates[flow_index][1];conn.sendall(data);flow_index+=1;flow_payload.extend(data)
       flow_sends.append(dict(kind='scheduled',at=now-online_at,count=len(data),paused=flow_paused))
     while scheduled and time.monotonic()>=scheduled[0][0]:
      _,chunk=scheduled.pop(0);conn.sendall(chunk);trigger_chunks_sent+=1
     if online and online_at and update_at<len(online_updates) and time.monotonic()-online_at>=online_updates[update_at][0]:
      conn.sendall(online_updates[update_at][1]);update_at+=1
     if mode=='direct' and not online and time.monotonic()>=next_probe:
      conn.sendall(b'\x1b[5n');next_probe=time.monotonic()+.25
     try:block=conn.recv(4096)
     except socket.timeout:continue
     if not block:
      if emulated_modem:checks['emulated_modem_disconnected_peer']=True
      break
     wire.extend(block)
     if mode=='direct' and not online:
      probe.extend(block)
      if b'\x1b[0n' in probe:
       checks['actual_direct_ready']=True;online=True
       conn.sendall(banner if banner is not None else b'\x1b[2J\x1b[HFIRST BYTE SAFE\x1b[6n\x1b[0c')
      continue
     for byte in block:
      if online:
       if flow_updates and byte in (0x11,0x13):
        flow_paused=byte==0x13
        flow_events.append(dict(byte=byte,at=time.monotonic()-online_at))
        if flow_paused and flow_inflight and not inflight_at:inflight_at=time.monotonic()+.1
       line.append(byte)
       if actions_run<len(online_actions) and line.endswith(online_actions[actions_run][0]):
        online_actions[actions_run][1](out);actions_run+=1
       if triggered<len(online_triggers) and line.endswith(online_triggers[triggered][0]):
        response=online_triggers[triggered][1];triggered+=1
        if isinstance(response,bytes):conn.sendall(response)
        else:
         # Ordered relative delays make a split parser fixture independent of
         # startup/menu timing. These are synthetic peer chunks, never replies
         # supplied on behalf of the DOS terminal.
         previous=-1;started=time.monotonic()
         for delay,chunk in response:
          assert isinstance(chunk,bytes)and 0<=delay and delay>=previous
          previous=delay;scheduled.append((started+delay,chunk));trigger_chunks_expected+=1
         scheduled.sort(key=lambda item:item[0])
       if line.endswith(b'+++~'):raise AssertionError('Pause marker reached physical wire')
       if line.endswith(b'+++ATH\r'):
        checks['configured_hangup_reached_wire']=True;conn.sendall(b'\r\nOK\r\n');line.clear();online=False
       continue
      if byte==27:line.clear();checks['configured_abort_reached_wire']=True;continue
      if byte!=13:line.append(byte);continue
      command=bytes(line);line.clear()
      if not command:continue
      commands.append(command.decode('ascii','replace'))
      if command==b'ATZ':conn.sendall(b'\r\nOK\r\n')
      elif command==b'ATD'+target:
       attempts+=1
       if attempts==1 and dial_action is not None:
        dial_action(out);checks['dial_action_called']=True
       if mode=='silence':continue
       if mode=='busy' or (mode=='redial' and attempts==1):conn.sendall(b'\r\nBUSY\r\n');continue
       online=True;online_at=time.monotonic()
       # Same TCP write as CONNECT: prove main retains bytes after a match
       # while the sender finishes its final inter-character delay.
       conn.sendall(connect_result+(banner if banner is not None else b'\x1b[2J\x1b[HFIRST BYTE SAFE\x1b[6n\x1b[0c'))
      else:checks['unexpected_modem_command']=True
  except (OSError,AssertionError) as error:errors.append(str(error))
 thread=threading.Thread(target=peer,daemon=True);thread.start()
 serial='\n'.join(f'serial{i}='+ (f'nullmodem server:127.0.0.1 port:{server.getsockname()[1]} transparent:1 rxdelay:200 txdelay:1' if i==com else 'disabled') for i in range(1,5))
 if emulated_modem:serial='\n'.join(f'serial{i}='+('modem listenport:0' if i==com else 'disabled') for i in range(1,5))
 arguments=arguments or '@D:\\TEST.PRM /D:CaseTest:23'
 branch=(f'if errorlevel {expected+1} goto failed\nif errorlevel {expected} goto expected\ngoto failed' if expected else 'if errorlevel 1 goto failed\ngoto expected')
 cfg=f'''[sdl]
output=surface
[cpu]
core=normal
cputype=386
cycles=fixed 6000
[mixer]
nosound=true
[serial]
{serial}
[autoexec]
@echo off
mount c "{BINARY.parent}"
mount d "{out}"
{working_drive}:
{environment_commands}
D:\\SNAP B
{auxiliary_start}
{observer_start}
{keyboard_program} {keys}
C:\\TERMINAL {arguments}
{branch}
:expected
echo PASS>D:\\PASS.TXT
goto capture
:failed
echo FAIL>D:\\FAIL.TXT
:capture
D:\\SNAP S
{observer_stop}
{auxiliary_stop}
D:\\SNAP A
exit
'''
 if irq is not None:
  cfg=cfg.replace('transparent:1 rxdelay:200 txdelay:1','transparent:1 irq:'+str(irq)+' rxdelay:200 txdelay:1')
  if emulated_modem:cfg=cfg.replace('modem listenport:0','modem listenport:0 irq:'+str(irq))
  assert cfg.count('irq:')==1
 # Retain the literal default for the existing source-inspecting adapters.
 if observer_high:cfg=cfg.replace('[autoexec]','[dos]\nxms=true\nems=false\numb=true\n[autoexec]')
 if cpu!='386':cfg=cfg.replace('cputype=386','cputype='+cpu)
 configured_cpu=next(line.split('=',1)[1] for line in cfg.splitlines() if line.startswith('cputype='))
 (out/'dosbox.conf').write_text(cfg)
 digest=hashlib.sha256(BINARY.read_bytes()).hexdigest();started=time.monotonic()
 try:
  with (out/'dosbox.log').open('w') as log:
   result=subprocess.run(['dosbox-x','-fastlaunch','-nogui','-conf',str(out/'dosbox.conf')],cwd=out,env=dict(os.environ,SDL_VIDEODRIVER='dummy',SDL_AUDIODRIVER='dummy'),stdout=log,stderr=log,timeout=timeout)
 finally:
  stop.set();server.close();thread.join(1)
  (out/'serial.bin').write_bytes(wire)
  (out/'peer-state.json').write_text(json.dumps(dict(commands=commands,checks=checks,errors=errors,emulated_modem=emulated_modem),indent=2)+'\n')
 before=(out/'BEFORE.BIN').read_bytes() if (out/'BEFORE.BIN').exists() else b''
 after=(out/'AFTER.BIN').read_bytes() if (out/'AFTER.BIN').exists() else b''
 screen=(out/'SCREEN.BIN').read_bytes() if (out/'SCREEN.BIN').exists() else b''
 checks.update({'DOS_expected_exit':result.returncode==0 and (out/'PASS.TXT').exists() and not (out/'FAIL.TXT').exists(),'hardware_restored':len(before)==42 and before==after,('PRM_expected_bytes' if prm_expected is not None else 'PRM_unchanged'):(out/'TEST.PRM').read_bytes()==(payload if prm_expected is None else prm_expected),'binary_unchanged':digest==hashlib.sha256(BINARY.read_bytes()).hexdigest(),'no_peer_errors':not errors,'no_unexpected_commands':not checks.pop('unexpected_modem_command',False)})
 if directory is not None:
  delta=int(mode in ('success','hangup','redial','direct')) if accounting_delta is None else accounting_delta
  checks['directory_expected_updates_only']=accounting_check(directory if directory_expected is None else directory_expected,(out/'TEST.DIR').read_bytes(),directory_entry,delta)
 if recovery_conflict:checks['recovery_file_preserved']=(out/'PCPBAK.$$$').read_bytes()==b'SYNTHETIC RECOVERY CONFLICT'
 for filename,data in (files or {}).items():checks['fixture_unchanged_'+filename]=(out/filename).read_bytes()==data
 if mode in ('direct','reject','cancel'):checks['no_modem_commands']=not commands and (not wire if mode!='direct' else b'ATD' not in wire and b'ATZ' not in wire)
 else:checks['actual_init_and_dial']=bool(checks.get('emulated_modem_connected_to_selected_endpoint')) if emulated_modem else commands[:2]==['ATZ',('ATD'+target.decode('ascii'))]
 if mode in ('success','hangup','redial','direct'):
  checks['actual_DOS_CPR']=b'\x1b[1;16R' in wire
  # Primary DA per id from the recovered table (src/reports/data.asm).
  checks['actual_DOS_DA']=b'\x1b[?'+{2:b'1;2',3:b'6',4:b'62;2',5:b'63;2',6:b'1;2',7:b'1;2',8:b'1;0',9:b'7;5;1',10:b'1;2',11:b'62;2'}[profile]+b'c' in wire
  checks['immediate_banner_not_dropped']=len(screen)==4000 and screen[:30:2]==b'FIRST BYTE SAFE'
 if mode=='redial':checks['second_configured_attempt']=commands==['ATZ','ATDCaseTest:23','ATZ','ATDCaseTest:23']
 if mode=='hangup':checks['configured_hangup_reached_wire']=bool(checks.get('emulated_modem_disconnected_peer' if emulated_modem else 'configured_hangup_reached_wire'))
 if mode in ('busy','silence'):checks['configured_abort_reached_wire']=bool(checks.get('configured_abort_reached_wire'))
 (out/'serial.bin').write_bytes(wire)
 (out/'screen.txt').write_text('\n'.join(screen[i*160:i*160+160:2].decode('cp437') for i in range(25))+'\n')
 if online_actions:checks['owned_online_actions_run']=actions_run==len(online_actions)
 if online_triggers:checks['online_triggers_sent']=triggered==len(online_triggers)
 if trigger_chunks_expected:checks['online_trigger_chunks_sent']=trigger_chunks_sent==trigger_chunks_expected
 if flow_updates:
  checks.update(flow_updates_complete=flow_index==len(flow_updates),bounded_inflight_complete=inflight_sent==bool(flow_inflight),
   scheduled_data_respected_XOFF=all(not item['paused'] for item in flow_sends if item['kind']=='scheduled'))
  (out/'flow-state.json').write_text(json.dumps(dict(events=flow_events,sends=flow_sends),indent=2)+'\n')
  (out/'flow-payload.bin').write_bytes(flow_payload)
 proof={'case':name,'passed':all(checks.values()),'checks':checks,'commands':commands,'errors':errors,'seconds':round(time.monotonic()-started,3),'binary_sha256':digest,'command':arguments,'expected_exit':expected,'working_drive':working_drive,'environment':environment or {},'cpu':configured_cpu,'emulated_modem':emulated_modem,'target':target.decode(),'scope':'Actual DOS main/controller/sender/UART/keyboard/ANSI replies and video, synthetic serial modem. Same-write CONNECT+banner, no injected terminal replies. Physical DCD/CTS not represented.'}
 if irq is not None:proof['serial_irq']=irq
 (out/'result.json').write_text(json.dumps(proof,indent=2)+'\n');print(name,'PASS' if proof['passed'] else json.dumps(proof),flush=True);return proof
def main():
 cases=[('fast-connect-banner','success','p4000 a-x'),('busy-abort','busy','p4000 a-x'),('timeout-abort','silence','p4000 a-x'),('configured-hangup','hangup','p3000 a-h p2200 a-x'),('explicit-redial','redial','p3500 a-d p3500 a-x')]
 results=[run(*case) for case in cases]
 summary={'passed':all(r['passed'] for r in results),'cases':results,'binary_sha256':hashlib.sha256(BINARY.read_bytes()).hexdigest()}
 (ROOT/'build/connection-dos/result.json').write_text(json.dumps(summary,indent=2)+'\n')
 return 0 if summary['passed'] else 1
if __name__=='__main__':raise SystemExit(main())
