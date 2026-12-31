#!/usr/bin/env python3
"""N12c1: relative PC bank crossing and defined eZ80 index-byte operations."""
from itertools import product
from generate_n12a import Test, REGS, WIDTHS, emit, pair, save, vals, mode, back, put, addr, checkbytes, finish, HERE

def put_stub(p,address,marker,ret):
    # Both expected and wrong-bank alias return safely via JP.SIS.
    for off,v in enumerate((0x3e,marker,0x40,0xc3)):
        p.store(address+off,v)
    p.linked(0x21,ret,0)
    p.db(0x7d);p.absolute(0x32,address+4)
    p.db(0x7c);p.absolute(0x32,address+5)

def relative():
    p=Test('ADL33R')
    # Confirm bank separation at a COM-owned low address before touching
    # the private bank-edge stubs. No modifications of BIOS or MSX RAM at FFFF.
    p.begin('PREFLIGHT')
    for bank,val in ((0,0x39),(1,0x71),(2,0x92)):
        put(p,'scratch',bank,0,val)
    for bank in (1,2):
        addr(p,(0x3a,),'scratch',bank);addr(p,(0x32,),'snap',0,bank-1)
    p.done_adl();checkbytes(p,'scratch',[0x39],'ALIAS')
    checkbytes(p,'snap',[0x71,0x92],'PRIVATE_BANKS')
    branches=(('JR',0x18,1),)+tuple((n,op,t) for n,op in (
        ('NZ',0x20),('Z',0x28),('NC',0x30),('C',0x38),('DJNZ',0x10)) for t in (0,1))
    for (key,px),direction,(opname,op,taken) in product(WIDTHS,('UP','DOWN'),branches):
        tag=f'{key}_{direction}_{opname}_{taken}'
        ret='return_'+tag
        # Use private 01/02 RAM. Neither branch instruction nor fall-through
        # return stub itself crosses a bank boundary; only TAKEN target does.
        start,target=(0x01fff0,0x020010) if direction=='UP' else (0x020018,0x01fff0)
        after=start+(2 if px is None else 3)
        disp=target-after
        assert -128<=disp<=127
        alias=(start&0xff0000)|(target&0xffff)
        assert len({start,after,target,alias})==4
        p.begin(tag)
        put_stub(p,target,0x71,ret)
        put_stub(p,alias,0xe1,ret)
        put_stub(p,after,0x42,ret)
        bs=(() if px is None else (px,))+(op,disp&255)
        for i,b in enumerate(bs):p.store(start+i,b)
        if op==0x10:p.db(0x06,2 if taken else 1)
        elif op!=0x18:
            # XOR A gives Z=1 C=0; OR A and SCF give Z=0 C=1.
            set_xor=bool(taken)==(op in (0x28,0x30))
            if set_xor:p.db(0xaf)
            else:p.db(0x3e,0x80,0xb7,0x37)
        p.absolute(0xc3,start)
        p.lab(ret)
        p.check(0x71 if taken else 0x42,tag+'_PC')
        if op==0x10:p.db(0x78);p.check(1 if taken else 0,tag+'_B')
    finish(p,[('scratch',1),('snap',2)])

def index_bytes():
    p=Test('ADL33X')
    for origin,(key,px),(reg,pg) in product(range(2),WIDTHS,(('IX',0xdd),('IY',0xfd))):
        tag=f'{reg}_{"A" if origin else "Z"}_{key}'
        p.begin(tag)
        pair(p,reg,0x04fe80);pair(p,'BC',0x034567)
        mode(p,origin,tag)
        def ins(op,*imm):emit(p,px,(pg,op)+imm)
        # These refer to 8-bit halves regardless of memory width suffix.
        # Inc/dec cancel each other, then exchange the two halves via B/C.
        ins(0x26,0x12);ins(0x2e,0xfe)
        ins(0x24);ins(0x2c);ins(0x25);ins(0x2d)
        ins(0x44);ins(0x4d);ins(0x61);ins(0x68)
        # A: FE -> 10 -> 0F -> FD -> FE -> 12 -> EC -> FE; CP sets Z.
        ins(0x7c);ins(0x85);ins(0x8c);ins(0x95);ins(0x9c)
        ins(0xa5);ins(0xac);ins(0xb5);ins(0xbc)
        back(p,origin,tag)
        save(p,reg,'snap_ix');save(p,'BC','snap_bc')
        p.done_adl()
        p.fail_if(0xc2,tag+'_CP_Z');p.check(0xfe,tag+'_A')
        checkbytes(p,'snap_ix',vals(0x04fe12,3),tag+'_IX')
        checkbytes(p,'snap_bc',vals(0x0312fe,3),tag+'_BC')
        # Indexed memory mixed H/L use *ordinary* H/L, not IXH/IXL.
        # Store only the initial safe byte at reserved aliases; the tested
        # op is read-only, so a broken destination decoder cannot write memory.
        t=tag+'_MEM'
        p.begin(t);pair(p,'HL',0x04a6b7)
        for b,x in ((0,0x59),(2,0x96)):
            put(p,'scratch',b,0,x)
        addr(p,REGS[reg],'scratch',2);save(p,reg,'expected')
        mode(p,origin,t);emit(p,px,(pg,0x66,0));back(p,origin,t)
        save(p,'HL','snap_hl');save(p,reg,'snap_ix');p.done_adl()
        islong=bool(origin if px is None else px&8)
        checkbytes(p,'snap_hl',vals(0x0496b7 if islong else 0x0459b7,3),t+'_HL')
        for i in range(3):
            addr(p,(0x3a,),'expected',off=i,long=False);p.db(0x47)
            addr(p,(0x3a,),'snap_ix',off=i,long=False);p.db(0xb8);p.fail_if(0xc2,t+'_KEEP')
    finish(p,[('scratch',1),('snap_ix',3),('snap_bc',3),('snap_hl',3),('expected',3)])

def main():
    relative();index_bytes()
    p=HERE.parent
    b=(p/'RUN12B.BAT').read_bytes()+b'ADL33R\r\nADL33X\r\n'
    assert len(set(b.splitlines()))==len(b.splitlines())==57
    assert all((p/(x.decode()+'.COM')).is_file() for x in b.splitlines())
    (p/'RUN12C1.BAT').write_bytes(b)
if __name__=='__main__':main()
