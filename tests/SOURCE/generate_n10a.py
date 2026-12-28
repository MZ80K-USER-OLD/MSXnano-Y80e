#!/usr/bin/env python3
"""N10a tests: private RAM and read-only PPI A8/A9, PSG select A0."""
from generate_n10 import Test
H=0x028420; B=H+3; D=B+3
def snap(p):
    p.absolute(0x22,H);p.db(0xed);p.absolute(0x43,B);p.db(0xed);p.absolute(0x53,D)
def paircheck(p,a,v,tag):
    for i in range(3):p.get(a+i,(v>>(8*i))&255,tag+str(i))
def flags(p,tag,neg=None):
    p.fail_if(0xc2,tag+'_Z')
    if neg is not None:
        p.db(0xf5,0xe1,0x7d,0xe6,2);p.check(2 if neg else 0,tag+'_N')
def io():
    p=Test('ADL25I')
    p.begin('PREFLIGHT')
    p.db(0xdb,0xa8,0x2f);p.linked(0x32,'scratch',0);p.linked(0x32,'scratch',2)
    p.pair(0x01,0x1201a8);p.linked(0x21,'scratch',2);p.db(0xed,0x84)
    p.db(0xdb,0xa8,0x57);p.linked(0x3a,'scratch',2);p.db(0xba)
    p.done_adl();p.fail_if(0xc2,'PREFLIGHT')
    p.begin('ALIAS');p.linked(0x3a,'scratch',0);p.db(0x2f,0xba);p.done_adl();p.fail_if(0xc2,'ALIAS')
    cases=[
      ('INI2',0x84,False,False,False,False),('IND2',0x8c,True,False,False,False),
      ('OUTI2',0xa4,False,True,False,False),('OUTD2',0xac,True,True,False,False),
      ('INI2R',0x94,False,False,True,True),('IND2R',0x9c,True,False,True,True),
      ('OTI2R',0xb4,False,True,True,True),('OTD2R',0xbc,True,True,True,True),
      ('INIRX',0xc2,False,False,True,False),('INDRX',0xca,True,False,True,False),
      ('OTIRX',0xc3,False,True,True,False),('OTDRX',0xcb,True,True,True,False)]
    for tag,op,dec,out,word,moving in cases:
        delta=-1 if dec else 1; start=0x020000 if dec else 0x01ffff
        n=2 if word and not(out and moving) else 1
        port=0xa0 if out else (0xa9 if dec and moving and n==2 else 0xa8)
        count=n if word else (0x120000|(n<<8)|port)
        de=0x121200|port
        p.begin(tag)
        # No I/O writes to data registers; only PSG select A0.
        for i in range(n):
            if out:p.store(start+delta*i,0x80 if dec else 0)
            else:
                p.db(0xdb,0xa8,0x2f);p.absolute(0x32,start+delta*i)
        p.pair(0x01,count);p.pair(0x11,de);p.pair(0x21,start);p.db(0xed,op)
        snap(p);p.done_adl();flags(p,tag,dec if out else None)
        paircheck(p,H,start+delta*n,tag+'_HL')
        paircheck(p,B,0 if word else (0x120000|((port+delta)&255)),tag+'_BC')
        paircheck(p,D,de+delta*n if moving else de,tag+'_DE')
        if not out:
            indices=[1 if port==0xa9 else 0] if moving else list(range(n))
            for i in indices:
                p.begin(tag+'_DATA');p.db(0xdb,0xa8,0x57);p.absolute(0x3a,start+delta*i);p.db(0xba);p.done_adl();p.fail_if(0xc2,tag+'_DATA'+str(i))
    # Full 24-bit BC termination: 65,537 reads, only PSG select output.
    # If the low 16 bits alone decide completion, the HL/BC checks fail.
    p.begin('BC24');p.store(0x030000,0);p.pair(0x01,0x010001);p.pair(0x11,0x1212a0);p.pair(0x21,0x020000);p.db(0xed,0xc3);snap(p);p.done_adl();flags(p,'BC24',False)
    paircheck(p,B,0,'BC24_BC');paircheck(p,H,0x030001,'BC24_HL');paircheck(p,D,0x1212a0,'BC24_DE')
    p.finish('scratch')
