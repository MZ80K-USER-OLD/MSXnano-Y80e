#!/usr/bin/env python3
"""Audit TST decoder pattern change against original priority semantics, not simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/core_src/control.v').read_text()
blocks=[m[1] for m in re.finditer(r"`DEC2:\s*begin\s*casex\s*\(\{page_reg, inst_reg, opcode_pair, opcode_prefix\}\)(.*?)endcase",s,re.S) if 'state_nxt = `sADR2;' in m[1]]
new,=blocks
new=re.sub(r'//[^\n]*','',new)
a="32'b1xxxxxxxx1xxxxx1xxxxxxxxxxx1xxxx"
b=["32'b1xxxxx0xx1xxxxx1xxxxxxxxxxx1xxxx","32'b1xxxxx10x1xxxxx1xxxxxxxxxxx1xxxx","32'b1xxxxx1111xxxxx1xxxxxxxxxxx1xxxx"]
pattern=r',\s*'.join(map(re.escape,b))
old,n=re.subn(pattern,a,new);assert n==1
def table(s):
 out=[]
 for m in re.finditer(r"((?:32'b[01x]{32}\s*,\s*)*32'b[01x]{32}|default)\s*:\s*state_nxt\s*=\s*(.*?);",s,re.S):
  out.append((re.findall(r"32'b([01x]{32})",m[1]),m[2].strip()))
 assert sum(len(p) for p,v in out)==len(re.findall(r"32'b[01x]{32}",s))
 return out
def bits(pg,op):
 pair=sum(1<<(4*g+((op>>(2*g))&3)) for g in range(4))
 prefix={0xcb:1,0xdd:2,0xed:4,0xfd:8}.get(op,0)
 return f'{pg:04b}{op:08b}{pair:016b}{prefix:04b}'
def matches(p,inbits):
 return all(x=='x' or x==y for x,y in zip(p,inbits))
def hit(t,pg,op):
 inp=bits(pg,op)
 return [v for ps,v in t if any(matches(p,inp) for p in ps)] or [v for ps,v in t if not ps]
before,after=table(old),table(new)
oldconf=[];newconf=[]
for pg,op in product(range(16),range(256)):
 o,n=hit(before,pg,op),hit(after,pg,op)
 assert o[0]==n[0],(pg,op,o,n)
 if len(set(o))>1:oldconf.append((pg,op))
 if len(set(n))>1:newconf.append((pg,op))
assert oldconf==[(pg,0x34) for pg in range(8,16)]
assert not newconf
assert hit(after,8,0x34)==['`sADR2']
assert all(hit(after,8,op)==['`sIF1B'] for op in [4,12,20,28,36,44,60])
assert {op for op in range(256) if matches(a[4:],bits(8,op))}=={4,12,20,28,36,44,52,60}
assert {op for op in range(256) if any(matches(p[4:],bits(8,op)) for p in b)}=={4,12,20,28,36,44,60}
print('PASS DEC2 4096/4096 first-match preserved, conflicting inputs 8 -> 0 (legal ED page: 1 -> 0)')
print('PASS ED34 TST (HL) selects ADR2 only; 7 register TST opcodes select IF1B only')
print('LIMIT: binary correlated predecode model; no RTL simulation or hardware results.')
# Check the rest of the TST (HL) datapath controls using the existing
# source-table parser (separate from the parallel conflict audit).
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


def get(var,st):
 t=table(var,0x34)
 return t.get(st,t.get('default'))
for var,st,expect in [
 ('state_nxt','DEC2','`sADR2'),('add_sel','DEC2','`ADD_HL'),
 ('tran_sel','ADR2','`TRAN_MEM'),('state_nxt','ADR2','`sRD2A'),
 ('alua_sel','IF1A','`ALUA_AA'),('alub_sel','IF1A','`ALUB_DIN'),
 ('aluop_sel','IF1A','`ALUOP_BAND'),('wr_addr','IF1B','`WREG_NUL'),
 ('cflg_en','IF1B',"1'b1"),('sflg_en','IF1B',"1'b1"),
 ('zflg_en','IF1B',"1'b1"),('hflg_ctl','IF1B','`HFLG_1'),
 ('pflg_ctl','IF1B','`PFLG_P'),('nflg_ctl','IF1B','`NFLG_0')]:
 assert get(var,st)==expect,(var,st,get(var,st),expect)
print('PASS ED34 TST (HL) address, memory read, AND and flag controls, no A write')
