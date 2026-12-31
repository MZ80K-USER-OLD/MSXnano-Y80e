#!/usr/bin/env python3
"""Separate the N12a width tests into absolute-address and immediate LD.
ADL31A for N12a2; ADL31I staged for the later immediate-LD patch.
"""
from generate_n12a import (
    Test, REGS, STORE, LOAD, cases, emit, addr, pair, put, save,
    checkbytes, vals, mode, back, finish, save_stacks, restore_stacks,
)
def immediate():
    p=Test('ADL31I')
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
    finish(p,[('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3),('snap',4)])

def absolute():
    p=Test('ADL31A')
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
    finish(p,[('scratch',4),('snap',4),('alias',4)])

if __name__=='__main__':
    absolute(); immediate()