def width():
    p=Test('ADL25W')
    # LDI with original and extended aliases. Destination = scratch+1.
    for tag,short,op in [('LDI_S',True,0xa0),('LDI_L',False,0xa0),('LDIR_S',True,0xb0),('LDIR_L',False,0xb0)]:
        p.begin(tag)
        for bank,val in [(0,0x35),(2,0x79)]:
            p.imm(val);p.linked(0x32,'scratch',bank)
            p.imm(0);p.db(0x32);p.addr('scratch',1);p.db(bank)
        p.linked(0x21,'scratch',2);p.db(0x11);p.addr('scratch',1);p.db(2)
        # Only single LDI.S uses a nonzero BCU; an erroneous repeat
        # width must not cause a long unintended memory copy.
        bc=0x120001 if short and op==0xa0 else 1
        p.pair(0x01,bc)
        if not short:p.done_adl()
        p.db(0x52 if short else 0x49,0xed,op)
        if short:p.done_adl()
        p.begin(tag+'_CHECK');snap(p)
        p.db(0x3a);p.addr('scratch',1);p.db(0 if short else 2)
        p.done_adl();p.check(0x35 if short else 0x79,tag+'_DATA')
        p.begin(tag+'_ALIAS');p.db(0x3a);p.addr('scratch',1);p.db(2 if short else 0)
        p.done_adl();p.check(0,tag+'_ALIAS')
        paircheck(p,B,bc-1,tag+'_BC')
        p.get(H+2,2,tag+'_HLU');p.get(D+2,2,tag+'_DEU')
    for tag,short,op in [('INI_S',True,0xa2),('INI_L',False,0xa2),('RX_S',True,0xc2),('RX_L',False,0xc2)]:
        p.begin(tag)
        p.db(0xdb,0xa8,0x2f);p.linked(0x32,'scratch',0);p.linked(0x32,'scratch',2)
        p.linked(0x21,'scratch',2);p.pair(0x11,0x1212a8)
        # RX short counter is safely 1 in both possible widths.
        p.pair(0x01,1 if op==0xc2 else 0x1201a8)
        if not short:p.done_adl()
        p.db(0x52 if short else 0x49,0xed,op)
        if short:p.done_adl()
        p.begin(tag+'_CHECK');snap(p);p.db(0xdb,0xa8,0x57);p.linked(0x3a,'scratch',0 if short else 2);p.db(0xba);p.done_adl();p.fail_if(0xc2,tag+'_DATA')
        p.begin(tag+'_ALIAS');p.linked(0x3a,'scratch',2 if short else 0);p.db(0x2f,0xba);p.done_adl();p.fail_if(0xc2,tag+'_ALIAS')
        paircheck(p,B,0 if op==0xc2 else 0x1200a8,tag+'_BC');p.get(H+2,2,tag+'_HLU')
    # RX.S must terminate on low BC alone and preserve BCU.
    # Output to PSG select only, so even a wrong repeat count cannot write RAM.
    p.begin('RX_S_COUNT');p.imm(0);p.linked(0x32,'scratch',0)
    p.linked(0x21,'scratch',2);p.pair(0x01,0x010001);p.pair(0x11,0x1212a0)
    p.db(0x52,0xed,0xc3);snap(p);p.done_adl();flags(p,'RX_S_COUNT',False)
    paircheck(p,B,0x010000,'RX_S_COUNT_BC');p.get(H+2,2,'RX_S_COUNT_HLU')
    # Reserve two bytes: Test.finish reserves the first.
    # This second byte is appended explicitly to both images.
    p.finish('scratch')
    from pathlib import Path
    here=Path(__file__).resolve().parent
    with (here/'ADL25W.COM').open('ab') as f:f.write(b'\0')
    with (here/'ADL25W.ASM').open('a') as f:f.write('    db 000h\n')
if __name__=='__main__':io();width()
