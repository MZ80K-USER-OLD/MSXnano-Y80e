#!/usr/bin/env python3
"""N13d: source-equation and transition equivalence, not compiled RTL.
Usage: python check_native_n13d.py N13c-root N13d-root
"""
from itertools import product
from pathlib import Path
import re, sys
base, curr = map(Path,sys.argv[1:3])
rel = Path('fpga/Y80e_ADL/core_src/datapath.v')
old,new=((p/rel).read_text() for p in (base,curr))
def blank(s):
    return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
def norm(s):
    return re.sub(r'\s+','',blank(s))
def contains(src, snippet):
    assert norm(snippet) in norm(src),snippet
def wire_expr(src,name):
    a=re.findall(r'\b(?:wire\s+(?:\[[^\]]+\]\s*)?|assign\s+)'+name+r'\s*=\s*([^;]+);',blank(src))
    assert len(a)==1,(name,a)
    return a[0]
def compile_expr(e):
    e=re.sub(r"(\d+)'h([0-9a-fA-F]+)",lambda m:str(int(m[2],16)),e)
    e=re.sub(r"(\d+)'b([01]+)",lambda m:str(int(m[2],2)),e)
    e=re.sub(r'!(?!=)',' not ',e).replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'\s+',' ',e).strip()
    return compile(e,'<RTL expression>','eval')
def ev(comp,env):
    return bool(eval(comp,{'__builtins__':{}},env))
