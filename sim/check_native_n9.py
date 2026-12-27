#!/usr/bin/env python3
"""Exact two-state OR support comparison of N7c1 and N9 A/B muxes.
Supports arbitrary data bits and every selector combination. Page flags checked
for every old/new page encoding and reset/enable combination. Not an HDL sim.
"""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
ref=root/'sim/ref_n7c1'
defs=(src/'defines.v').read_text()
mac={k:int(v) for k,v in re.findall(r'`define\s+(\w+)\s+(\d+)\s',defs)}
pg={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+4'b([01]+)",defs)}
def strip(e):
    return re.sub(r'\s+','',e)
def split_top(s, sep):
    depth=0; start=0; parts=[]
    for i,c in enumerate(s):
        if c in '([{': depth+=1
        elif c in ')]}': depth-=1
        elif depth==0 and c==sep: parts.append(s[start:i]);start=i+1
        assert depth>=0,s
    assert depth==0,s
    return parts+[s[start:]]
# For each data lane, encode the Boolean OR support in a 512-bit slot.
# Constant one uses bit 0, independent input bits use unique other bits.
SLOT=512
def num(v,w):
    return (sum(((v>>i)&1)<<(SLOT*i) for i in range(w)),w)
def atom_map(s):
    env={};nextbit=1
    for w,name in re.findall(r'input\s*\[(\d+):0\]\s*(\w+)\s*;',s):
        w=int(w)+1
        env[name]=(sum((1<<nextbit+i)<<(SLOT*i) for i in range(w)),w)
        nextbit+=w
    assert nextbit<SLOT
    return env
def atom(s,env):
    s=strip(s)
    if s.startswith('{') and s.endswith('}'):
        val=0;w=0
        for part in split_top(s[1:-1],','):
            x,k=atom(part,env);val=(val<<(SLOT*k))|x;w+=k
        return val,w
    m=re.fullmatch(r"(\d+)'([hb])([0-9a-f]+)",s)
    if m:return num(int(m[3],16 if m[2]=='h' else 2),int(m[1]))
    m=re.fullmatch(r'(\w+)(?:\[(\d+):(\d+)\])?',s)
    assert m,s
    v,w=env[m[1]]
    if m[2]:
        lo=int(m[3]); w=int(m[2])-lo+1
        v=(v>>(lo*SLOT))&((1<<(w*SLOT))-1)
    return v,w
def extract(s,n):
    m=re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',s)
    assert m,n
    return strip(m[1])
def old_gates(s,sel,env):
    g={}
    for bit,n,val in re.findall(r'if\s*\(\s*'+sel+r'\[`(\w+)\]\s*\)\s*(\w+)\s*=\s*([^;]+);',s):
        g[n]=(mac[bit],atom(val,env))
    for n,bit,val,zero in re.findall(r'assign\s+(\w+)\s*=\s*\('+sel+r'\[`(\w+)\]\)\s*\?\s*([^;]+?)\s+:\s+([^;]+);',s):
        assert atom(zero,env)==(0,24),zero
        g[n]=(mac[bit],atom(val,env))
    for n,(bit,(v,w)) in g.items():assert w==24,(n,w)
    return g
def old_or_nodes(s,output):
    # Both old output ORs are assignments, not the preceding zero initializers.
    fields=extract(s,output).split('|')
    assert all(re.fullmatch(r'\w+',n) for n in fields),fields
    return fields
def new_or(s,n,sel,env):
    arr=[]
    for a in split_top(extract(s,n),'|'):
        m=re.fullmatch(r'\(\{24\{'+sel+r'\[`(\w+)\]\}\}&(.+)\)',a)
        if m:
            v,w=atom(m[2],env);assert w==24,a
            arr.append((mac[m[1]],v))
        else:
            assert a in ('a_common','b_common'),a
            arr.append((-1,a))
    return arr
def oldvalue(nodes,g,mask):
    v=0
    for n in nodes:
        bit,(x,w)=g[n]
        if (mask>>bit)&1:v|=x
    return v
def newvalue(nodes,mask,common):
    v=0
    for bit,x in nodes:
        if bit==-1:v|=common[x]
        elif (mask>>bit)&1:v|=x
    return v
for kind,sel,outputs,common,count in [
    ('aluamux','alua_reg',('alua_in','adda_in'),'a_common',1<<15),
    ('alubmux','alub_reg',('alub_mux','addb_in'),'b_common',1<<13)]:
    a=(ref/(kind+'.v')).read_text();b=(src/(kind+'.v')).read_text()
    env=atom_map(a)
    assert atom_map(b)==env
    old=old_gates(a,sel,env)
    nodes=[old_or_nodes(a,n) for n in outputs]
    new=[new_or(b,n,sel,env) for n in outputs]
    shared=new_or(b,common,sel,env)
    if kind=='alubmux':
        # The post-selection byte replication is unchanged, including
        # independent upper lane, thus proof of alub_mux also proves alub_in.
        assert extract(a,'alub_in')==extract(b,'alub_in')
    for bits in range(count):
        c={common:newvalue(shared,bits,{})}
        for i in range(2):
            assert oldvalue(nodes[i],old,bits)==newvalue(new[i],bits,c),(kind,outputs[i],bits)
    print(f'PASS {kind}: {count:,} selector combinations, all 24 lanes, both ports, symbolic independent data bits')
# Page classification: retrieve the actual reset/update equations.
a=(ref/'datapath.v').read_text();b=(src/'datapath.v').read_text()
blk=re.search(r'always @ \(posedge clkc or negedge resetb\) begin\s*if \(!resetb\) begin\s*page_reg\s*<=.*?\n  end\n',b,re.S)[0]
assert 'end else if (cpu_ce && ld_page && ld_ctrl) begin' in blk
rst,upd=blk.split('end else if (cpu_ce && ld_page && ld_ctrl) begin')
decode={k:v for k,v in re.findall(r"(page_is_\w+)\s*<=\s*([^;]+);",upd)}
reset={k:int(v) for k,v in re.findall(r"(page_is_\w+)\s*<=\s*1'b([01]);",rst)}
assert len(decode)==7 and set(reset)==set(decode)
assert re.search(r'page_reg\s*<=\s*`MAIN_PG;',rst)
assert re.search(r'page_reg\s*<=\s*page_sel;',upd)
assert "if                 (!resetb) page_reg <= 4'b0000;" in a
assert "else if (cpu_ce) if (ld_page && ld_ctrl) page_reg <= page_sel;" in a
pages={'main':('MAIN_PG',),'ed':('ED_PAGE',),'dd':('DD_PAGE',),'fd':('FD_PAGE',),
       'cb':('CB_PAGE',),'index':('DD_PAGE','FD_PAGE'),'indexcb':('DDCB_PG','FDCB_PG')}
def ref_flags(p):return {f'page_is_{k}':int(p in [pg[x] for x in v]) for k,v in pages.items()}
def live_flags(p):
    o={}
    for k,e in decode.items():
        fields=re.findall(r'\(page_sel == `(\w+)\)',e)
        assert strip(e)== '||'.join(f'(page_sel==`{x})' for x in fields),e
        o[k]=int(any(p==pg[x] for x in fields))
    return o
for prev,nxt,rst,ce,lp,lc in product(range(16),range(16),range(2),range(2),range(2),range(2)):
    update=ce and lp and lc
    p=pg['MAIN_PG'] if rst else nxt if update else prev
    flags=reset if rst else live_flags(nxt) if update else ref_flags(prev)
    assert flags==ref_flags(p),(prev,nxt,rst,ce,lp,lc,flags)
print('PASS page transition: 4,096 combinations, all encodings, reset, CE and both load enables')
# Only replace page predicates and add their register declarations/update.
# A complete textual comparison after canonicalizing those predicates
# proves all remaining guards, flags, address and state logic are intact.
a=re.sub(r'page_reg == `DD_PAGE\s*\|\|\s*page_reg == `FD_PAGE','page_is_index',a)
a=re.sub(r'page_reg == `DDCB_PG\s*\|\|\s*page_reg == `FDCB_PG','page_is_indexcb',a)
for k,items in pages.items():
    if len(items)==1:a=re.sub(r'page_reg == `'+items[0]+r'\b','page_is_'+k,a)
old_block=re.search(r'always @ \(posedge clkc or negedge resetb\) begin\s*if\s*\(!resetb\) page_reg <=.*?\n    end\n',a,re.S)[0]
b=b.replace(blk,old_block,1)
b=re.sub(r'  // N9: decode address/transfer page classes.*?  reg page_is_index, page_is_indexcb;\n','',b,flags=re.S)
assert a==b,'unexpected datapath change'
print('PASS complete datapath source comparison (only derived page predicates changed)')
print('NOTE: binary symbolic/combinational and sequential transition checks; no RTL simulation, synthesis or timing.')
