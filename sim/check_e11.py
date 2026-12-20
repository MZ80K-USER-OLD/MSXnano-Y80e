#!/usr/bin/env python3
"""Check existing micro-sequence against new native block controls.
Independent model, not RTL simulation or synthesis."""
from check_e7 import decode, expect, s
import re, random
N='next state control'; T='transaction type control'; A='address output control'
OP='alu operation control'; AA='alu a input control'; AB='alu b input control'
W='register write control'; DI='data input register control'; DO='data output register control'
PC='program counter control'; TF='temporary flag control'; PV='pv flag control'
def ex(t,st,o,v):expect(t,st,8,o,'`'+v)
ops=[0xa0,0xa1,0xa8,0xa9,0xb0,0xb1,0xb8,0xb9]
for o in ops:
    compare=bool(o&1);repeat=bool(o&16); direction='M1' if o&8 else 'ONE'
    for t,st,v in [(N,'DEC2','sADR2'),(N,'ADR2','sRD1A'),
                   (A,'DEC2','ADD_ALU'),(AB,'DEC2','ALUB_HL'),(OP,'DEC2','ALUOP_PASS'),
                   (T,'ADR2','TRAN_MEM'),(AA,'ADR2','ALUA_M1'),(AB,'ADR2','ALUB_BC'),
                   (OP,'ADR2','ALUOP_ADD'),(N,'RD1A','sRD1B'),
                   (W,'RD1A','WREG_BC'),(PV,'RD1A','PFLG_B'),(TF,'RD1A','TFLG_Z'),
                   (W,'RD2A','WREG_BC'),(PV,'RD2A','PFLG_B'),(TF,'RD2A','TFLG_Z'),
                   (DI,'RD1B','DI_DI0'),(DI,'RD2B','DI_DI0')]:
        ex(t,st,o,v)
    if compare:
        for st in ('RD1B','RD2B'):
            ex(N,st,o,'sBLK1');ex(AA,st,o,'ALUA_AA');ex(AB,st,o,'ALUB_DIN');ex(OP,st,o,'ALUOP_BSUB')
        ex(N,'BLK1',o,'sBLK2');ex(AB,'BLK1',o,'ALUB_HL');ex(OP,'BLK1',o,'ALUOP_ADD')
        ex(W,'BLK2',o,'WREG_HL');ex(TF,'BLK1',o,'TFLG_B')
        expect('z flag control','BLK1',8,o,"1'b1")
        if repeat:ex(A,'BLK1',o,'ADD_ALU')
        else:ex(A,'BLK1',o,'ADD_PC')
        end='BLK2'
    else:
        for t,st,v in [(N,'RD1B','sWR1A'),(T,'RD1B','TRAN_MEM'),
                       (A,'RD1A','ADD_ALU'),(AB,'RD1A','ALUB_DE'),(OP,'RD1A','ALUOP_PASS'),
                       (AB,'RD2A','ALUB_DE'),(AA,'RD2A','ALUA_'+direction),
                       (OP,'RD2A','ALUOP_ADD'),(T,'RD2B','TRAN_MEM'),
                       (N,'RD2B','sWR2A'),(W,'RD2B','WREG_DE'),
                       (N,'WR1A','sWR1B'),(DO,'WR1A','DO_LSB'),
                       (AB,'WR1A','ALUB_HL'),(AA,'WR1A','ALUA_'+direction),
                       (OP,'WR1A','ALUOP_ADD'),(W,'WR1B','WREG_HL'),
                       (W,'IF1B','WREG_DE'),(AB,'IF1A','ALUB_DE'),
                       (AA,'IF1A','ALUA_'+direction),(OP,'IF1A','ALUOP_ADD')]:
            ex(t,st,o,v)
        if repeat:
            ex(A,'WR1A',o,'ADD_ALU');ex(AB,'WR1B',o,'ALUB_BC');ex(AA,'WR1B',o,'ALUA_M1')
            ex(OP,'WR1B',o,'ALUOP_ADD');ex(A,'RD2A',o,'ADD_ALU')
            ex(DO,'WR2A',o,'DO_LSB');ex(AA,'WR2A',o,'ALUA_'+direction)
            ex(AB,'WR2A',o,'ALUB_HL');ex(OP,'WR2A',o,'ALUOP_ADD')
            ex(A,'WR2A',o,'ADD_ALU');ex(W,'WR2B',o,'WREG_HL')
            ex(AB,'WR2B',o,'ALUB_BC');ex(AA,'WR2B',o,'ALUA_M1');ex(OP,'WR2B',o,'ALUOP_ADD')
            expect(N,'WR2B',8,o,'(tflg_reg || intr_reg || dmar_reg) ? `sPCA : `sRD2A')
            expect(T,'WR2B',8,o,'(tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_MEM')
        else:ex(A,'WR1A',o,'ADD_PC')
        end='WR1B'
    if repeat:
        expect(N,end,8,o,'(tflg_reg || intr_reg || dmar_reg) ? `sPCA : `sRD2A')
        expect(T,end,8,o,'(tflg_reg || intr_reg || dmar_reg) ? `TRAN_IDL : `TRAN_MEM')
        ex(N,'PCA',o,'sPCO');ex(A,'PCA',o,'ADD_ALU');ex(AB,'PCA',o,'ALUB_PC')
        expect(AA,'PCA',8,o,'(tflg_reg) ? `ALUA_ZER : `ALUA_M2')
        ex(PC,'PCO',o,'PC_LD');ex(T,'PCO',o,'TRAN_IF')
    else:
        ex(N,end,o,'sIF1A');ex(T,end,o,'TRAN_IF')
    print(f'ED {o:02X}: existing memory, count, writeback, flag, repeat controls PASS')
