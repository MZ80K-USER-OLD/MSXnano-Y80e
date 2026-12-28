#!/usr/bin/env python3
"""N10b block I/O regression static checks: decode actual legacy CONTROL tables, not RTL simulation."""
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
            vals={'page_reg':(8,4),'inst_reg':(op,8),'opcode_pair':(sum(1<<(4*g+((op>>(2*g))&3)) for g in range(4)),16),'opcode_prefix':({0xcb:1,0xdd:2,0xed:4,0xfd:8}.get(op,0),4)}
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
rtl=(src/'datapath.v').read_text()
amux=(src/'aluamux.v').read_text()
old={0x82,0x83,0x8a,0x8b,0x92,0x93,0x9a,0x9b,0xa2,0xa3,0xaa,0xab,0xb2,0xb3,0xba,0xbb}
two={0x84,0x8c,0xa4,0xac,0x94,0x9c,0xb4,0xbc}
rx={0xc2,0xc3,0xca,0xcb}
word={0x94,0x9c,0xb4,0xbc}|rx
ops=old|two|rx
def mask(name):
    eq=re.search(r'\b'+name+r' <= (.*?);',rtl[rtl.index('op_io_block <= ('):],re.S)[1]
    return [(int(a,16),int(b,16)) for a,b in re.findall(r"data_in & 8'h([0-9a-f]+)\) == 8'h([0-9a-f]+)",eq)]
def matches(p,m):return any(p&a==b for a,b in m)
m=mask('op_io_block');w=mask('op_io_word')
assert {p for p in range(256) if matches(p,m)}==ops
assert {p for p in range(256) if matches(p,w)}==word
assert "wire io_block24 = data_long && page_is_ed && op_io_block;" in rtl
assert "wire io_word24 = io_block24 && op_io_word;" in rtl
assert "wire block24 = data_long && page_is_ed && op_block;" in rtl
assert "wire block_pc_target = (adl_mode && block_repeat" in rtl
assert "block_pc_rewind <= state_reg == `sPCA && block_repeat && !tflg_reg;" in rtl
assert "24'h00fffe" in amux and "block_rewind3" not in amux
assert "io_count_cycle ? block_bc_last" in rtl
assert "block_count_cycle || io_count_cycle" in rtl
assert "io_neg_data ? din0_reg[7]" in rtl
assert "op_io_block <= 1'b0" in rtl and "op_io_word <= 1'b0" in rtl
n=0
for page,op,adl,prefix,width in product(range(16),range(256),range(2),range(2),range(2)):
    d=width if prefix else adl
    assert bool(d and page==8 and matches(op,m))==bool(d and page==8 and op in ops)
    assert bool(d and page==8 and matches(op,w))==bool(d and page==8 and op in word)
    assert not (op in ops and op&0xe6==0xa0)
    n+=1
print(f'PASS masks / ED / data width: {n:,} combinations')
variables=('state_nxt','tran_sel','add_sel','wr_addr','alua_sel','alub_sel','aluop_sel','pc_sel','tflg_ctl','zflg_en','nflg_ctl')
def ctl(op):
    t={v:table(v,op) for v in variables}
    return lambda v,st:t[v].get(st,t[v].get('default','?')).replace('`','')
for op in sorted(ops):
    g=ctl(op);out=bool(op&1) or op in {0xa4,0xac,0xb4,0xbc}
    step='ALUA_M1' if op&8 else 'ALUA_ONE'
    rep=bool(op&16) or op in rx
    assert g('state_nxt','DEC2')=='sADR2'
    assert g('tran_sel','ADR2')==('TRAN_MEM' if out else 'TRAN_IO')
    assert g('tran_sel','RD1B')==('TRAN_IO' if out else 'TRAN_MEM')
    if op in {0xa4,0xac}:
        assert g('add_sel','DEC2')=='ADD_HL'
        pair=[('DEC2','ADR2')]
    else:
        assert [g(v,'DEC2' if out else 'RD1A') for v in ('add_sel','alub_sel','aluop_sel')]==['ADD_ALU','ALUB_HL','ALUOP_PASS']
        pair=[('WR1A','WR1B'),('WR2A','WR2B')] if out else [('RD2A','RD2B'),('IF1A','IF1B')]
    for prev,now in pair:
        assert g('wr_addr',now)=='WREG_HL',(hex(op),now)
        assert [g(v,prev) for v in ('alua_sel','alub_sel','aluop_sel')]==[step,'ALUB_HL','ALUOP_ADD'],(hex(op),prev)
    if op in word:
        for prev,now in [('ADR2','RD1A'),('WR1B','RD2A'),('WR2B','RD2A')]:
            assert g('wr_addr',now)=='WREG_BC'
            assert g('tflg_ctl',now)=='TFLG_Z'
            assert g('zflg_en',now)=="1'b1"
            assert [g(v,prev) for v in ('alua_sel','alub_sel','aluop_sel')]==['ALUA_M1','ALUB_BC','ALUOP_ADD']
        if op not in rx:
            pair=[('RD2A','RD2B'),('IF1A','IF1B')] if out else [('WR1A','WR1B'),('WR2A','WR2B')]
            for prev,now in pair:
                assert g('wr_addr',now)=='WREG_DE'
                assert [g(v,prev) for v in ('alua_sel','alub_sel','aluop_sel')]==[step,'ALUB_DE','ALUOP_ADD']
    if rep:
        assert 'sPCA' in g('state_nxt','WR1B') and 'sRD2A' in g('state_nxt','WR1B')
        assert g('pc_sel','PCO')=='PC_LD'
        assert 'ALUA_M2' in g('alua_sel','PCA') and g('alub_sel','PCA')=='ALUB_PC'
    else:assert g('state_nxt','WR1B')=='sIF1A'
    if op in two|rx:assert g('nflg_ctl','IF1B')=='NFLG_1'
    print(f'PASS ED {op:02X}: sequence / word writes / repeat')
# Model arithmetic, not a simulation of DUT.
n=0
for bank,lo in product(range(256),(0,1,2,3,0xfffe,0xffff)):
    a=bank<<16|lo
    for step in (-1,0,1):
        carry=step==-1 and lo==0 or step==1 and lo==65535
        assert ((bank+(step if carry else 0))&255)==(((a+step)&0xffffff)>>16)
        assert (a==1)==(((a-1)&0xffffff)==0)
        n+=1
    for rewind in (0,2,3):
        assert ((bank-(1 if lo<rewind else 0))&255)==(((a-rewind)&0xffffff)>>16)
        n+=1
print(f'PASS boundary arithmetic: {n:,} combinations')
print('NOTE: static control table and binary arithmetic model; no compiled RTL simulation or timing.')
