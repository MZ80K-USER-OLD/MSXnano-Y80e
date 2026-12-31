#!/usr/bin/env python3
"""Single-build diagnostic COMs for independently gated immediate LD.
In every PASS/FAIL path clear both diagnostic bits before EI and DOS.
Test.leave() keeps DI, unlike Program.leave().
"""
from generate_n12a import (
    Test, REGS, cases, emit, pair, save, checkbytes, vals, mode, back,
    save_stacks, restore_stacks, HERE,
)

def diag(p,bits):
    assert bits in range(4)
    p.db(0xf3,0x3e,0xd0|bits,0xed,0x6d)

def select_mode(p,bits,tag):
    diag(p,bits)
    # Read mode independently: ED6E with D4, signature A4..A7.
    # D4 means no readback occurred (e.g. stale N12a3 bitstream).
    p.db(0x3e,0xd4,0xed,0x6e,0xfe,0xd4)
    p.fail_if(0xca,tag+'_NO_READ')
    p.check(0xa4|bits,tag+'_WRONG_MODE')

def check_value(p,label,expected,tag):
    for i,v in enumerate(expected):
        p.db(0x3a);p.addr(label,i)
        p.check(v,tag+('_LO','_HI','_UP')[i])

def check_length(p,marker,tag):
    ok='ok_'+tag+'_LEN'
    p.db(0xfe,marker,0xca);p.addr(ok)
    p.db(0xfe,0x69 if marker==0x6a else 0x6a)
    p.fail_if(0xca,tag+'_LEN_OLD' if marker==0x69 else tag+'_LEN_NEW')
    p.db(0xc3);p.addr('fail_'+tag+'_LEN_OTHER');p.failures.append(tag+'_LEN_OTHER')
    p.lab(ok)

def finish_diag(p):
    diag(p,0)
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);diag(p,0);p.db(0xfb)
        p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' N12A3A START')
    p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in [('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3),('snap',4)]:
        p.lab(label);p.db(*([0]*n))
    p.write();(HERE/(p.name+'.COM')).replace(HERE.parent/(p.name+'.COM'))

def run_case(p,reg,key,o,px,long,imm,bits,prefix=''):
    tag=prefix+reg+'_'+key
    # Nonzero upper byte, known A marker. If SIL third byte is not
    # consumed as immediate, the next opcode is INC A (3C).
    p.begin(tag);pair(p,reg,0x041234);mode(p,o,tag)
    p.imm(0x69)
    emit(p,px,REGS[reg]+(0x78,0x56)+((0x3c,) if imm else ()))
    back(p,o,tag)
    marker=0x6a if px==0x52 and not bits&2 else 0x69
    expected=0x3c5678 if imm else (0x045678 if px==0x49 and not bits&1 else 0x005678)
    if reg=='SP':
        p.done_adl();restore_stacks(p)
        check_length(p,marker,tag)
        check_value(p,'snap_spl' if long else 'snap_sps',vals(expected,3 if long else 2),tag)
    else:
        save(p,reg,'snap');p.done_adl()
        check_length(p,marker,tag)
        check_value(p,'snap',vals(expected,3 if long else 2),tag)

def test(name,bits):
    p=Test(name)
    select_mode(p,0,'MODE_OFF')
    save_stacks(p)
    # Explicit off controls. Verify both old behaviors in both origin modes.
    for key,o,px,long,imm in cases():
        if px in (0x49,0x52):
            run_case(p,'BC',key,o,px,long,imm,0,'OFF_')
    select_mode(p,bits,'MODE_SET')
    # Individual mode covers the opposite feature's negative control, too.
    for reg in REGS:
        for key,o,px,long,imm in cases():
            if bits!=3 and px not in (0x49,0x52):continue
            run_case(p,reg,key,o,px,long,imm,bits)
    # Confirm switch can be cleared before return, even after both enabled.
    select_mode(p,0,'MODE_CLEAR')
    for key,o,px,long,imm in cases():
        if px in (0x49,0x52):
            run_case(p,'BC',key,o,px,long,imm,0,'CLEAR_')
    # Check mode is still off after all controls.
    select_mode(p,0,'MODE_END')
    finish_diag(p)

if __name__=='__main__':
    test('ADL31L',1) # LIS on/SIL off
    test('ADL31S',2) # LIS off/SIL on
    test('ADL31B',3) # both on, all five width choices
