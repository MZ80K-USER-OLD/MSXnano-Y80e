#!/usr/bin/env python3
"""N12a DOS COMs: width selection, no DOS calls/IRQ until SPS/SPL restored.
All memory operands use reserved COM labels or private banks 01..04.
"""
from pathlib import Path
from itertools import product
from generate_n10 import Test
HERE=Path(__file__).resolve().parent
WIDTHS=[('DEF',None),('SIS',0x40),('LIS',0x49),('SIL',0x52),('LIL',0x5b)]
REGS={'BC':(0x01,), 'DE':(0x11,), 'HL':(0x21,), 'IX':(0xdd,0x21), 'IY':(0xfd,0x21), 'SP':(0x31,)}
STORE={'BC':(0xed,0x43), 'DE':(0xed,0x53), 'HL':(0x22,), 'IX':(0xdd,0x22), 'IY':(0xfd,0x22), 'SP':(0xed,0x73)}
LOAD={'BC':(0xed,0x4b), 'DE':(0xed,0x5b), 'HL':(0x2a,), 'IX':(0xdd,0x2a), 'IY':(0xfd,0x2a), 'SP':(0xed,0x7b)}
def cases():
    for o,(suffix,prefix) in product(range(2),WIDTHS):
        yield ('A' if o else 'Z')+'_'+suffix,o,prefix,bool(o if prefix is None else prefix&8),bool(o if prefix is None else prefix&16)
def emit(p,prefix,ops):
    if prefix is not None:p.db(prefix)
    p.db(*ops)
def addr(p,ops,label,bank=0,off=0,long=True):
    p.db(*ops);p.addr(label,off)
    if long:p.db(bank)
def pair(p,reg,val):p.db(*REGS[reg],val&255,(val>>8)&255,(val>>16)&255)
def put(p,label,bank,off,val):
    p.imm(val);addr(p,(0x32,),label,bank,off)
def save(p,reg,label,off=0):addr(p,STORE[reg],label,0,off)
def shortget(p,label,off=0):addr(p,(0x3a,),label,0,off,False)
def checkbytes(p,label,vals,tag,off=0):
    for i,v in enumerate(vals):shortget(p,label,off+i);p.check(v,tag)
def compare(p,a,b,n,tag):
    for i in range(n):
        shortget(p,a,i);p.db(0x47);shortget(p,b,i);p.db(0xb8);p.fail_if(0xc2,tag)
def vals(v,n):return [(v>>(8*i))&255 for i in range(n)]
def mode(p,origin,tag):
    if not origin:p.leave('z_'+tag)
def back(p,origin,tag):
    if not origin:p.enter('a_'+tag)
def finish(p,labels):
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' START');p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in labels:p.lab(label);p.db(*([0]*n))
    p.write();(HERE/(p.name+'.COM')).replace(HERE.parent/(p.name+'.COM'))
def save_stacks(p):
    addr(p,STORE['SP'],'saved_sps',long=False)
    p.begin('SAVE_SPL');save(p,'SP','saved_spl');p.done_adl()
def restore_stacks(p):
    # Enter from short mode. Snapshots use unprefixed width-specific LD.
    addr(p,STORE['SP'],'snap_sps',long=False);addr(p,LOAD['SP'],'saved_sps',long=False)
    p.begin('SNAP_SPL');save(p,'SP','snap_spl');addr(p,LOAD['SP'],'saved_spl');p.done_adl()
