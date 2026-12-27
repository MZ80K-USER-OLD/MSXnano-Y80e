#!/usr/bin/env python3
"""N10 static checks: decode actual legacy CONTROL tables, not RTL simulation."""
import re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
s=(src/'control.v').read_text()
s=re.sub(r'//[^\n]*','',s)
blocks=re.split(r'^  always @',s,flags=re.M)[1:]
def table(var,op):
    block=next(b for b in blocks if re.search(r'\b'+var+r'\s*=',b))
    starts=list(re.finditer(r'^      (?:`\w+(?:,\s*`\w+)*|default)\s*:',block,re.M))
    out={}
    for i,m in enumerate(starts):
        states=re.findall(r'`(\w+)',m.group())
        if not states: states=['default']
        body=block[m.end():starts[i+1].start() if i+1<len(starts) else len(block)]
        inner=re.search(r'casex\s*\(\s*([^\n]+?)\s*\)',body)
        if inner:
            keys=re.findall(r'\b(?:page_reg|inst_reg|opcode_pair|opcode_prefix)\b',inner.group(1))
            vals={'page_reg':(8,4),'inst_reg':(op,8),'opcode_pair':(sum(1<<(4*g+((op>>(2*g))&3)) for g in range(4)),16),'opcode_prefix':(4,4)}
            val=0; width=0
            for k in keys:
                x,n=vals[k]; val=(val<<n)|x;width+=n
            bits=f'{val:0{width}b}'
            v=None
            for a in re.finditer(r'((?:\d+\x27b[01xX_]+\s*,?\s*)+|default)\s*:\s*'+var+r'\s*=\s*(.*?);',body,re.S):
                pats=re.findall(r"\d+'b([01xX_]+)",a[1])
                if a[1]=='default' or any(len(p)==width and all(c.lower()=='x' or c==b for c,b in zip(p,bits)) for p in pats):
                    v=a[2].strip();break
            if v is None: v='?'
        else:
            a=re.search(r'\b'+var+r'\s*=\s*(.*?);',body,re.S); v=a[1].strip() if a else '?'
        for st in states: out[st]=v
    return out

from itertools import product
import hashlib
rtl=(src/'datapath.v').read_text()
assert "op_io_block <= ((data_in & 8'hc6) == 8'h82);" in rtl
assert "op_io_block <= 1'b0;" in rtl
assert "wire io_block24 = native_ctrl && page_is_ed && op_io_block;" in rtl
assert "wire block_addr_class = block24 || io_block24;" in rtl
assert "wire block_pc_target = block_addr_class && inst_reg[4] && state_reg == `sPCO;" in rtl
assert "(block_addr_class && alub_reg[`AB_HL])" in rtl
assert "(block24 && alub_reg[`AB_DE])" in rtl
assert "rrd_rld || inst_reg == 8'h34" in rtl
assert "block_step_wr = block_bc_wr || block_de_wr || block_hl_wr || io_block_hl_wr;" in rtl
assert "wr_addr[`WR_HH] && wr_addr[`WR_LL] &&" in rtl
ops=set([0x82,0x83,0x8a,0x8b,0x92,0x93,0x9a,0x9b,0xa2,0xa3,0xaa,0xab,0xb2,0xb3,0xba,0xbb])
assert {i for i in range(256) if i&0xc6==0x82}==ops
n=0
for page,opcode,adl,prefix in product(range(16),range(256),range(2),range(2)):
    use=bool(adl and not prefix and page==8 and opcode&0xc6==0x82)
    assert use==bool(adl and not prefix and page==8 and opcode in ops)
    if use:
        assert opcode&0xe6!=0xa0 # no memory-block decode overlap
        assert opcode&0xce!=0x02 and opcode not in (0x54,0x55,0x65,0x66)
        assert opcode&0xc7!=0x43 and opcode&0xc7!=7 and opcode not in (0x36,0x37,0x3e,0x3f)
    n+=1
print(f'PASS opcode/page/ADL/prefix qualification: {n:,} combinations')
variables=('state_nxt','tran_sel','add_sel','wr_addr','alua_sel','alub_sel','aluop_sel','pc_sel')
def ctl(op):
    t={v:table(v,op) for v in variables}
    def g(v,st):return t[v].get(st,t[v].get('default','?')).replace('`','')
    return g
