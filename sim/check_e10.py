#!/usr/bin/env python3
"""Actual decode-table checks plus independent native control-transfer cycle model.
Not an RTL simulator, compiler, or a timing report."""
from check_e7 import decode, expect, s
import random,re
N='next state control'; T='transaction type control'; A='address output control'
OP='alu operation control'; AA='alu a input control'; AB='alu b input control'
W='register write control'; DI='data input register control'; DO='data output register control'
PC='program counter control'
def ex(t,st,p,o,v):expect(t,st,p,o,'`'+v)
def raw(t,st,p,o,flags):
    v=decode(t,st,o,p)
    if '?' not in v:return v
    cond,a,b=re.split(r'\?|:',v,maxsplit=2)
    cond=cond.strip().strip('()').strip()
    neg=cond.startswith('!')
    if neg:cond=cond[1:].strip()
    assert cond in flags,(t,st,o,v)
    return (a if flags[cond]^neg else b).strip()
def ev(t,st,p,o,flags,val):assert raw(t,st,p,o,flags)=='`'+val,(t,st,p,o,flags,val,raw(t,st,p,o,flags))
def flags_for(cc,taken):
    name=('zero_bit','carry_bit','par_bit','sign_bit')[cc//2]
    return {name:bool(taken)==bool(cc&1)}
jps=[0xc3]+[0xc2+8*i for i in range(8)]
calls=[0xcd]+[0xc4+8*i for i in range(8)]
rets=[0xc9]+[0xc0+8*i for i in range(8)]
rsts=[0xc7+8*i for i in range(8)]
for o in jps+calls:
    call=o in calls
    unconditional=o in (0xc3,0xcd)
    for t,st,v in [(N,'DEC1','sOF1B'),(N,'OF1B','sOF2A'),(N,'OF2A','sOF2B'),
                   (DI,'OF1B','DI_DI10'),(DI,'OF2B','DI_DI1'),(PC,'OF2A','PC_LD'),
                   (PC,'OF2B','PC_NUL'),(T,'OF1B','TRAN_IF')]:ex(t,st,0,o,v)
    for taken in (True,) if unconditional else (True,False):
        f=flags_for((o>>3)&7,taken)
        ev(N,'OF2B',0,o,f,'sWR1A' if call and taken else 'sPCA' if taken else 'sIF1A')
        ev(T,'OF2B',0,o,f,'TRAN_STK' if call and taken else 'TRAN_IDL' if taken else 'TRAN_IF')
        ev(A,'OF2A',0,o,f,'ADD_ALU' if call and taken else 'ADD_PC')
        ev(W,'OF2B',0,o,f,'WREG_SP' if call and taken else 'WREG_NUL')
        if call and taken:
            ev(AB,'OF2B',0,o,f,'ALUB_PCH')
            ex(AA,'OF2A',0,o,'ALUA_M1');ex(AB,'OF2A',0,o,'ALUB_SP')
        # The second OF2A/OF2B retains the raw path; first OF2A/OF2B
        # must prepare ADD_PC, TRAN_IF, no WREG_SP regardless of flags.
    print(f'{o:02X} 3-byte immediate raw continuation PASS')
for o in calls+rsts:
    for t,st,v in [(N,'WR1A','sWR1B'),(N,'WR1B','sWR2A'),(N,'WR2A','sWR2B'),
                   (N,'WR2B','sIF1A'),(A,'WR1A','ADD_ALU'),(OP,'WR1A','ALUOP_ADD'),
                   (AA,'WR1A','ALUA_M1'),(AB,'WR1A','ALUB_SP'),(W,'WR1B','WREG_SP'),
                   (DO,'WR1A','DO_MSB'),(AB,'WR1B','ALUB_PC'),
                   (DO,'WR2A','DO_LSB'),(A,'WR2A','ADD_ALU'),(PC,'WR2B','PC_LD'),
                   (T,'WR2B','TRAN_IF')]:ex(t,st,0,o,v)
    if o in rsts:
        ex(N,'DEC1',0,o,'sADR2');ex(N,'ADR2',0,o,'sWR1A')
        ex(A,'DEC1',0,o,'ADD_ALU');ex(W,'ADR2',0,o,'WREG_SP')
        ex(AB,'ADR2',0,o,'ALUB_PCH');ex(AA,'WR2A',0,o,'ALUA_RST')
    else:ex(AB,'WR2A',0,o,'ALUB_DIN')
for o in rets:
    for t,st,v in [(N,'ADR2','sRD1A'),(N,'RD1A','sRD1B'),(N,'RD1B','sRD2A'),
                   (N,'RD2A','sRD2B'),(N,'RD2B','sPCA'),(N,'PCA','sPCO'),
                   (A,'RD1A','ADD_ALU'),(OP,'RD1A','ALUOP_ADD'),(OP,'RD2A','ALUOP_ADD'),
                   (AA,'RD1A','ALUA_ONE'),(AA,'RD2A','ALUA_ONE'),
                   (AB,'RD1A','ALUB_SP'),(AB,'RD2A','ALUB_SP'),
                   (W,'RD1B','WREG_SP'),(W,'RD2B','WREG_SP'),
                   (DI,'RD1B','DI_DI0'),(DI,'RD2B','DI_DI1'),
                   (AB,'RD2B','ALUB_DIN'),(PC,'PCA','PC_LD')]:ex(t,st,0,o,v)
    for taken in (True,) if o==0xc9 else (True,False):
        f=flags_for((o>>3)&7,taken)
        ev(N,'DEC1',0,o,f,'sADR2' if taken else 'sIF1B')
        ev(A,'DEC1',0,o,f,'ADD_SP' if taken else 'ADD_PC')
for p,r in ((0,'HL'),(4,'IX'),(5,'IY')):
    dec='DEC1' if p==0 else 'DEC2'
    ex(N,dec,p,0xe9,'sPCO');ex(A,dec,p,0xe9,'ADD_ALU')
    ex(AB,dec,p,0xe9,'ALUB_'+r);ex(PC,'PCO',p,0xe9,'PC_LD')
    ex(T,'PCO',p,0xe9,'TRAN_IF')
for o in (0x10,0x18,0x20,0x28,0x30,0x38):
    for taken in (True,False) if o!=0x18 else (True,):
        f={'tflg_reg':not taken} if o==0x10 else flags_for((o-0x20)//8,taken)
        if o==0x10:
            ex(N,'OF1B',0,o,'sPCA')
            ev(PC,'PCA',0,o,f,'PC_LD' if taken else 'PC_NUL')
            ex(W,'OF1B',0,o,'WREG_BB')
        else:
            ev(N,'OF1B',0,o,f,'sPCA' if taken else 'sIF1A')
        f2=f if o!=0x10 else {}
        if taken or o==0x10:
            ev(OP,'OF1B',0,o,f2,'ALUOP_ADS')
            ev(AA,'OF1B',0,o,f2,'ALUA_PC')
            ev(AB,'OF1B',0,o,f2,'ALUB_DIN')
print('All 9 CALL, 9 RET, 8 RST, JP register, JR and DJNZ lower-word controls PASS')
for token in [
    'wire native_ctrl = adl_mode && !prefix_valid;',
    '((jp_abs || ctrl_call) && imm_long)',
    '(jp_extra && ctrl_call) ? `WREG_NUL : wr_addr_raw',
    '(jp_extra || (ctrl_call && !jp_third &&',
    '(ctrl_call && jp_third && state_reg == `sOF2B &&',
    '(ctrl_call || ctrl_rst)) ? `ALUB_PCH : alub_sel_raw;',
    '(ctrl_push && !stack_third && state_reg == `sWR1A) ?',
    'pc_reg[23:16] :',
    '(stack_ex || ctrl_ret) && stack_read_upper',
    'stack_pop && !ctrl_ret && !stack_af',
    '(ctrl_ret && state_reg == `sPCA) ? stack_ex_upper',
    'ctrl_target ? ctrl_target_bank :',
    "ctrl_rst ? 8'h00 : jp_upper",
    '(ctrl_indirect && state_reg == `sPCO) ? ctrl_indirect_bank',
    '(ctrl_rel && state_reg == `sPCA) ? pc_rel_bank',
    'wire [8:0] pc_rel_low_sum = {1\'b0, pc_reg[7:0]} + {1\'b0, din0_reg};',
    '(!(\u007cpc_reg[15:8]) && !pc_rel_low_sum[8])',
    '((&pc_reg[15:8]) && pc_rel_low_sum[8])',
]:
    assert token in s,token
# Independent cycle model. Send one byte per launch, and SP changes only
# in the final OF2B (or ADR2), then each WR1B; RET reads the inverse order.
mask=0xffffff
rng=random.Random(0xe10)
for k in range(20000):
    sp=rng.randrange(1<<24); pc=rng.randrange(1<<24)
    if k<2048:sp=((k//8)&255)<<16 | (0xfffc+(k%8))&0xffff
    for kind in ('call','rst'):
        out=[];p=sp
        for i in (2,1,0):
            lo=p&65535;hi=p>>16
            bank=(hi-int(lo==0))&255
            a=(bank<<16)|((lo-1)&65535)
            p=a;out.append((a,(pc>>(8*i))&255))
        assert p==(sp-3)&mask and [a for a,d in out]==[(sp-i)&mask for i in (1,2,3)]
        assert bytes(d for a,d in out[::-1])==pc.to_bytes(3,'little')
        mem=dict(out); got=0
        for i in range(3):
            got|=mem[p]<<(i*8)
            lo=p&65535;hi=p>>16
            p=(((hi+int(lo==65535))&255)<<16)|((lo+1)&65535)
        assert got==pc and p==sp
print('40,000 independently modeled CALL/RST+RET stack frames PASS')
# Exhaustive 65536 low-word positions x signed byte, only boundary banks
# change; arithmetic of the selected bank is modulo 256.
cross=0
for lo in range(65536):
    for d in range(256):
        sign=d>>7;carry=((lo&255)+d)>>8
        wrap=((lo>>8)==0 and not carry) if sign else ((lo>>8)==255 and carry)
        off=d-256 if sign else d
        delta=(lo+off)//65536
        assert delta==((-1 if sign else 1) if wrap else 0)
        cross+=int(wrap)
print(f'16,777,216 signed relative-address crossings PASS ({cross} wraps)')
