#!/usr/bin/env python3
"""Static decoder checks and independent stack-cycle model (not RTL simulation)."""
from check_e7 import decode, expect, s
import random
N='next state control'; T='transaction type control'; A='address output control'
OP='alu operation control'; AA='alu a input control'; AB='alu b input control'
W='register write control'; DI='data input register control'; DO='data output register control'
PC='program counter control'
def ex(t,st,p,o,v):expect(t,st,p,o,'`'+v)
def seq(p,o,*states):
    for a,b in zip(states,states[1:]):ex(N,a,p,o,'s'+b)
pairs=[(0,0xc5,0xc1,'BC','BB'),(0,0xd5,0xd1,'DE','DD'),(0,0xe5,0xe1,'HL','HH'),
       (0,0xf5,0xf1,'AF','AA'),(4,0xe5,0xe1,'IX','IXH'),(5,0xe5,0xe1,'IY','IYH')]
for p,pu,po,reg,high in pairs:
    dec='DEC1' if p==0 else 'DEC2'
    seq(p,pu,dec,'ADR2','WR1A','WR1B','WR2A','WR2B','IF1A','IF1B')
    seq(p,po,dec,'ADR2','RD1A','RD1B','RD2A','RD2B','IF1A','IF1B')
    for t,st,v in [(A,dec,'ADD_ALU'),(OP,dec,'ALUOP_ADD'),(AA,dec,'ALUA_M1'),
                   (AB,dec,'ALUB_SP'),(W,'ADR2','WREG_SP'),(T,'ADR2','TRAN_STK'),
                   (AB,'ADR2','ALUB_'+high),(DO,'WR1A','DO_MSB'),
                   (A,'WR1A','ADD_ALU'),(OP,'WR1A','ALUOP_ADD'),(AA,'WR1A','ALUA_M1'),
                   (AB,'WR1A','ALUB_SP'),(W,'WR1B','WREG_SP'),(T,'WR1B','TRAN_STK'),
                   (AB,'WR1B','ALUB_'+reg),(DO,'WR2A','DO_LSB'),
                   (A,'WR2A','ADD_PC'),(T,'WR2B','TRAN_IF')]:ex(t,st,p,pu,v)
    for t,st,v in [(A,dec,'ADD_SP'),(T,'ADR2','TRAN_STK'),
                   (A,'RD1A','ADD_ALU'),(OP,'RD1A','ALUOP_ADD'),(AA,'RD1A','ALUA_ONE'),
                   (AB,'RD1A','ALUB_SP'),(DI,'RD1B','DI_DI0'),(W,'RD1B','WREG_SP'),
                   (T,'RD1B','TRAN_STK'),(OP,'RD2A','ALUOP_ADD'),(AA,'RD2A','ALUA_ONE'),
                   (AB,'RD2A','ALUB_SP'),(A,'RD2A','ADD_PC'),
                   (DI,'RD2B','DI_DI1'),(W,'RD2B','WREG_SP'),(T,'RD2B','TRAN_IF'),
                   (OP,'IF1A','ALUOP_PASS'),(AB,'IF1A','ALUB_DIN'),
                   (W,'IF1B','WREG_'+reg)]:ex(t,st,p,po,v)
    print(f'{p:X}:{pu:02X}/{po:02X} {reg} PUSH/POP lower-word controls PASS')
