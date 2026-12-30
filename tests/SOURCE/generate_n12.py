#!/usr/bin/env python3
"""N12 JP width/mode tests. Use only bank 0 COM-owned bytes and matching bank 2 aliases."""
from pathlib import Path
from itertools import product
from generate_n10 import Test
HERE=Path(__file__).resolve().parent

def start(name):
    p=Test(name)
    p.begin('BANK2_PREFLIGHT')
    p.imm(0x37);p.linked(0x32,'scratch',0)
    p.imm(0x83);p.linked(0x32,'scratch',2)
    p.linked(0x3a,'scratch',2);p.done_adl();p.check(0x83,'BANK2')
    p.db(0x3a);p.addr('scratch');p.check(0x37,'ALIAS')
    p.begin('INSTALL_BANK2_STUB')
    # Bank 0 stub is in the COM image; its bank 2 alias has a different A marker.
    for i,v in enumerate((0x3e,0x52,0x01,0x34,0x12,0x3e,0x00,0x40,0xc3)):
        p.imm(v);p.db(0x32);p.addr('stub',i);p.db(2)
    p.done_adl()
    return p

def setup(p,tag,origin,index=0):
    p.begin(tag)
    # Both return operands are patched using the existing unprefixed 24-bit LD.
    p.linked(0x21,'return_'+tag,0)
    for bank in (0,2):
        p.db(0x22);p.addr('stub',9);p.db(bank)
    # If an old CPU executes the bank-2 immediate (02h) as LD (BC),A,
    # its target is only this reserved scratch byte.
    p.linked(0x01,'scratch',0)
    if index:
        p.db(index,0x21);p.addr('stub');p.db(2)
    if not origin:p.leave('short_'+tag)

def finish(p):
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' START');p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    p.lab('stub');p.db(0x3e,0x51,0x01,0x34,0x12,0x3e,0x00,0x40,0xc3,0,0,0)
    p.lab('scratch');p.db(0)
    p.write()
    (HERE/(p.name+'.COM')).replace(HERE.parent/(p.name+'.COM'))

def conditional():
    p=start('ADL30J')
    # XOR A -> Z=1,C=0,P/V=1,S=0; OR 80h + SCF -> opposite.
    names=('NZ','Z','NC','C','PO','PE','P','M')
    true_on_xor=(False,True,True,False,False,True,True,False)
    for origin,dest,taken,cc in product(range(2),range(2),range(2),range(8)):
        tag=f'{names[cc]}_{origin}{dest}_{taken}'
        setup(p,tag,origin)
        if bool(taken)==true_on_xor[cc]:p.db(0xaf)
        else:p.db(0x3e,0x80,0xb7,0x37)
        p.db(0x5b if dest else 0x40,0xc2+8*cc);p.addr('stub')
        if dest:p.db(2)
        # Fall-through probe: long consumes 3E as BCU, executes LD A,A;
        # short executes LD A,7F instead. Both paths exit via JP.SIS.
        p.db(0x3e,0xa0,0x01,0x34,0x12,0x3e,0x7f,0x40,0xc3)
        p.addr('return_'+tag)
        p.lab('return_'+tag)
        p.check((0x52 if dest else 0) if taken else (0xa0 if origin else 0x7f),tag)
    finish(p)

def indirect():
    p=start('ADL30R')
    for origin,dest,reg in product(range(2),range(2),('HL','IX','IY')):
        tag=f'{reg}_{origin}{dest}'
        # All 24 bits of pointer are initialised in ADL before switching.
        setup(p,tag,1,{'HL':0,'IX':0xdd,'IY':0xfd}[reg])
        if reg=='HL':p.linked(0x21,'stub',2)
        if not origin:p.leave('short_'+tag)
        p.db(((0x40,0x49),(0x52,0x5b))[origin][dest])
        if reg!='HL':p.db(0xdd if reg=='IX' else 0xfd)
        p.db(0xe9)
        # Unconditional JP must not fall through.
        p.db(0x3e,0xee,0x40,0xc3);p.addr('return_'+tag)
        p.lab('return_'+tag);p.check(0x52 if dest else 0,tag)
    finish(p)

if __name__=='__main__':
    conditional();indirect()
