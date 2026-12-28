#!/usr/bin/env python3
"""Prospective eZ80 tests. MSX-DOS, MBASE=0, MADL=0, IM1 at entry.
Do not run on unsupported versions. IRQ tests use private RAM banks 1..4.
Byte source (ASM) is canonical and needs no assembler to regenerate."""
from pathlib import Path
from generate_n10 import Test
from generate_n11a import abs_label, short_load

HERE=Path(__file__).resolve().parent
def finish(p, variables):
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' START');p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in variables:
        p.lab(label);p.db(*([0]*n))
    p.write()
    (HERE.parent/(p.name+'.COM')).write_bytes((HERE/(p.name+'.COM')).read_bytes())
    (HERE/(p.name+'.COM')).unlink()
def check_bytes(p,label,values,tag):
    for i,v in enumerate(values):
        short_load(p,label,i);p.check(v,tag+str(i))
def preflight(p,banks):
    # Verify every private RAM bank via an in-image byte before touching
    # fixed addresses or transferring control. No external slot writes.
    for bank in banks:
        p.begin('PREFLIGHT_BANK'+str(bank))
        p.imm(0x37);abs_label(p,0x32,'probe')
        p.imm(0x80+bank);abs_label(p,0x32,'probe',bank)
        abs_label(p,0x3a,'probe',bank);p.done_adl()
        p.check(0x80+bank,'BANK'+str(bank))
        short_load(p,'probe');p.check(0x37,'ALIAS'+str(bank))
def save_spl(p):
    p.db(0xed);abs_label(p,0x73,'saved_spl')
def restore_spl(p):
    p.db(0xed);abs_label(p,0x7b,'saved_spl')
def save_i(p):
    p.db(0xed,0xd7);abs_label(p,0x22,'saved_i')
def restore_i(p):
    abs_label(p,0x2a,'saved_i');p.db(0xed,0xc7)
def copy(p,label,end,dest):
    abs_label(p,0x21,label)
    p.pair(0x11,dest)
    p.pair(0x01,p.labels[end]-p.labels[label])
    p.db(0xed,0xb0)
def jump(p,label,bank=0):
    abs_label(p,0xc3,label,bank)
def short_jump(p,label):
    p.db(0xc3);p.addr(label)
def i16():
    p=Test('ADL27I')
    p.begin('SAVE_I');save_i(p)
    for i,v in enumerate((0xa712,0x0000,0xffff,0x5a39)):
        p.pair(0x21,0x330000|v);p.db(0xed,0xc7)
        p.pair(0x21,0x880000);p.db(0xed,0xd7)
        abs_label(p,0x22,'snap',0,i*3)
    p.imm(0xc5);p.db(0xed,0x47,0xed,0x57)
    abs_label(p,0x32,'low')
    p.db(0xed,0xd7);abs_label(p,0x22,'after_low')
    p.done_adl()
    p.db(0x21,0x6b,0x29,0xed,0xc7,0x21,0,0,0xed,0xd7,0x22);p.addr('short_i')
    p.begin('RESTORE_I');restore_i(p);p.done_adl()
    for i,v in enumerate((0xa712,0x0000,0xffff,0x5a39)):
        for j,b in enumerate((v&255,v>>8)):
            short_load(p,'snap',i*3+j);p.check(b,'I'+str(i)+'_'+str(j))
    check_bytes(p,'low',[0xc5],'LD_A_I')
    # Do not assert HLU or upper-byte semantics of legacy LD I,A here.
    check_bytes(p,'after_low',[0xc5],'LD_I_A')
    check_bytes(p,'short_i',[0x6b,0x29],'SHORT_I')
    finish(p,[('saved_i',3),('snap',12),('low',1),('after_low',3),('short_i',2)])