for p,reg,high in [(0,'HL','HH'),(4,'IX','IXH'),(5,'IY','IYH')]:
    dec='DEC1' if p==0 else 'DEC2';o=0xe3
    seq(p,o,dec,'ADR2','RD1A','RD1B','RD2A','RD2B','WR1A','WR1B','WR2A','WR2B','IF1A','IF1B')
    for t,st,v in [(A,dec,'ADD_SP'),(T,'ADR2','TRAN_MEM'),
                   (A,'RD1A','ADD_ALU'),(OP,'RD1A','ALUOP_ADD'),(AA,'RD1A','ALUA_ONE'),
                   (AB,'RD1A','ALUB_SP'),(T,'RD1B','TRAN_MEM'),(DI,'RD1B','DI_DI0'),
                   (A,'RD2A','ADD_ALU'),(OP,'RD2A','ALUOP_PASS'),(AB,'RD2A','ALUB_SP'),
                   (T,'RD2B','TRAN_STK'),(DI,'RD2B','DI_DI1'),(AB,'RD2B','ALUB_'+reg),
                   (DO,'WR1A','DO_LSB'),(A,'WR1A','ADD_ALU'),(OP,'WR1A','ALUOP_ADD'),
                   (AA,'WR1A','ALUA_ONE'),(AB,'WR1A','ALUB_SP'),(T,'WR1B','TRAN_STK'),
                   (AB,'WR1B','ALUB_'+high),(DO,'WR2A','DO_MSB'),
                   (A,'WR2A','ADD_PC'),(T,'WR2B','TRAN_IF'),(AB,'IF1A','ALUB_DIN'),
                   (W,'IF1B','WREG_'+reg)]:ex(t,st,p,o,v)
    for st in ('ADR2','RD1B','RD2B','WR1B','WR2B'):ex(W,st,p,o,'WREG_NUL')
    ex(AB,dec,p,0xf9,'ALUB_'+reg);ex(W,'IF1B',p,0xf9,'WREG_SP')
    print(f'{p:X}:E3/F9 EX (SP),{reg} and LD SP,{reg} controls PASS')
seq(0,0x31,'DEC1','OF1B','OF2A','OF2B','IF1A','IF1B')
ex(W,'IF1B',0,0x31,'WREG_SP')
ex(AB,'IF1A',0,0x31,'ALUB_DIN')
for o in (0x33,0x3b):
    seq(0,o,'DEC1','IF1B');ex(OP,'DEC1',0,o,'ALUOP_ADD');ex(AB,'DEC1',0,o,'ALUB_SP')
    ex(AA,'DEC1',0,o,'ALUA_ONE' if o==0x33 else 'ALUA_M1');ex(W,'IF1B',0,o,'WREG_SP')
for p,dst,o,kind in ((0,'HL',0x39,'ADD'),(4,'IX',0x39,'ADD'),(5,'IY',0x39,'ADD'),
                     (8,'HL',0x72,'SBC'),(8,'HL',0x7a,'ADC')):
    dec='DEC1' if p==0 else 'DEC2'
    ex(OP,dec,p,o,'ALUOP_'+kind);ex(AB,dec,p,o,'ALUB_SP')
    ex(AA,dec,p,o,'ALUA_'+dst);ex(W,'IF1B',p,o,'WREG_'+dst)
for o,read in ((0x73,False),(0x7b,True)):
    a='RD' if read else 'WR'
    seq(8,o,'DEC2','OF1B','OF2A','OF2B','ADR1','ADR2',a+'1A',a+'1B',a+'2A',a+'2B','IF1A','IF1B')
    ex(A,'ADR1',8,o,'ADD_ALU');ex(AB,'ADR1',8,o,'ALUB_DIN')
    ex(W,'ADR2',8,o,'WREG_TMP');ex(T,'ADR2',8,o,'TRAN_MEM')
    ex(A,a+'1A',8,o,'ADD_ALU');ex(AA,a+'1A',8,o,'ALUA_ONE')
    ex(AB,a+'1A',8,o,'ALUB_TMP');ex(T,a+'1B',8,o,'TRAN_MEM')
    if read:
        ex(DI,'RD1B',8,o,'DI_DI0');ex(DI,'RD2B',8,o,'DI_DI1');ex(W,'IF1B',8,o,'WREG_SP')
    else:
        ex(AB,'ADR2',8,o,'ALUB_SP');ex(AB,'WR1B',8,o,'ALUB_SP')
        ex(DO,'WR1A',8,o,'DO_LSB');ex(DO,'WR2A',8,o,'DO_MSB')
