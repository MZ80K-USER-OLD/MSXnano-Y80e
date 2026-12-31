#!/usr/bin/env python3
"""N12b: legal width-prefix boundaries and MSX BIOS VDP IRQ stress."""
from itertools import product
from generate_n12a import Test, REGS, emit, pair, save, vals, mode, back, put, addr, checkbytes, finish, HERE

WIDTHS=(('SIS',0x40),('LIS',0x49),('SIL',0x52),('LIL',0x5b))
def next_default(p,origin):
    # A=69 before each case; INC A after the next default-width LD.
    # If an earlier prefix leaked into the default LD, its extra 3Ch
    # is either consumed or executed. In both cases A will not be 6A.
    p.db(0x11,0x78,0x56)
    if origin:p.db(0x3c)
    p.db(0x3c)
def check_default(p,origin,tag):
    p.check(0x6a,tag+'_LEN')
    checkbytes(p,'snap_de',vals(0x3c5678 if origin else 0x045678,3),tag+'_NEXT')

def prefix():
    p=Test('ADL32P')
    for origin,(key,px) in product(range(2),WIDTHS):
        tag=('A' if origin else 'Z')+'_'+key
        # A width prefix followed by the target, then a completely
        # unprefixed immediate LD, without an intervening mode switch.
        p.begin('LD_'+tag)
        pair(p,'BC',0x04a1b2);pair(p,'DE',0x041234)
        mode(p,origin,'LD_'+tag);p.imm(0x69)
        emit(p,px,(0x01,0x34,0x12)+((0x3c,) if px&0x10 else ()))
        next_default(p,origin);back(p,origin,'LD_'+tag)
        save(p,'BC','snap_bc');save(p,'DE','snap_de');p.done_adl()
        check_default(p,origin,tag)
        expect=0x3c1234 if px==0x5b else 0x001234 if px==0x49 else 0x041234
        checkbytes(p,'snap_bc',vals(expect,3),tag+'_BC')
        # Wide prefix + DD/FD + CB is a single instruction. Separate
        # low-address aliases in bank 00/02, rotate only the selected byte.
        for reg,page in (('IX',0xdd),('IY',0xfd)):
            t=reg+'_'+tag
            p.begin(t);pair(p,'DE',0x041234)
            for b,v in ((0,0x81),(2,0x42)):put(p,'scratch',b,0,v)
            addr(p,REGS[reg],'scratch',2)
            mode(p,origin,t);p.imm(0x69);emit(p,px,(page,0xcb,0x00,0x06))
            next_default(p,origin);back(p,origin,t)
            save(p,'DE','snap_de')
            # Preserve A sentinel by checking it before collecting bytes.
            p.done_adl();check_default(p,origin,t)
            p.begin(t+'_READ')
            addr(p,(0x3a,),'scratch',2);addr(p,(0x32,),'snap_hi',0)
            p.done_adl()
            checkbytes(p,'scratch',[0x81 if px&8 else 0x03],t+'_BANK0')
            checkbytes(p,'snap_hi',[0x84 if px&8 else 0x42],t+'_BANK2')
        # 40/49/52/5B in CB opcode space must not be decoded as new
        # width prefixes; the next unprefixed LD uses the origin width.
        t='CB_'+tag
        p.begin(t);pair(p,'DE',0x041234);mode(p,origin,t);p.imm(0x69)
        p.db(0xcb,px);next_default(p,origin);back(p,origin,t)
        save(p,'DE','snap_de');p.done_adl();check_default(p,origin,t)
    finish(p,[('scratch',1),('snap_hi',1),('snap_bc',3),('snap_de',3)])

def irq():
    # No custom ISR, no changes to the VDP or interrupt vector.
    # MSX-DOS IM1 and BIOS JIFFY at FC9E. A finite timeout is mandatory.
    p=Test('ADL32Q')
    p.db(0xed,0x56,0x3a,0x9e,0xfc,0x32);p.addr('starttick')
    p.db(0x21,0xff,0xff,0xfb)
    p.lab('loop')
    p.imm(0x69)
    p.db(0x49,0x01,0x34,0x12,0x52,0x11,0x78,0x56,0x3c)
    p.check(0x69,'LIS_SIL_LEN')
    for op,value,tag in ((0x78,0x12,'LIS_B'),(0x79,0x34,'LIS_C'),(0x7a,0x56,'SIL_D'),(0x7b,0x78,'SIL_E')):
        p.db(op);p.check(value,tag)
    p.imm(0x69)
    p.db(0x5b,0x01,0xcd,0xab,0x3c,0x40,0x11,0xfe,0xba)
    p.check(0x69,'LIL_SIS_LEN')
    for op,value,tag in ((0x78,0xab,'LIL_B'),(0x79,0xcd,'LIL_C'),(0x7a,0xba,'SIS_D'),(0x7b,0xfe,'SIS_E')):
        p.db(op);p.check(value,tag)
    p.db(0x3a,0x9e,0xfc,0x47,0x3a);p.addr('starttick')
    # A = (current JIFFY - initial JIFFY) mod 256. Require >= 4 ticks.
    p.db(0x4f,0x78,0x91,0xfe,0x04,0xd2);p.addr('passed')
    p.db(0x2b,0x7c,0xb5,0xc2);p.addr('loop')
    p.db(0xc3);p.addr('fail_NO_IRQ');p.failures.append('NO_IRQ')
    p.lab('passed');p.db(0xf3)
    finish(p,[('starttick',1)])

def main():
    prefix();irq()
    # Prior 48 tests + 2 new boundary tests + 5 already validated IRQ
    # programs that were formerly invoked individually (not duplicates).
    p=HERE.parent
    b=(p/'RUN12A4.BAT').read_bytes()+b'ADL32P\r\nADL32Q\r\nADL27V\r\nADL27B\r\nADL28V\r\nADL28S\r\nADL29I\r\n'
    assert len(set(b.splitlines()))==len(b.splitlines())==55
    assert all((p/(x.decode()+'.COM')).is_file() for x in b.splitlines())
    (p/'RUN12B.BAT').write_bytes(b)
if __name__=='__main__':main()
