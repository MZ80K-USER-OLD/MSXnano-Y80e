#!/usr/bin/env python3
"""Exhaustive WR1A decoder audit and independent ALUB calculation model, not RTL simulation."""
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
s=(src/'control.v').read_text()
blocks=re.findall(r"`WR1A:\s*begin\s*casex\s*\(\{page_reg, inst_reg\}\)(.*?)endcase",s,re.S)
block,=[b for b in blocks if 'alub_sel = `ALUB_BB;' in b]
needle="          12'b1xxx10110100,"
assert block.count(needle)==1
old=block.replace(needle,"          12'b1xxx10100100,\n          12'b1xxx10101100,\n"+needle)
def parse(b):
    b=re.sub(r'//[^\n]*','',b)
    out=[]
    for m in re.finditer(r"((?:12'b[01x]{12}\s*,\s*)*12'b[01x]{12}|default)\s*:\s*alub_sel\s*=\s*`(ALUB_\w+)\s*;",b):
        pats=re.findall(r"12'b([01x]{12})",m[1])
        out.extend((p,m[2]) for p in pats)
        if m[1]=='default': default=m[2]
    assert len(re.findall(r"12'b[01x]{12}",b))==len(out)
    return out,default
def matching(t,k):
    bits=f'{k:012b}'
    out=[v for p,v in t[0] if all(a=='x' or a==b for a,b in zip(p,bits))]
    return out or [t[1]]
before,after=parse(old),parse(block)
assert len(before[0])==len(after[0])+2
overlaps_old=[];overlaps_new=[]
for key in range(4096):
    a,b=matching(before,key),matching(after,key)
    assert a[0]==b[0],(key,a,b)
    if len(set(a))>1: overlaps_old.append((key,a))
    if len(set(b))>1: overlaps_new.append((key,b))
assert {k for k,_ in overlaps_old}=={(p<<8)|op for p in range(8,16) for op in (0xa4,0xac)}
assert all(a==['ALUB_BB','ALUB_HL'] for _,a in overlaps_old)
assert not overlaps_new
print(f'PASS WR1A ALUB: {len(before[0])} -> {len(after[0])} patterns; conflicting overlap {len(overlaps_old)} -> {len(overlaps_new)}; 4096/4096 first-match unchanged')
d=(src/'defines.v').read_text()
def value(name):
    return int(re.search(r"`define\s+"+name+r"\s+13'h([0-9a-fA-F]+)",d)[1],16)
def bit(name):
    return int(re.search(r"`define\s+"+name+r"\s+(\d+)",d)[1])
bb,hl=value('ALUB_BB'),value('ALUB_HL')
assert bb==5 and hl==16 and bb|hl==21
assert bb==(1<<bit('AB_BC'))|(1<<bit('AB_SHR'))
assert hl==1<<bit('AB_HL')
mux=(src/'alubmux.v').read_text()
assert 'alub_reg[`AB_BC]}}  & bc_reg_out' in mux
assert 'alub_reg[`AB_HL]}}  & hl_reg_out' in mux
assert '{alub_mux[15:8], alub_mux[15:8]}' in mux
# Model the B path for the observed case if overlapping parallel terms are ORed.
bc_mask,hl_mask=1<<bit('AB_BC'),1<<bit('AB_HL')
def dec(sel,b,h):
    x=(b if sel&bc_mask else 0)|(h if sel&hl_mask else 0)
    return (x-1)&255
for b,h,y in [(1,0x0c,0x0c),(2,0x0c,0x0d),(1,0xff,0xfe)]:
    assert dec(bb|hl,b,h)==y
    assert dec(bb,b,h)==b-1
    print(f'PASS reported failure model B={b:02X} H={h:02X}: {y:02X} -> {b-1:02X}')
for b in range(256):
    for h in range(256):
        assert dec(bb,b,h)==(b-1)&255
print('PASS corrected selection model: 65536 B/H combinations')