def irq(name, mixed=False, short_origin=False, repeat=False):
    p=Test(name)
    # Templates skipped at entry. Native IRQ vector uses fixed private
    # 02:0202; table 01:8000..8101 all 02, so every vector byte is supported.
    short_jump(p,'setup')
    p.lab('isr')
    p.db(0xf3,0xf5,0xdb,0x99) # DI; PUSH AF; VDP status read (ack)
    p.imm(0xa5);abs_label(p,0x32,'marker')
    p.db(0xf1)
    if mixed:p.db(0x5b)
    p.db(0xed,0x4d)
    p.lab('isr_end')
    # Worker copied to bank 03 at same address for native origins; short
    # origin executes in bank 0. IRQ is enabled for a bounded polling loop.
    p.lab('worker')
    p.db(0xfb,0x00)
    p.lab('poll')
    if repeat:
        # Repeat instructions under IRQ: BC=010000h, private 02->04.
        # ISR does not modify BC/DE/HL. A separate frame-PC check below.
        p.db(0xed,0xb0)
    if short_origin:
        p.db(0x3a);p.addr('marker')
        p.db(0xb7,0xc2);p.addr('worker_done')
        p.db(0x0b,0x78,0xb1,0xc2);p.addr('poll')
        p.lab('worker_done');p.db(0xf3,0x5b,0xc3);p.addr('cleanup');p.db(0)
    else:
        abs_label(p,0x3a,'marker');p.db(0xb7)
        abs_label(p,0xc2,'worker_done',3)
        if not repeat:
            p.db(0x0b,0x78,0xb1);abs_label(p,0xc2,'poll',3)
        p.lab('worker_done');p.db(0xf3);jump(p,'cleanup')
    p.lab('worker_end')
    p.lab('setup')
    preflight(p,[1,2,3,4] if repeat else [1,2,3])
    p.begin('SAVE');p.db(0xed,0x7e);save_spl(p);save_i(p)
    p.imm(0);abs_label(p,0x32,'marker')
    # Copy ISR and worker without modifying MSX vectors / DOS.
    copy(p,'isr','isr_end',0x020202)
    if not short_origin:copy(p,'worker','worker_end',0x030000+p.labels['worker'])
    # Fill table via propagation using tested LDIR; 258 bytes total.
    p.store(0x018000,2);p.pair(0x21,0x018000);p.pair(0x11,0x018001);p.pair(0x01,257);p.db(0xed,0xb0)
    p.pair(0x21,0x0180);p.db(0xed,0xc7)
    # Use a private stack; native frame (3 bytes), mixed frame (3/4).
    # Frame remains inspectable after RETI. Stack not in repeat source.
    sp=0x038000
    p.pair(0x31,sp);p.db(0xed,0x5e)
    if mixed:p.db(0xed,0x7d)
    # Clear a pending VDP IRQ before EI; next vblank should request one.
    p.db(0xdb,0x99)
    if repeat:
        p.store(0x020000,0x5c);p.store(0x02ffff,0x96)
        p.store(0x040000,0);p.store(0x04ffff,0)
        p.pair(0x21,0x020000);p.pair(0x11,0x040000);p.pair(0x01,0x010000)
    elif short_origin:
        p.pair(0x01,0x00ffff)
    else:p.pair(0x01,0x00ffff)
    if short_origin:
        p.db(0x40,0xc3);p.addr('worker')
    else:jump(p,'worker',3)
    p.lab('cleanup');p.db(0xf3)
    p.db(0xed);abs_label(p,0x73,'snap_spl')
    frame_len=(3 if short_origin else 4) if mixed else 3
    for i in range(frame_len):
        p.absolute(0x3a,sp-frame_len+i);abs_label(p,0x32,'frame',0,i)
    if repeat:
        p.absolute(0x3a,0x040000);abs_label(p,0x32,'copied',0,0)
        p.absolute(0x3a,0x04ffff);abs_label(p,0x32,'copied',0,1)
    p.db(0xed,0x7e,0xed,0x56);restore_i(p);restore_spl(p)
    p.leave('checks')
    short_load(p,'marker');p.check(0xa5,'NO_IRQ')
    check_bytes(p,'snap_spl',[0,0x80,3],'SPL')
    if mixed:check_bytes(p,'frame',[0 if short_origin else 1],'MODE')
    if not short_origin:
        short_load(p,'frame',frame_len-1);p.check(3,'RETURN_BANK')
    if repeat:
        check_bytes(p,'copied',[0x5c,0x96],'LDIR_DATA')
        # IRQ must have occurred while repeat was in progress. A frame
        # outside LDIR is a coverage miss, not necessarily a CPU defect.
        for i in range(2):
            short_load(p,'frame',i);p.check((p.labels['poll']>>(8*i))&255,'NO_MID_IRQ'+str(i))
    finish(p,[('marker',1),('saved_spl',3),('saved_i',3),('snap_spl',3),('frame',4),('copied',2),('probe',1)])
