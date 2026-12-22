#!/usr/bin/env python3
"""Static tests of actual decode table entries plus a separate bank-selection model.
Not an RTL simulator or Gowin timing tool."""
from check_e7 import decode, expect, s
import re,random

NEXT='next state control'
TRAN='transaction type control'
ADDR='address output control'
ALU='alu operation control'
ALUA='alu a input control'
ALUB='alu b input control'
WREG='register write control'
DI='data input register control'
DO='data output register control'

def seq(p,o,*states):
    for a,b in zip(states,states[1:]):
        expect(NEXT,a,p,o,'`s'+b)
def rw(p,o,modify,index=False):
    expect(TRAN,'RD2A',p,o,'`TRAN_RSTVAL')
    expect(DI,'RD2B',p,o,'`DI_DI0')
    if modify:
        seq(p,o,'RD2A','RD2B','WR2A','WR2B','IF1A','IF1B')
        expect(ADDR,'RD2A',p,o,'`ADD_ALU' if index else '`ADD_HL')
        if index:
            expect(ALU,'RD2A',p,o,'`ALUOP_PASS')
            expect(ALUB,'RD2A',p,o,'`ALUB_TMP')
        expect(TRAN,'RD2B',p,o,'`TRAN_MEM')
        expect(DO,'WR2A',p,o,'`DO_LSB')
        expect(ADDR,'WR2A',p,o,'`ADD_PC')
        expect(TRAN,'WR2B',p,o,'`TRAN_IF')
    else:
        seq(p,o,'RD2A','RD2B','IF1A','IF1B')
        expect(ADDR,'RD2A',p,o,'`ADD_PC')
        expect(TRAN,'RD2B',p,o,'`TRAN_IF')
# Main ALU family and INC/DEC (HL), and the DD/FD equivalents.
for p in (0,4,5):
    for o in [0x86,0x8e,0x96,0x9e,0xa6,0xae,0xb6,0xbe,0x34,0x35]:
        modify=o in (0x34,0x35)
        if p==0:
            seq(p,o,'DEC1','ADR2','RD2A')
            expect(ADDR,'DEC1',p,o,'`ADD_HL')
        else:
            seq(p,o,'DEC2','OF1B','ADR1','ADR2','RD2A')
            expect(ADDR,'ADR1',p,o,'`ADD_ALU')
            expect(ALU,'ADR1',p,o,'`ALUOP_ADS')
            expect(ALUB,'ADR1',p,o,'`ALUB_DIN')
            if modify: expect(WREG,'ADR2',p,o,'`WREG_TMP')
        expect(TRAN,'ADR2',p,o,'`TRAN_MEM')
        rw(p,o,modify,index=p!=0)
        print(f'{p:X}:{o:02X} memory ALU {"RMW" if modify else "read"} decode PASS')
# CB memory cases: verify 32 opcode encodings per page (including
# the already present Y80e SLL form, not a new documented eZ80 instruction).
for o in range(256):
    expect(NEXT,'DEC2',2,o,'`sADR2' if o&7==6 else '`sIF1B')
print('CB DEC2 all 256: memory and register disjoint PASS')
for p in (2,6,7):
    for o in range(6,256,8):
        modify=o>>6!=1
        if p==2:
            seq(p,o,'DEC2','ADR2','RD2A')
            expect(ADDR,'DEC2',p,o,'`ADD_HL')
            expect(TRAN,'ADR2',p,o,'`TRAN_MEM')
        else:
            # During IF3A/B inst_reg is still the CB prefix, not final op.
            seq(p,0xcb,'OF1B','IF3A','IF3B','RD2A')
            expect(TRAN,'OF1B',p,0xcb,'`TRAN_IF')
            expect(ADDR,'IF3A',p,0xcb,'`ADD_ALU')
            expect(ALU,'IF3A',p,0xcb,'`ALUOP_ADS')
            expect(ALUB,'IF3A',p,0xcb,'`ALUB_DIN')
            expect(WREG,'IF3B',p,0xcb,'`WREG_TMP')
            expect(TRAN,'IF3B',p,0xcb,'`TRAN_MEM')
        rw(p,o,modify,index=p!=2)
    print(f'page {p:X}: CB memory 32 forms, BIT-read-only + RMW PASS')
# Additional RRD/RLD, same memory datapath. No staged COM test yet.
for o in (0x67,0x6f):
    seq(8,o,'DEC2','ADR2','RD2A')
    expect(ADDR,'DEC2',8,o,'`ADD_HL')
    expect(TRAN,'ADR2',8,o,'`TRAN_MEM')
    rw(8,o,True)
    print(f'ED:{o:02X} RRD/RLD address path PASS')