print('LD SP,nn; INC/DEC SP; ADD/ADC/SBC with SP; absolute ED73/7B controls PASS')
# Check RTL hooks so the model does not accidentally test a stale patch.
for token in [
    'wire [15:0] sp_active = data_long ? spl_reg[15:0] : sp_reg;',
    '.sp_reg({spl_reg[23:16], sp_active})', '? sp_active  :',
    'if (ld_sp) begin', 'end else sp_reg <= data_bus;',
    'spl_reg[15:0] <= data_bus;',
    'spl_reg[23:16] <= spl_low_wrap_dec ? spl_dec_bank : spl_reg[23:16];',
    'spl_reg[23:16] <= spl_low_wrap_inc ? spl_inc_bank : spl_reg[23:16];',
    'spl_reg[23:16] <= rr_step_upper;',
    'if ((upper_imm_wr && imm_sp_opcode) || (upper_mem_wr && abs_sp_opcode))',
    'spl_reg[23:16] <= data_in;',
    'stack_loop = !stack_third &&', 'if (stack_loop) stack_third <= 1\'b1;',
    'stack_push && state_reg == `sWR1B',
    '((stack_pop || stack_ex) && state_reg == `sRD2B)',
    'stack_ex && state_reg == `sWR2B',
    'stack_push && !stack_third && state_reg == `sWR1A',
    'stack_ex && stack_third && state_reg == `sWR2A',
    '!stack_read_upper) din1_reg <= data_in;',
    'stack_pop && !ctrl_ret && !stack_af && stack_read_upper && ld_ctrl',
    '(stack_ex || ctrl_ret) && stack_read_upper) stack_ex_upper <= data_in;',
    'stack_ex && state_reg == `sIF1B && ld_regf',
    '({8{upper_src_ex}} & stack_ex_upper)',
    "(abs_sp_opcode || (imm_sp_opcode && ld_imm24)) ? 3'd5 :",
    "stack_af ? 3'd6 :",
    '(stack_pop && stack_loop) ? {stack_addr_bank, adda_out}',
    'stack_plus2_addr ? {stack_addr_bank, stack_plus2}',
    '(abs_rr_loop || stack_loop) ? `PC_NUL : pc_sel_raw',
    '(abs_rr_loop || stack_loop) ? `TRAN_MEM : tran_sel_raw',
    '((abs_rr_loop || stack_loop) && state_reg == `sRD2B)',
    'stack_loop ? ((state_reg == `sWR1B) ? `sWR1A :',
    'if (alub_reg[`AB_SP])  alub_mux_7  = sp_reg;',
    "({8{rr_transfer_sel[5]}} & spl_reg[23:16])",
]:
    assert token in s,token
assert s.count("op_ldimm_main <= (data_in == 8'h01 || data_in == 8'h11 || data_in == 8'h21 || data_in == 8'h31);")==1
assert "imm3_kind(imm3_kind)" in s and "page_reg == `MAIN_PG && op_ldimm_main" in s
assert s.count("spl_reg <= 24'h000000;")==1
# Check long opcode guard exhaustively; short never adds a cycle.
found=set();expected={(p,o) for p,pu,po,_,_ in pairs for o in (pu,po)}|{(p,0xe3) for p in (0,4,5)}
for p in range(16):
 for o in range(256):
    push=p in (0,4,5) and ((p==0 and (o&0xcf)==0xc5) or (p!=0 and o==0xe5))
    pop=p in (0,4,5) and ((p==0 and (o&0xcf)==0xc1) or (p!=0 and o==0xe1))
    exchange=p in (0,4,5) and o==0xe3
    assert int(push)+int(pop)+int(exchange)<=1
    if push or pop or exchange:found.add((p,o))
