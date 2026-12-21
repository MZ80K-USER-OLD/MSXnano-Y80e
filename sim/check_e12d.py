#!/usr/bin/env python3
"""Check shared upper arithmetic against e12c equations and actual decode tables.
Two-state model, not RTL simulation or synthesis."""
from pathlib import Path
import re, hashlib
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
exec('def decode'+(root/'sim/check_e7.py').read_text().split('def decode',1)[1].split('\ndef expect',1)[0])
AA='alu a input control'; AB='alu b input control'; OP='alu operation control'
def require(title,state,p,o,value):
    got=decode(title,state,o,p)
    assert got=='`'+value,(title,state,p,hex(o),got,value)
for token in ("if (alua_reg[`AA_M1])  alua_in_1  = 24'hffffff;",
              '{1\'b0, rr_math_a} +',
              "{1'b0, (rr_step_upper ^ {8{rr_math_sub}})}",
              "rr_math_c1 = rr_math_c0 + 9'd1",
              'rr_math_result = (carry16 ^ rr_math_sub) ? rr_math_c1 : rr_math_c0',
              '((block_wrap ^ alua_reg[`AA_M1]) ? rr_math_c1[7:0] : rr_math_c0[7:0])',
              'upper_arith_data = block24 ? block_step_bank : rr_math_result[7:0]',
              '({8{upper_src_arith}} & upper_arith_data)'):
    assert token in s,token
for removed in ('wire rr_step_dec','wire [7:0] rr_step_adjusted','wire upper_step_adjust','wire [7:0] upper_step_data','wire upper_src_math','wire upper_src_step'):
    assert removed not in s,removed
# All regular rr INC/DEC (including SP, whose actual write path is retained).
n=0
for p,r,o in [(0,'BC',3),(0,'DE',0x13),(0,'HL',0x23),(0,'SP',0x33),(4,'IX',0x23),(5,'IY',0x23)]:
    for dec in (0,1):
        op=o+8*dec; st='DEC1' if p==0 else 'DEC2'
        require(AA,st,p,op,'ALUA_M1' if dec else 'ALUA_ONE')
        require(AB,st,p,op,'ALUB_'+r)
        require(OP,st,p,op,'ALUOP_ADD')
        n+=1
# ADD/ADC/SBC A selects a register pair, never AA_M1.
for p in (0,4,5,8):
    for r in range(4):
        for sub in ((0,1) if p==8 else (0,)):
            o=(0x42 if sub else 0x4a)+16*r if p==8 else 9+16*r
            st='DEC1' if p==0 else 'DEC2'
            require(AA,st,p,o,'ALUA_'+({0:'HL',4:'IX',5:'IY',8:'HL'}[p]))
            require(OP,st,p,o,'ALUOP_'+('SBC' if sub else 'ADC' if p==8 else 'ADD'))
            n+=1
# Block producers for actual register writes and address-bank uses.
for o in (0xa0,0xa1,0xa8,0xa9,0xb0,0xb1,0xb8,0xb9):
    direction='M1' if o&8 else 'ONE'
    producers=[('ADR2','BC','M1')]
    if o&1:
        # BLK1 is a plain ternary, previously checked by check_e11.
        assert re.search(r"`BLK1: begin\s*alua_sel = \(inst_reg\[3\]\) \? `ALUA_M1 : `ALUA_ONE;",s)
        require(AB,'BLK1',8,o,'ALUB_HL')
        require(OP,'BLK1',8,o,'ALUOP_ADD')
        n+=1
    else:
        producers += [('WR1A','HL',direction),('IF1A','DE',direction)]
        if o&16:
            producers += [('RD2A','DE',direction),('WR2A','HL',direction),('WR1B','BC','M1'),('WR2B','BC','M1')]
        require(OP,'RD1A',8,o,'ALUOP_PASS')
    require(OP,'DEC2',8,o,'ALUOP_PASS')
    for st,r,a in producers:
        require(AA,st,8,o,'ALUA_'+a)
        require(AB,st,8,o,'ALUB_'+r)
        require(OP,st,8,o,'ALUOP_ADD')
        n+=1
print(f'{n} arithmetic producer decode cases: same registered ALUA/ALUB/ALUOP PASS')
# Verify same lower ALUMATH implementation and microcode.
assert hashlib.sha256(s.split('module datapath (',1)[0].encode()).hexdigest()=='f8523a0e7a92b224e7a8af2d7d4b4963aedd67c381c6032fe699250e9ff6cd69'
module=s.split('module alu_math (',1)[1].split('endmodule',1)[0]
assert hashlib.sha256(module.encode()).hexdigest()=='2f9f28dff3650fb41c09fa691f36e580bef9a2888f62f4f326df2af862818f51'
print('Legacy ALUMATH and CONTROL unchanged PASS')
# All high-byte and low-carry combinations, including DEC no-borrow handling.
for dec in (0,1):
    for upper in range(256):
        for carry in (0,1):
            c0=upper+(255 if dec else 0)
            c1=c0+1
            actual=(c1 if carry else c0)&255
            old=(upper+(-1 if dec else 1)*int(carry^dec))&255
            assert actual==old
        for boundary in (0,1):
            c0=upper+(255 if dec else 0); c1=c0+1
            actual=(c1 if boundary^dec else c0)&255
            old=(upper+(-1 if dec else 1)*boundary)&255
            assert actual==old
print('2048 upper step/carry and block boundary cases PASS')