def lea_pea():
    p=Test('ADL31E')
    lea=[(0x02,'BC','IX'),(0x12,'DE','IX'),(0x22,'HL','IX'),(0x32,'IX','IX'),(0x55,'IY','IX'),
         (0x03,'BC','IY'),(0x13,'DE','IY'),(0x23,'HL','IY'),(0x54,'IX','IY'),(0x33,'IY','IY')]
    for op,dst,idx in lea:
        for key,o,px,long,_ in cases():
            tag=f'L{op:02X}_{key}'
            # Opposite signed boundary cases; all 10 destinations.
            base,d=(0x01ffff,1) if idx=='IX' else (0x020000,-1)
            p.begin(tag)
            if dst!=idx:pair(p,dst,0x041234)
            pair(p,idx,base);mode(p,o,tag)
            emit(p,px,(0xed,op,d&255))
            back(p,o,tag);save(p,dst,'snap');p.done_adl()
            checkbytes(p,'snap',vals(base+d,3 if long else 2),tag)
    save_stacks(p)
    for idx,op,base,d in [('IX',0x65,0x01ffff,1),('IY',0x66,0x020000,-1)]:
        for key,o,px,long,_ in cases():
            tag=f'P{op:02X}_{key}'
            # Both candidate stacks inside reserved regions; no POP
            # from potentially incorrect SP. Native stack bank=2.
            addr(p,REGS['SP'],'stack',off=8,long=False)
            p.begin(tag);addr(p,REGS['SP'],'stack',2,8)
            for bank in (0,2):
                for i in range(4,9):put(p,'stack',bank,i,0xa9)
            pair(p,idx,base);mode(p,o,tag)
            emit(p,px,(0xed,op,d&255))
            back(p,o,tag)
            # Copy actual long-stack bytes before leaving native mode.
            for i in range(4,9):
                addr(p,(0x3a,),'stack',2,i);addr(p,(0x32,),'longcopy',0,i-4)
            p.done_adl();restore_stacks(p)
            n=3 if long else 2
            # Compute stack-relative expected pointer using the other
            # stack's unchanged pointer; check low pointer by subtraction.
            for label,delta in [('snap_sps',0 if long else -2),('snap_spl',-3 if long else 0)]:
                p.db(0x2a);p.addr(label)
                p.db(0x11);p.addr('stack',8+delta)
                p.db(0xb7,0xed,0x52);p.fail_if(0xc2,tag+'_SP')
            shortget(p,'snap_spl',2);p.check(2,tag+'_SP')
            expected=[0xa9]*5
            expected[4-n:4]=vals((base+d)&0xffffff,n)
            checkbytes(p,'longcopy',expected if long else [0xa9]*5,tag+'_DATA')
            checkbytes(p,'stack',expected if not long else [0xa9]*5,tag+'_DATA',4)
    finish(p,[('snap',3),('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3),('stack',12),('longcopy',5)])
def indirect(name,pages):
    p=Test(name)
    for page in pages:
        ptr={0xed:'HL',0xdd:'IX',0xfd:'IY'}[page]
        other={'IX':'IY','IY':'IX'}.get(ptr)
        pairs=[('BC',0x07,0x0f),('DE',0x17,0x1f),('HL',0x27,0x2f)]
        pairs+=([('IX',0x37,0x3f),('IY',0x36,0x3e)] if page==0xed else [(ptr,0x37,0x3f),(other,0x31,0x3e)])
        for dst,ld,st in pairs:
            for key,o,px,long,_ in cases():
                tag=f'{page:02X}{ld:02X}_{key}'
                n=3 if long else 2;selected=2 if long else 0;otherbank=2-selected
                disp=() if page==0xed else (0xff,)
                delta=0 if page==0xed else 1
                # Read: distinguish same low address in bank zero and two.
                p.begin('R_'+tag)
                for bank,data in [(0,[0x34,0x12,0x01,0xa9]),(2,[0x78,0x56,0x03,0xb9])]:
                    for i,v in enumerate(data):put(p,'scratch',bank,i,v)
                if dst!=ptr:pair(p,dst,0x041234)
                addr(p,REGS[ptr],'scratch',2,delta)
                mode(p,o,'R_'+tag);emit(p,px,(page,ld)+disp);back(p,o,'R_'+tag)
                save(p,dst,'snap');p.done_adl()
                checkbytes(p,'snap',([0x78,0x56,0x03] if long else [0x34,0x12])[:n],tag+'_R')
                # Store: snapshot register value before writing (including
                # same-register cases). Compare all data bytes and guards.
                p.begin('W_'+tag)
                for bank in (0,2):
                    for i in range(4):put(p,'scratch',bank,i,0xa9 if bank==0 else 0xb9)
                if dst!=ptr:pair(p,dst,0x039178)
                addr(p,REGS[ptr],'scratch',2,delta)
                save(p,dst,'expected')
                mode(p,o,'W_'+tag);emit(p,px,(page,st)+disp);back(p,o,'W_'+tag)
                for bank,label in [(selected,'snap'),(otherbank,'alias')]:
                    for i in range(4):
                        addr(p,(0x3a,),'scratch',bank,i);addr(p,(0x32,),label,0,i)
                p.done_adl();compare(p,'snap','expected',n,tag+'_W')
                checkbytes(p,'snap',[0xb9 if long else 0xa9]*(4-n),tag+'_TAIL',n)
                checkbytes(p,'alias',[0xa9 if long else 0xb9]*4,tag+'_ALIAS')
    finish(p,[('scratch',4),('expected',3),('snap',4),('alias',4)])
def width_ld():
    p=Test('ADL31W')
    save_stacks(p)
    for reg in REGS:
        for key,o,px,long,imm in cases():
            tag=reg+'_'+key
            # Ensure a .LIS result must clear a nonzero upper byte.
            # .SIL operand byte 3C would INC A if fetched as next opcode.
            p.begin(tag);pair(p,reg,0x041234);mode(p,o,tag)
            p.imm(0x69);emit(p,px,REGS[reg]+(0x78,0x56)+((0x3c,) if imm else ()))
            back(p,o,tag)
            if reg=='SP':
                p.done_adl();restore_stacks(p)
                p.check(0x69,tag+'_LEN')
                checkbytes(p,'snap_spl' if long else 'snap_sps',vals(0x3c5678 if imm else 0x005678,3 if long else 2),tag)
            else:
                save(p,reg,'snap');p.done_adl();p.check(0x69,tag+'_LEN')
                checkbytes(p,'snap',vals(0x3c5678 if imm else 0x005678,3 if long else 2),tag)
    # Both byte absolute LD directions, and representative word and
    # indexed-pair absolute paths. MBASE is 0 in MSX-DOS.
    for reg in ('A','BC','HL','IX'):
        for key,o,px,long,imm in cases():
            tag='ABS_'+reg+'_'+key
            n=1 if reg=='A' else 3 if long else 2
            bank=2 if long and imm else 0
            # Short instructions ignore MM, and LIS has implicit 00.
            mm=2
            p.begin('R_'+tag)
            for b,data in [(0,[0x48,0x35,0x01,0xa9]),(2,[0x96,0x72,0x03,0xb9])]:
                for i,v in enumerate(data):put(p,'scratch',b,i,v)
            addr(p,REGS['BC'],'scratch') if reg!='BC' else None
            mode(p,o,'R_'+tag)
            emit(p,px,(0x3a,) if reg=='A' else LOAD[reg]);p.addr('scratch')
            if imm:p.db(mm)
            back(p,o,'R_'+tag)
            if reg=='A':addr(p,(0x32,),'snap')
            else:save(p,reg,'snap')
            p.done_adl();checkbytes(p,'snap',([0x96,0x72,0x03] if bank else [0x48,0x35,0x01])[:n],tag+'_R')
            p.begin('W_'+tag)
            for b in (0,2):
                for i in range(4):put(p,'scratch',b,i,0xb9 if b else 0xa9)
            if reg=='A':p.imm(0x67)
            else:pair(p,reg,0x034567)
            mode(p,o,'W_'+tag)
            emit(p,px,(0x32,) if reg=='A' else STORE[reg]);p.addr('scratch')
            if imm:p.db(mm)
            back(p,o,'W_'+tag)
            for b,label in [(bank,'snap'),(2-bank,'alias')]:
                for i in range(4):
                    addr(p,(0x3a,),'scratch',b,i);addr(p,(0x32,),label,0,i)
            p.done_adl();checkbytes(p,'snap',vals(0x034567,n),tag+'_W')
            checkbytes(p,'snap',[0xb9 if bank else 0xa9]*(4-n),tag+'_TAIL',n)
            checkbytes(p,'alias',[0xa9 if bank else 0xb9]*4,tag+'_ALIAS')
    finish(p,[('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3),('scratch',4),('snap',4),('alias',4)])
if __name__=='__main__':
    lea_pea();indirect('ADL31D',[0xed]);indirect('ADL31X',[0xdd]);indirect('ADL31Y',[0xfd]);width_ld()