# All 4-bit page codes are permitted in this proof, not just reachable pages.
defs=(base/rel.parent/'defines.v').read_text()
pages={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+4'b([01]{4})",defs)}
MAIN,ED,DD,FD=(pages[x] for x in ('MAIN_PG','ED_PAGE','DD_PAGE','FD_PAGE'))
assert len({MAIN,ED,DD,FD})==4
# Independently evaluate the ACTUAL original raw decode and the new function.
raw_names=('op_call','op_rst','op_ret','op_iret')
rawexpr=[]
for name in raw_names:
    a=re.findall(r'\b'+name+r'\s*<=\s*([^;]+);',blank(old))
    assert len(a)==2 and norm(a[0])=="1'b0",(name,a)
    rawexpr.append(compile_expr(a[1]))
m=re.search(r'stack_opcode_decode\s*=\s*\{([^}]+)\};',blank(new))
assert m
newexpr=[compile_expr(x) for x in m[1].split(',')]
assert len(newexpr)==4
rawmap={}
for byte in range(256):
    a=tuple(ev(x,{'data_in':byte}) for x in rawexpr)
    b=tuple(ev(x,{'opcode':byte}) for x in newexpr)
    assert a==b,(byte,a,b)
    rawmap[byte]=a
assert rawmap[0]==(False,)*4
classes=sorted(set(rawmap.values()))
assert len(classes)==5 and all(sum(c)<=1 for c in classes)
print('PASS raw opcode decode: 256/256 byte values, 5 classes')
# Existing byte register and page register remain exact including their
# DIFFERENT enables. Removing the 4 old FF assignments is the only difference
# inside the original two capture blocks.
def instblock(src):
    p=src.index("      inst_reg <= 8'h00;")
    a=src.rindex('  always @ (posedge clkc or negedge resetb) begin',0,p)
    b=src.index("\n  end\n",p)+len("\n  end\n")
    return src[a:b]
def pageblock(src):
    p=src.index("      page_reg        <= `MAIN_PG;")
    a=src.rindex('  always @ (posedge clkc or negedge resetb) begin',0,p)
    b=src.index("\n  end\n",p)+len("\n  end\n")
    return src[a:b]
a=instblock(old)
for name in raw_names:a=re.sub(r'^\s*'+name+r'\s*<=.*?;\n','',a,flags=re.M)
assert norm(a)==norm(instblock(new))
assert norm(pageblock(old))==norm(pageblock(new))
contains(old,"else if (cpu_ce && (ld_inst || im0_inject)) begin inst_reg <= data_in;")
contains(old,"else if (cpu_ce && (ld_page || im0_inject) && ld_ctrl) begin page_reg <= page_sel; page_is_main <= (page_sel == `MAIN_PG); page_is_ed <= (page_sel == `ED_PAGE);")
contains(old,"if (!resetb) begin page_reg <= `MAIN_PG; page_is_main <= 1'b1; page_is_ed <= 1'b0;")
contains(new,'''wire stack_inst_load = ld_inst || im0_inject;
wire stack_page_load = (ld_page || im0_inject) && ld_ctrl;
wire [3:0] stack_opcode_next = stack_inst_load ?
      stack_opcode_decode(data_in) : stack_opcode_decode(inst_reg);
wire stack_main_next = stack_page_load ? (page_sel == `MAIN_PG) : page_is_main;
wire stack_ed_next = stack_page_load ? (page_sel == `ED_PAGE) : page_is_ed;
always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      op_call_main <= 1'b0;
      op_rst_main <= 1'b0;
      op_ret_any <= 1'b0;
      op_iret_ed <= 1'b0;
    end else if (cpu_ce && (stack_inst_load || stack_page_load)) begin''')
newflags=('op_call_main','op_rst_main','op_ret_any','op_iret_ed')
qualexpr=[]
for n in newflags:
    a=re.findall(r'\b'+n+r'\s*<=\s*([^;]+);',blank(new))
    assert len(a)==2 and norm(a[0])=="1'b0",(n,a)
    qualexpr.append(compile_expr(a[1]))
assert not re.search(r'\b(?:op_call|op_rst|op_ret|op_iret)\b',blank(new))
def oldqual(raw,p):
    c,r,t,i=raw
    return (c and p==MAIN,r and p==MAIN,(t and p==MAIN) or (i and p==ED),i and p==ED)
def newqual(raw,p):
    env={'stack_main_next':p==MAIN,'stack_ed_next':p==ED,
         'stack_opcode_next':tuple(reversed(raw))}
    return tuple(ev(x,env) for x in qualexpr)
for byte,p in product(range(256),range(16)):
    assert oldqual(rawmap[byte],p)==newqual(rawmap[byte],p),(byte,p)
print('PASS page-qualified opcode flags: 4,096 byte/page combinations')
# The previous-edge invariant holds from reset. Check independent page and
# instruction update, arbitrary IM0/CE/ld_ctrl combinations, and every
# old/new class/page pair. Actual opcodes within a class are indistinguishable.
qmap={(r,p):newqual(r,p) for r,p in product(classes,range(16))}
assert qmap[rawmap[0],MAIN]==(False,)*4
count=0
for prior,inp,p,p_sel,ce,li,lp,ctrl,im0 in product(classes,classes,range(16),range(16),(0,1),(0,1),(0,1),(0,1),(0,1)):
    # reference separate original FF updates
    nxt_raw=inp if ce and (li or im0) else prior
    nxt_page=p_sel if ce and (lp or im0) and ctrl else p
    expected=oldqual(nxt_raw,nxt_page)
    # new FF next value and actual shared update condition
    fetch=li or im0
    page_load=(lp or im0) and ctrl
    got=qmap[prior,p]
    if ce and (fetch or page_load):
        got=qmap[inp if fetch else prior,p_sel if page_load else p]
    assert expected==got,(prior,inp,p,p_sel,ce,li,lp,ctrl,im0)
    count+=1
print(f'PASS registered transition invariant: {count:,} combinations (reset, CE, page-only, byte-only, both, IM0, WAIT/ld_ctrl)')
# Evaluate the actual relevant combinational expressions. Independent flags
# allow modes/phases wider than architecturally legal. Compare old requests
# after their external MAIN qualifier to the new already-qualified requests.
order=('native_ctrl','mixed_call','mixed_rst','mixed_push','mix_dest_long',
       'ctrl_call','ctrl_rst','mixed_ret','ctrl_iret','ctrl_ret','ctrl_push',
       'stack_main_page','stack_main_push_op','stack_main_pop_op','stack_main_extra')
# mix_dest_long is a ternary, checked separately as it is unchanged.
contains(old,"wire mix_dest_long = mixed_call ? imm_long : data_long;")
contains(new,"wire mix_dest_long = mixed_call ? imm_long : data_long;")
orders=[n for n in order if n!='mix_dest_long']
compiled=[{n:compile_expr(wire_expr(src,n)) for n in orders} for src in (old,new)]
common=('native_ctrl','mixed_call','mixed_rst','mixed_push','ctrl_call','ctrl_rst',
        'mixed_ret','ctrl_iret','ctrl_ret','ctrl_push')
count=0
for raw,p,flags in product(classes,range(16),product((0,1),repeat=10)):
    adl,pv,im0,madl,d,i,push,pop,wr,rd=flags
    commonenv={'adl_mode':adl,'prefix_valid':pv,'im0_mixed':im0,'madl_mode':madl,
       'data_long':d,'imm_long':i,'page_is_main':p==MAIN,'page_is_ed':p==ED,
       'op_push_main':push,'op_pop_main':pop,'stack_wr1b':wr,'stack_rd2b':rd}
    envs=[dict(commonenv,**dict(zip(raw_names,raw))),
          dict(commonenv,**dict(zip(newflags,qmap[raw,p])))]
    for env,expr in zip(envs,compiled):
        for n in orders:env[n]=ev(expr[n],env)
    a,b=envs
    assert all(a[n]==b[n] for n in common),(raw,p,flags,a,b)
    for n in ('stack_main_push_op','stack_main_pop_op','stack_main_extra'):
        assert (a['stack_main_page'] and a[n])==b[n],(n,raw,p,flags)
    count+=1
print(f'PASS mixed/native control and qualified stack requests: {count:,} groups')
# Exact structural substitution for all consumers of changed internal requests.
# Every other expression here is byte-for-byte unchanged; no separate
# assumptions on stack phase, IRQ, WAIT or ALU selector values are necessary.
for n,replaced in [('stack_push','stack_main_push_op'),('stack_pop','stack_main_pop_op'),('stack_loop','stack_main_extra')]:
    a=norm(wire_expr(old,n))
    b=norm(wire_expr(new,n))
    assert a.count('(stack_main_page&&'+replaced+')')==1
    assert a.replace('(stack_main_page&&'+replaced+')',replaced)==b,n
for n in ('stack_use_long','stack_ret_take','mix_call_commit','mix_ret_commit',
          'mix_ret_marker','mix_ret_upper','mix_push_loop','mixed_irq',
          'stack_addr_bank','addr_carry8','addr_bank_result','upper_dest_ce'):
    assert norm(wire_expr(old,n))==norm(wire_expr(new,n)),n
print('PASS SPS/SPL, third-byte loop, interrupt, address and upper-write CE consumers (identical or exact qualifier substitution)')
# No raw decode or changed-meaning internal request has an unreviewed use.
assert len(re.findall(r'\bstack_main_push_op\b',blank(new)))==3
assert len(re.findall(r'\bstack_main_pop_op\b',blank(new)))==3
assert len(re.findall(r'\bstack_main_extra\b',blank(new)))==2
# All external project files and tests are unchanged.
for sub in ('fpga','tests'):
    a={x.relative_to(base):x for x in (base/sub).rglob('*') if x.is_file()}
    b={x.relative_to(curr):x for x in (curr/sub).rglob('*') if x.is_file()}
    assert a.keys()==b.keys()
    for p in a:
        if p!=rel:assert a[p].read_bytes()==b[p].read_bytes(),p
    print(f'PASS {sub}: {len(a)-(1 if sub=="fpga" else 0)} other files byte-identical')
bat=(curr/'tests/RUN12C3.BAT').read_text().splitlines()
names=[m.group(1) for line in bat if (m:=re.match(r'^\s*([A-Z][A-Z0-9]+)(?:\.COM)?\s*$',line,re.I)) and (curr/'tests'/f'{m.group(1).upper()}.COM').exists()]
assert len(names)==58,len(names)
print('PASS RUN12C3.BAT: 58 existing COM invocations unchanged')
print('LIMIT: source-equation and transition model, not compiled RTL or Gowin P&R.')
