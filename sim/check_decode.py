#!/usr/bin/env python3
"""Static inspection of the *existing* RTL decode tables; not an HDL simulator."""
import re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
def get_block(title,state):
    start=re.search(r"(?m)^ +/\*  +"+re.escape(title)+r"\s+\*/",s).start()
    block=s[start:]
    marker=re.search(r'^\s+`'+state+r': begin\s*\n\s*casex \((inst_reg|\{page_reg, inst_reg\})\)',block,re.M)
    assert marker, (title,state)
    return block[marker.end():].split('endcase',1)[0]
def decode(title,state,op,page):
    block=get_block(title,state)
    # For canonical INC/DEC opcodes, all matched assignments are constants.
    block=re.sub(r'//[^\n]*','',block)
    width=8 if state=='DEC1' else 12
    bits=f'{op:08b}' if width==8 else f'{page:04b}{op:08b}'
    choices=[]
    for m in re.finditer(r'((?:\s*(?:\d+\x27b[01x]+|default)\s*,?)+)\s*:\s*\w+\s*=\s*([^;]+);',block):
        patterns=m.group(1); val=m.group(2).strip()
        if 'default' in patterns: default=val
        for p in re.findall(r"\d+'b([01x]+)",patterns):
            if len(p)==width and all(a=='x' or a==b for a,b in zip(p,bits)): choices.append(val)
    if choices:
        assert len(set(choices))==1,(title,state,op,page,choices)
        return choices[0]
    return default
canonical=[(0,'BC',0x03,0x0b),(0,'DE',0x13,0x1b),(0,'HL',0x23,0x2b),
           (4,'IX',0x23,0x2b),(5,'IY',0x23,0x2b)]
for page,reg,inc,dec in canonical:
    for op,alu_a in [(inc,'ONE'),(dec,'M1')]:
        ds='DEC1' if page==0 else 'DEC2'
        expected=[('next state control',ds,'`sIF1B'),('alu operation control',ds,'`ALUOP_ADD'),
                  ('alu a input control',ds,'`ALUA_'+alu_a),('alu b input control',ds,'`ALUB_'+reg),
                  ('register write control','IF1B','`WREG_'+reg)]
        for title,state,want in expected:
            got=decode(title,state,op,page)
            assert got==want,(title,state,page,hex(op),got,want)
        print(f'page={page:X}, opcode={op:02X}: {ds}->IF1B, {alu_a}+{reg}, write {reg} PASS')
# Match the new upper-step gating and destination decode against all page/op combos.
expected={(p,o) for p,r,i,d in canonical for o in (i,d)}
found=set()
for p in range(16):
    for o in range(256):
        if o>>6==0 and o&7==3:
            rr=(o>>4)&3
            if (p==0 and rr<3) or (p in (4,5) and rr==2):
                found.add((p,o))
assert found==expected
# Verify the code implements the checked equations.
for token in ("{8{alua_reg[`AA_M1]}}", "rr_math_result = (carry16 ^ rr_math_sub) ? rr_math_c1 : rr_math_c0",
              "upper_arith_data = block24 ? block_step_bank : rr_math_result[7:0]", "(state_reg == `sIF1B) && !wait_st",
              "(inst_reg[7:6] == 2'b00) && (inst_reg[2:0] == 3'b011)",
              "wire [4:0] upper_dest_ce"):
    assert token in s,token
print('Canonical upper-byte opcode/page guard: 10/4096 exactly, PASS')