assert found==expected
print(f'Stack loop opcode guard: {len(found)} forms among 4096 PASS')
# Address/pointer model using same split equations and actual state transitions.
# Independently compare to full 16/24-bit pointer arithmetic and byte order.
def step(p,delta,long):
    word=p&0xffff;bank=p>>16
    carry=(word+(delta&0xffff))>>16
    low=(word+delta)&0xffff
    if not long:return low
    if delta==1 and carry:bank=(bank+1)&255
    if delta==-1 and not carry:bank=(bank-1)&255
    return bank<<16|low
def address(p,n,long):
    low=p&0xffff;bank=p>>16
    if long:
        if n==-1 and low==0:bank=(bank-1)&255
        if (n==1 and low==65535) or (n==2 and low>=65534):bank=(bank+1)&255
    else:bank=0
    return bank<<16|((low+n)&65535)
cases=0;rng=random.Random(0x050e9)
# Cache table entries: actual legacy decode table, not manually assumed next state.
states=('DEC1','DEC2','ADR2','WR1A','WR1B','WR2A','WR2B','RD1A','RD1B','RD2A','RD2B','IF1A','IF1B')
table={(p,o,st):decode(N,st,o,p)[2:] for p,o in found for st in states}
for p,o in sorted(found):
    kind='ex' if o==0xe3 else 'push' if o&4 else 'pop'
    for long in (False,True):
        for ptr in [0,1,2,0xfffd,0xfffe,0xffff,0x10000,0x10001,0x1ffff,0xfffffe,0xffffff]+[rng.randrange(1<<24) for _ in range(48)]:
            mask=0xffffff if long else 0xffff;ptr&=mask
            n=3 if long else 2;cur=ptr;third=False;st='DEC1' if p==0 else 'DEC2'
            trace=[];value=0x0080a5 if o in (0xf5,0xf1) else 0x9180a5
            src=[value>>(8*i)&255 for i in range(3)]
            while st!='IF1B':
                loop=long and not third and ((kind=='push' and st=='WR1B') or (kind in ('pop','ex') and st=='RD2B') or (kind=='ex' and st=='WR2B'))
                if kind=='push':
                    if st in ('ADR2','WR1B'):
                        trace.append(('W',address(cur,-1,long),src[2 if long and st=='ADR2' else 1 if loop or (not long and st=='ADR2') else 0]))
                        cur=step(cur,-1,long)
                elif kind=='pop':
                    if st=='ADR2':trace.append(('R',address(cur,0,long),None))
                    if st=='RD1B' or (st=='RD2B' and loop):trace.append(('R',address(cur,1,long),None))
                    if st in ('RD1B','RD2B'):cur=step(cur,1,long)
                else:
                    if st=='ADR2':trace.append(('R',address(cur,0,long),None))
                    if st=='RD1B':trace.append(('R',address(cur,1,long),None))
                    if st=='RD2B':
                        trace.append(('R',address(cur,2,long),None) if loop else ('W',address(cur,0,long),src[0]))
                    if st=='WR1B':trace.append(('W',address(cur,1,long),src[1]))
                    if st=='WR2B' and loop:trace.append(('W',address(cur,2,long),src[2]))
                nxt=({'WR1B':'WR1A','RD2B':'RD2A','WR2B':'WR2A'}[st] if loop else table[p,o,st])
                if loop:third=True
                elif third and st in ('WR1B','RD2B','WR2B'):third=False
                st=nxt
            if kind=='push':
                wanted=[('W',(ptr-i)&mask,src[n-i]) for i in range(1,n+1)];final=(ptr-n)&mask
            elif kind=='pop':
                wanted=[('R',(ptr+i)&mask,None) for i in range(n)];final=(ptr+n)&mask
            else:
                wanted=[('R',(ptr+i)&mask,None) for i in range(n)]+[('W',(ptr+i)&mask,src[i]) for i in range(n)];final=ptr
            assert trace==wanted and cur==final and not third,(p,o,long,hex(ptr),trace,wanted,hex(cur),hex(final))
            cases+=1
print(f'{cases} stack transaction/address/byte-order cases (including AF dummy, 64KB/16MB wrap, short forms) PASS')