# BLK1/2 plain case blocks cannot be parsed by check_e7.decode.
assert re.search(r"`BLK1: begin\s*alua_sel = \(inst_reg\[3\]\) \? `ALUA_M1 : `ALUA_ONE;",s)
assert re.search(r"`BLK2: begin\s*alua_sel = \(inst_reg\[4\]\) \? `ALUA_M1 : `ALUA_ONE;",s)
for token in [
    "wire block24 = native_ctrl && page_reg == `ED_PAGE &&",
    "op_block <= ((data_in & 8'he6) == 8'ha0);",
    "block_bc_last = (bc_long == 24'd1)",
    "block_bc_wr = block_count_cycle && ld_regf",
    "block_de_wr = block24 && !inst_reg[0] && ld_regf",
    "block_hl_wr = block24 && ld_regf",
    "rr_step_dec = inst_reg[3] || (block24 && alub_reg[`AB_BC])",
    "(alub_reg[`AB_BC] && !(|bc_reg_out))",
    "block_step_bank = (aluop_reg == `ALUOP_ADD && block_wrap) ?",
    "rr_step_adjusted : rr_step_upper;",
    "upper_step_adjust = block24 ?",
    "wr_addr[`WR_DD] && wr_addr[`WR_EE]",
    "stack_ex_upper_wr || lea_wr || block_step_wr;",
    "tflg_nxt = block_count_cycle ? block_bc_last : alu_zero;",
    "alu_ovflo = block_count_cycle ? !block_bc_last : !zero_nxt;",
    "block_addr24 = block24 && addsel_reg[`AD_ALU]",
    "({8{bank_take[13]}} & block_step_bank)",
    "block_pc_target = block24 && inst_reg[4] && state_reg == `sPCO;",
    "((alua_reg == `ALUA_M2) && !(|pc_reg[15:1]))",
    "pc_reg <= {block_pc_target ? block_pc_bank :",
    "block_pc_target, block_addr24, ind_rr_first, ind_rr_second",
]:
    assert token in s,token
active={(p,o) for p in range(16) for o in range(256) if p==8 and o&0xe6==0xa0}
assert active=={(8,o) for o in ops}
print('8 exact ED opcodes among 4096 page/opcode pairs; native mode guard PASS')
# Model each step with the RTL split-byte equation, compare against full
# 24-bit arithmetic; includes wrap all the way from 000000 to FFFFFF.
mask=0xffffff
def step24(v,dec):
    lo=v&65535;hi=v>>16
    wrap=lo==0 if dec else lo==65535
    step=-1 if dec else 1
    return (((hi+step*wrap)&255)<<16)|((lo+step)&65535)
rng=random.Random(0xe11)
for o in ops:
    dec=bool(o&8);compare=bool(o&1);repeat=bool(o&16)
    for k in range(1024):
        a=rng.randrange(1<<24);b=rng.randrange(1<<24)
        if k<128:
            a=((k&31)<<16)|((0xfffc+(k>>3))&65535)
            b=((255-(k&31))<<16)|((0xfffc+(k%8))&65535)
        count=rng.choice([0,1,2,3,4,0x10000,0x10001,0xffffff])
        v=rng.randrange(256);acc=rng.choice([v,(v+1)&255])
        # Model one byte-cycle: old HL read; old DE write; split
        # register commit; repeat only if count nonzero and no match.
        a2=step24(a,dec);c2=step24(count,True)
        b2=b if compare else step24(b,dec)
        done=(count==1) or (compare and acc==v)
        assert a2==(a+(-1 if dec else 1))&mask
        assert c2==(count-1)&mask
        assert b2==(b if compare else (b+(-1 if dec else 1))&mask)
        assert (not done and repeat)==(repeat and c2!=0 and (not compare or acc!=v))
        assert (count!=1)==(c2!=0)
        # Source/destination addresses for the following cycle use
        # the same full address as the register commit, not old banks.
        assert a2>>16==((a+(-1 if dec else 1))&mask)>>16
        if not compare:assert b2>>16==((b+(-1 if dec else 1))&mask)>>16
print('8192 independent single/repeat block-byte cases PASS')
# The critical high-BC case: low word reaches zero but BCU is nonzero.
# Full forward/reverse run with count=010001 must execute 65537 bytes.
for dec in (False,True):
    a,b,c=0x01ffff,0x03ffff,0x010001
    n=0
    while True:
        done=c==1
        a=step24(a,dec);b=step24(b,dec);c=step24(c,True);n+=1
        if done:break
    assert n==65537 and c==0
    delta=-n if dec else n
    assert a==(0x01ffff+delta)&mask and b==(0x03ffff+delta)&mask
# CPIR/CPDR must still stop on a match while a high count remains.
for dec in (False,True):
    a=0x020000;c=0x010001
    for i in range(2):
        match=i==1;done=c==1 or match
        a=step24(a,dec);c=step24(c,True)
        assert done==match
    assert c==0xffff
print('LDIR/LDDR 65537-byte counts, CPIR/CPDR early match with high BC PASS')
for hi in (0,1,127,255):
    for lo in (0,1,2,3,0xfffe,0xffff):
        for rewind in (False,True):
            bank=(hi-int(rewind and lo<2))&255
            actual=(bank<<16)|((lo-2*rewind)&65535)
            assert actual==(((hi<<16)|lo)-2*rewind)&mask
print('Repeat completion/PC-2 target bank equations PASS')