for op in sorted(ops):
    g=ctl(op);output=op&1;descending=bool(op&8);repeat=bool(op&16)
    step='ALUA_M1' if descending else 'ALUA_ONE'
    assert g('state_nxt','DEC2')=='sADR2'
    assert g('state_nxt','ADR2')=='sRD1A'
    assert g('state_nxt','RD1B')=='sWR1A'
    assert g('tran_sel','ADR2')==('TRAN_MEM' if output else 'TRAN_IO')
    assert g('tran_sel','RD1B')==('TRAN_IO' if output else 'TRAN_MEM')
    # Prior microstate supplies registered operands/selectors.
    first='DEC2' if output else 'RD1A'
    assert [g(v,first) for v in ('add_sel','alub_sel','aluop_sel')]==['ADD_ALU','ALUB_HL','ALUOP_PASS']
    # Every HL write is sourced by the same full +/-1 word ALU.
    pair_writes=[('WR1A','WR1B'),('WR2A','WR2B')] if output else [('RD2A','RD2B'),('IF1A','IF1B')]
    for prev,now in pair_writes:
        assert g('wr_addr',now)=='WREG_HL',(hex(op),now)
        assert [g(v,prev) for v in ('alua_sel','alub_sel','aluop_sel')]==[step,'ALUB_HL','ALUOP_ADD']
    if repeat:
        assert 'sPCA' in g('state_nxt','WR1B') and 'sRD2A' in g('state_nxt','WR1B')
        assert 'sPCA' in g('state_nxt','WR2B') and 'sRD2A' in g('state_nxt','WR2B')
        assert 'TRAN_MEM' in g('tran_sel','WR1B' if output else 'RD2B')
        assert g('pc_sel','PCO')=='PC_LD'
        assert 'ALUA_M2' in g('alua_sel','PCA') and g('alub_sel','PCA')=='ALUB_PC'
    else:
        assert g('state_nxt','WR1B')=='sIF1A'
    print(f'PASS ED {op:02X}: memory launch, HL word step, repeat PC path')
g=ctl(0x34)
assert [g(v,'DEC2') for v in ('state_nxt','add_sel')]==['sADR2','ADD_HL']
assert g('tran_sel','ADR2')=='TRAN_MEM'
assert g('state_nxt','ADR2')=='sRD2A'
assert [g(v,'IF1A') for v in ('alua_sel','alub_sel','aluop_sel')]==['ALUA_AA','ALUB_DIN','ALUOP_BAND']
assert g('wr_addr','IF1B')=='WREG_NUL'
for v,x in [('cflg_en',"1'b1"),('sflg_en',"1'b1"),('zflg_en',"1'b1"),('hflg_ctl','`HFLG_1'),('pflg_ctl','`PFLG_P'),('nflg_ctl','`NFLG_0')]:
    d=table(v,0x34);assert d.get('IF1B',d.get('default'))==x,(v,d)
print('PASS ED 34: memory address HL, AND flags, no A write')
# Evaluate pass/+1/-1 boundary math on all 65,536 low values and
# each direction at a representative bank; also all bank values at
# the equivalence classes of low-word carry/borrow. Models two-state math.
def check(bank,low,step):
    hl=(bank<<16)|low
    carry=low==0xffff if step==1 else low==0 if step==-1 else False
    expected=(hl+step)&0xffffff
    fallback=(bank+(step if carry else 0))&255
    assert fallback==expected>>16
    assert (expected&65535)==(low+step)&65535
for low,step in product(range(65536),(-1,0,1)):check(0x52,low,step)
for bank,low,step in product(range(256),(0,1,0xfffe,0xffff),(-1,0,1)):check(bank,low,step)
for bank,low,rewind in product(range(256),(0,1,2,0xffff),(0,2)):
    pc=(bank<<16)|low
    assert (((bank-1)&255 if rewind and low<2 else bank)==((pc-rewind)&0xffffff)>>16)
print('PASS HL carry/borrow/pass: 199,680 two-state math cases')
print('PASS repeat PC -2/hold: 2,048 math cases')
print('NOTE: static control table and arithmetic checks; no compiled RTL simulation or timing.')
