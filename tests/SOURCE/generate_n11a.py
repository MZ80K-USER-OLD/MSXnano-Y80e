#!/usr/bin/env python3
"""Native RETI/RETN stack frames with DI, no live IRQ/vector changes."""
from generate_n10 import Test
from pathlib import Path

def abs_label(p,op,label,bank=0,offset=0):
    p.db(op);p.addr(label,offset);p.db(bank)

def short_load(p,label,offset=0):
    p.db(0x3a);p.addr(label,offset)

def main():
    p=Test('ADL26R')
    # Short SP is not touched by the native frame. Save its value.
    p.db(0x21,0,0,0x39,0x22);p.addr('saved_sps')
    p.begin('SAVE_SPL')
    p.db(0xed,0x7e) # RSMIX -> MADL=0
    p.db(0xed);abs_label(p,0x73,'saved_spl')
    p.done_adl()
    # Only private RAM, with low address in a reserved COM symbol.
    # Check bank selection before transferring control to the private copy.
    p.begin('PREFLIGHT')
    p.imm(0x35);abs_label(p,0x32,'scratch')
    p.imm(0x79);abs_label(p,0x32,'scratch',1)
    abs_label(p,0x3a,'scratch',1);p.done_adl();p.check(0x79,'BANK1')
    short_load(p,'scratch');p.check(0x35,'ALIAS')
    p.begin('BANK2_PREFLIGHT')
    p.imm(0x93);abs_label(p,0x32,'scratch',2)
    abs_label(p,0x3a,'scratch',2);p.done_adl();p.check(0x93,'BANK2')
    short_load(p,'scratch');p.check(0x35,'BANK2_ALIAS')
    for tag,op,frame,bank in [('RETI',0x4d,0x01ffff,1),
                              ('RETN',0x45,0x02fffe,2)]:
        p.begin(tag)
        # Six-byte stub at the same low address in two banks. Wrong
        # high PC=0 leads to a distinct FAIL marker, not unknown DOS code.
        abs_label(p,0x21,'stub_'+tag,0)
        abs_label(p,0x11,'stub_'+tag,bank)
        p.pair(0x01,6);p.db(0xed,0xb0)
        p.imm(0x6a);abs_label(p,0x32,'stub_'+tag,bank,1)
        # Check the marker and original bank-zero marker before transfer.
        abs_label(p,0x3a,'stub_'+tag,bank,1);p.done_adl();p.check(0x6a,tag+'_COPY')
        short_load(p,'stub_'+tag,1);p.check(0xe1,tag+'_STUB_ALIAS')
        p.begin(tag+'_FRAME')
        # Frame crosses a 64KiB boundary. Native RETI/RETN must pop
        # three bytes including the high bank and wrap SPL normally.
        abs_label(p,0x21,'stub_'+tag,bank)
        p.absolute(0x22,frame)
        p.pair(0x31,frame)
        p.db(0xed,op)
        p.lab('stub_'+tag);p.db(0x3e,0xe1,0x40,0xc3);p.addr('arrive_'+tag)
        p.lab('arrive_'+tag)
        p.db(0x32);p.addr('marker')
        p.begin(tag+'_SNAPSHOT')
        p.db(0xed);abs_label(p,0x73,'snap_spl')
        p.db(0xed);abs_label(p,0x7b,'saved_spl')
        p.done_adl()
        short_load(p,'marker');p.check(0x6a,tag+'_PC')
        for i in range(3):
            short_load(p,'snap_spl',i);p.check(((frame+3)>>(8*i))&255,tag+'_SP'+str(i))
        p.db(0x21,0,0,0x39,0xed,0x5b);p.addr('saved_sps')
        p.db(0xb7,0xed,0x52);p.fail_if(0xc2,tag+'_SPS')
    # No EI inside native mode; restore normal mode before DOS.
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' START');p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in [('scratch',1),('marker',1),('saved_sps',2),('saved_spl',3),('snap_spl',3)]:
        p.lab(label);p.db(*([0]*n))
    p.write()
    here=Path(__file__).resolve().parent
    (here.parent/(p.name+'.COM')).write_bytes((here/(p.name+'.COM')).read_bytes())
    (here/(p.name+'.COM')).unlink()

if __name__=='__main__':main()