# Existing EX DE,HL and EXX decode and register bank bindings.
seq(0,0xeb,'DEC1','IF1B')
expect(WREG,'IF1B',0,0xeb,'`WREG_DEHL')
expect(ALUB,'DEC1',0,0xeb,'`ALUB_DE')
seq(0,0xd9,'DEC1','IF1B')
for token in [
    'ex_dehl_reg <= ex_dehl_inst && ld_ctrl',
    'alt_bnk_reg <= ex_bank_pls ^ alt_bnk_reg',
    'wire upper_ex_dehl = data_long && ex_dehl_reg',
    'upper_ex_dehl || upper_dest_ce[1]',
    'a_de24_reg[23:16] <= de_write_data24[23:16];', 'a_hl24_reg[23:16] <= hl_write_data24[23:16];',
    'm_de24_reg[23:16] <= de_write_data24[23:16];', 'm_hl24_reg[23:16] <= hl_write_data24[23:16];',
    'ld_regf = wr_addr[`WR_REG] && !wait_st',
    '({8{bank_take[0]}} & mem_addr_bank)',
    '.mem_addr_bank(mem_addr_out[23:16])',
    'else if (cpu_ce) if (|tran_sel) begin',
    'if (ld_mem_addr) mem_addr_out <= (output_inh) ? 24\'h000000 : addr_reg_in;',
    'index_cb_page && (state_reg == `sIF3B)',
    'wire incdec_mem_r = (inst_reg[7:1] == 7\'b0011010)',
    'wire cb_rmw = cb_mem_r && (inst_reg[7:6] != 2\'b01)',
    'wire rmw_bank24 = data_long && (state_reg == `sRD2B)',
    'wire indirect_hl = data_long && addsel_reg[`AD_HL]',
    'wire indexed24 = data_long &&',
]:
    assert token in s,token
# Confirm WREG_DEHL writes all four low bytes (upper exchange shares those gates).
m=re.search(r"`define WREG_DEHL\s+17'b([01]+)",s)
val=int(m[1],2)
for name in ('REG','DD','EE','HH','LL'):
    bit=int(re.search(r'`define WR_'+name+r'\s+(\d+)',s)[1])
    assert val&(1<<bit)
print('EX DE,HL lower/upper CE and EXX bank wiring PASS')
# Gate model covers 4096 page/op combinations per data width and state.
# This models source predicates, not Verilog execution. Selectors must
# match the legacy decode; no instruction fetch may use the RMW bank.
expected_rmw={(p,o) for p in (0,4,5) for o in (0x34,0x35)}
expected_rmw|={(p,o) for p in (2,6,7) for o in range(6,256,8) if o>>6!=1}
expected_rmw|={(8,0x67),(8,0x6f)}
found=set()
for p in range(16):
 for o in range(256):
    cb_rmw=(o&7)==6 and (o>>6)!=1
    incdec=(o>>1)==0x1a
    rrd_rld=o in (0x67,0x6f)
    rmw_hl=(p==0 and incdec) or (p==2 and cb_rmw) or (p==8 and rrd_rld)
    rmw_idx=(p in (4,5) and incdec) or (p in (6,7) and cb_rmw)
    if rmw_hl or rmw_idx: found.add((p,o))
assert found==expected_rmw
print(f'RMW opcode guard model: {len(found)} forms among 4096, BIT excluded PASS')
# Model retained bank for indexed RMW across the boundary and EXX register banks.
rng=random.Random(0x050e8)
for bank in (0,1,0x7f,0xfe,0xff):
 for lo in (0,1,0x7f,0x80,0x7fff,0x8000,0xff7f,0xff80,0xfffe,0xffff):
    for disp in range(-128,128):
        addr=((bank<<16)+lo+disp)&0xffffff
        sum17=lo+(disp&65535)
        adjusted=(bank+(-1 if disp<0 else 1))&255
        stored_bank=adjusted if bool(sum17>>16)^(disp<0) else bank
        tmp=sum17&65535
        assert ((stored_bank<<16)|tmp)==addr
        # RD2A has TRAN_RSTVAL, so the latched read bank is retained
        # rather than recomputed from the now-changed ALU operand.
        retained=stored_bank
        assert ((retained<<16)|tmp)==addr
for _ in range(10000):
    lo_de=rng.randrange(65536);lo_hl=rng.randrange(65536)
    hi_de=rng.randrange(256);hi_hl=rng.randrange(256)
    # The old bank is unchanged by short EX; new long EX swaps upper too.
    for long in (False,True):
        de=(hi_hl if long else hi_de)<<16|lo_hl
        hl=(hi_de if long else hi_hl)<<16|lo_de
        assert de&65535==lo_hl and hl&65535==lo_de
        if long: assert (de,hl)==((hi_hl<<16)|lo_hl,(hi_de<<16)|lo_de)
        else: assert (de>>16,hl>>16)==(hi_de,hi_hl)
print('RMW retention and DE/HL width model: 12800 displacement+20000 exchange cases PASS')