def mixed_calls():
    p=Test('ADL28C')
    # Template callee bodies differ by current mode. They return via
    # RET.LIS or RET.LIL respectively. All destinations in COM bank 0.
    short_jump(p,'setup')
    p.lab('short_callee')
    p.db(0x3e,0x51,0x49,0xc9)
    p.lab('long_callee')
    p.db(0x3e,0xa2,0x5b,0xc9)
    p.lab('setup')
    preflight(p,[3])
    p.db(0x21,0,0,0x39,0x22);p.addr('saved_sps')
    p.begin('SAVE_SPL');save_spl(p);p.pair(0x31,0x038000);p.done_adl()
    # SIS, SIL from Z80; LIS, LIL from native ADL.
    for tag,prefix,origin_long,dest_long in [('SIS',0x40,False,False),('SIL',0x52,False,True),('LIS',0x49,True,False),('LIL',0x5b,True,True)]:
        if origin_long:p.begin(tag)
        p.db(prefix,0xcd);p.addr('long_callee' if dest_long else 'short_callee')
        if dest_long:p.db(0)
        p.lab('return_'+tag)
        if origin_long:
            abs_label(p,0x32,'result')
            p.done_adl()
        else:
            p.db(0x32);p.addr('result')
        # Save SPL, restore safe stack pointer before any fail can return.
        p.begin(tag+'_SP');p.db(0xed);abs_label(p,0x73,'snap_spl')
        n=4 if tag=='LIL' else 3 if tag=='SIL' else 2 if tag=='LIS' else 1
        for i in range(n):
            p.absolute(0x3a,0x038000-n+i);abs_label(p,0x32,'frame',0,i)
        restore_spl(p);p.done_adl()
        # Restore SPS even if the tested instruction left it unbalanced.
        p.db(0x21,0,0,0x39,0x22);p.addr('snap_sps')
        p.db(0xed,0x7b);p.addr('saved_sps')
        short_load(p,'result');p.check(0xa2 if dest_long else 0x51,tag+'_RETURN')
        ret=p.labels['return_'+tag]
        expected=[2] if tag=='SIS' else [3,0] if tag=='LIS' else [2,ret&255,ret>>8] if tag=='SIL' else [3,ret&255,ret>>8,0]
        check_bytes(p,'frame',expected,tag+'_FRAME')
        check_bytes(p,'snap_spl',[0,0x80,3],tag+'_SPL')
        # Compare SPS exactly against the initial DOS stack snapshot.
        p.db(0x2a);p.addr('snap_sps');p.db(0xed,0x5b);p.addr('saved_sps')
        p.db(0xb7,0xed,0x52);p.fail_if(0xc2,tag+'_SPS')
        p.begin(tag+'_RESET_SPL');p.pair(0x31,0x038000);p.done_adl()
    p.begin('RESTORE_SPL');restore_spl(p);p.done_adl()
    finish(p,[('saved_sps',2),('saved_spl',3),('snap_spl',3),('result',1),('probe',1),('frame',4),('snap_sps',2)])
def mixed_returns():
    p=Test('ADL28R')
    preflight(p,[3])
    p.begin('SAVE');save_spl(p);p.done_adl()
    # Artificial mixed IRQ-return frames, DI throughout. Verify both
    # mode markers 02/03 for RETI/RETN. Actual MADL IM2 uses 00/01.
    for tag,op,marker in [('RETI_S',0x4d,2),('RETI_L',0x4d,3),('RETN_S',0x45,2),('RETN_L',0x45,3)]:
        p.begin(tag);frame=0x038100
        p.store(frame,marker)
        abs_label(p,0x21,'target_'+tag)
        p.absolute(0x22,frame+1)
        p.pair(0x31,frame);p.db(0x5b,0xed,op)
        p.lab('target_'+tag)
        # 3-byte target enters long mode, 2-byte target short mode.
        if marker&1:
            p.imm(0xa5);abs_label(p,0x32,'result')
            p.leave('arrive_'+tag)
        else:
            p.imm(0x5a);p.db(0x32);p.addr('result')
        p.begin(tag+'_SP');p.db(0xed);abs_label(p,0x73,'snap_spl');restore_spl(p);p.done_adl()
        short_load(p,'result');p.check(0xa5 if marker&1 else 0x5a,tag+'_PC')
        check_bytes(p,'snap_spl',[4 if marker&1 else 3,0x81,3],tag+'_SP')
    finish(p,[('saved_spl',3),('snap_spl',3),('result',1),('probe',1)])
if __name__=='__main__':
    i16()
    irq('ADL27V')
    irq('ADL27B',repeat=True)
    irq('ADL28V',mixed=True)
    irq('ADL28S',mixed=True,short_origin=True)
    mixed_calls()
    mixed_returns()
