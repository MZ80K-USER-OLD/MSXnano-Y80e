#!/usr/bin/env python3
"""Production immediate LD test: 6 registers x 5 widths x 2 origin modes.
No diagnostic switches. Both stack pointers restored before any PASS/FAIL.
"""
from generate_n12a import (
    Test, REGS, cases, emit, pair, save, vals, mode, back,
    save_stacks, restore_stacks, compare, HERE,
)

def check_value(p,label,expected,tag):
    for i,v in enumerate(expected):
        p.db(0x3a);p.addr(label,i)
        p.check(v,tag+('_LO','_HI','_UP')[i])

def check_length(p,tag):
    # A=69 is the sentinel. An unconsumed operand 3Ch would INC A.
    ok='ok_'+tag+'_LEN'
    p.db(0xfe,0x69,0xca);p.addr(ok)
    p.db(0xfe,0x6a);p.fail_if(0xca,tag+'_LEN_INC_A')
    p.db(0xc3);p.addr('fail_'+tag+'_LEN_OTHER')
    p.failures.append(tag+'_LEN_OTHER');p.lab(ok)

def finish(p):
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' N12A4 START')
    p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in [('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3),('snap',3)]:
        p.lab(label);p.db(*[0]*n)
    p.write();(HERE/(p.name+'.COM')).replace(HERE.parent/(p.name+'.COM'))

def main():
    p=Test('ADL31I')
    # A read-only preflight detects a stale N12a3a bitstream. ED6E in
    # unprefixed short mode must no longer return the diagnostic signature.
    # It neither sets diagnostic bits nor touches MBASE.
    p.db(0x3e,0xd4,0xed,0x6e);p.check(0xd4,'DIAG_PRESENT')
    save_stacks(p)
    for reg in REGS:
        for key,o,px,long,imm in cases():
            tag=reg+'_'+key
            p.begin(tag);pair(p,reg,0x041234);mode(p,o,tag)
            p.imm(0x69)
            emit(p,px,REGS[reg]+(0x78,0x56)+((0x3c,) if imm else ()))
            back(p,o,tag)
            expected=0x3c5678 if long and imm else 0x005678 if long else 0x045678
            if reg=='SP':
                p.done_adl();restore_stacks(p)
                check_length(p,tag)
                if long:
                    check_value(p,'snap_spl',vals(expected,3),tag)
                    compare(p,'snap_sps','saved_sps',2,tag+'_SPS_KEEP')
                else:
                    check_value(p,'snap_sps',vals(expected,2),tag)
                    check_value(p,'snap_spl',vals(0x041234,3),tag+'_SPL_KEEP')
            else:
                save(p,reg,'snap');p.done_adl()
                check_length(p,tag)
                # Including the untouched upper byte with a short destination.
                check_value(p,'snap',vals(expected,3),tag)
    finish(p)
    (HERE.parent/'RUN12A4.BAT').write_bytes((HERE.parent/'RUN12A2.BAT').read_bytes()+b'ADL31I\r\n')

if __name__=='__main__':main()
