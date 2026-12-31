#!/usr/bin/env python3
"""N13b: prove legal-state decode and state-disjoint priority pruning.
Usage: python check_native_n13b.py N13a-root N13b-root [--generate]
The conservative Boolean abstraction admits any values of non-state
signals, including arbitrary simultaneous requests when state permits.
This is a source-level proof, not a compiled RTL simulation.
"""
from pathlib import Path
from itertools import product
from functools import lru_cache
import re,sys
base,cur=(Path(x)/'fpga/Y80e_ADL/core_src' for x in sys.argv[1:3])
def blank(s):
    return re.sub(r'//[^\n]*|/\*.*?\*/',lambda m:re.sub(r'[^\n]',' ',m[0]),s,flags=re.S)
def norm(x):return re.sub(r'\s+','',x)
def strip_par(x):
    x=x.strip()
    while x.startswith('(') and x.endswith(')'):
        depth=0
        for i,c in enumerate(x):
            if c=='(':depth+=1
            elif c==')':depth-=1
            if depth==0:break
        if i!=len(x)-1:break
        x=x[1:-1].strip()
    return x
def split_top(x,op):
    depth=0;start=0;out=[];i=0
    while i<len(x):
        c=x[i]
        if c in '([{':depth+=1
        elif c in ')]}':depth-=1
        if depth==0 and x.startswith(op,i):
            out.append(x[start:i].strip());i+=len(op);start=i;continue
        i+=1
    assert depth==0,x
    return out+[x[start:].strip()]
defs=(base/'defines.v').read_text()
states={k:int(v,2) for k,v in re.findall(r"`define\s+(s[A-Z]\w*)\s+32'b([01]{32})",defs)}
assert len(states)==32 and states['sRST']==0
assert set(states.values())=={0}|{1|(1<<b) for b in range(1,32)}
state_list=list(states);full=(1<<len(states))-1
smask={s:1<<i for i,s in enumerate(state_list)}
statebit={s:(v^1).bit_length()-1 for s,v in states.items() if s!='sRST'}
# Show by induction machine state is one of the original pseudo-one-hot constants.
# Every CONTROL value is a legal constant or a ternary between legal constants.
def leaves(e):
    e=strip_par(e)
    if '?' not in e:
        assert re.fullmatch(r'`s[A-Z]\w*|state_nxt_raw|state_nxt',e),e
        return {e}
    # Split the first top-level ? then locate its matching colon.
    q=split_top(e,'?')
    if len(q)==1:
        raise AssertionError(e)
    depth=0;j=0;level=0
    # find the first top level question, then its corresponding colon
    for j,c in enumerate(e):
        if c in '([{':depth+=1
        elif c in ')]}':depth-=1
        if c=='?' and depth==0:break
    level=1;depth=0
    for k in range(j+1,len(e)):
        c=e[k]
        if c in '([{':depth+=1
        elif c in ')]}':depth-=1
        elif depth==0:
            if c=='?':level+=1
            elif c==':':
                level-=1
                if level==0:break
    assert level==0,e
    return leaves(e[j+1:k])|leaves(e[k+1:])
allowed=set('`'+s for s in states)
ctl=blank((base/'control.v').read_text())
es=re.findall(r'\bstate_nxt\s*=\s*([^;]+);',ctl)
assert len(es)==92
for e in es:assert leaves(e)<=allowed,e
top=blank((base/'y80_top.v').read_text())
es0=re.findall(r'\bassign\s+state_nxt\s*=\s*([^;]+);',top)
assert len(es0)==1 and leaves(es0[0])<=allowed|{'state_nxt_raw'}
assert top.count('.state_nxt(state_nxt_raw)')==1 and top.count('.state_nxt(state_nxt)')==1
mach=blank((base/'machine.v').read_text())
es1=re.findall(r'\bstate_reg\s*<=\s*([^;]+);',mach)
assert len(es1)==2 and norm(es1[0])=='`sRST' and leaves(es1[1])<=allowed|{'state_nxt'}
assert re.search(r'if\s*\(!resetb\)\s*state_reg\s*<=\s*`sRST;\s*else if\s*\(cpu_ce\)\s*if\s*\(ld_ctrl\)\s*state_reg\s*<=',mach)
print('PASS legal state invariant: 32 encodings, 92 CONTROL assignments, top overrides, reset/CE/WAIT hold')
old=(base/'datapath.v').read_text()
# These are the state-comparison-bearing expressions in the combinational
# dependency cone of addr_reg_in, including the shared extra-byte loops.
names=set('abs_rr_loop abs_rr_second mix_push_loop stack_wr1b stack_rd2b stack_wr2b stack_push_addr stack_plus1_addr bank_req im2_vec_launch im2_vec_loop block_pc_target ind_rr_first ind_rr_second abs_rr_first stack_pop_base stack_ex_base ctrl_target abs_mem_addr indirect_hl indirect24 indexed24 rmw_bank24 im2_vec_wrap'.split())
pat=re.compile(r'\b(?:wire\s+(?:\[[^]]+\]\s*)?|assign\s+)(\w+)\s*=\s*(.*?);',re.S)
clean=blank(old)
orig={m[1]:m[2] for m in pat.finditer(clean)}
assert names<=orig.keys(), names-orig.keys()
# Conservative may-be-true/may-be-false sets: free non-state leaves, and
# arbitrary correlation of them. A complex unsupported expression is
# unknown, never optimistically false.
active=set()
@lru_cache(None)
def support(e):
    e=strip_par(e)
    if len(split_top(e,'?'))>1:return full,full
    for op in ('||','&&'):
        terms=split_top(e,op)
        if len(terms)>1:
            vals=[support(t) for t in terms]
            f,t=vals[0]
            for nf,nt in vals[1:]:
                if op=='||':f,t=f&nf,t|nt
                else:f,t=f|nf,t&nt
            return f,t
    m=re.fullmatch(r'state_reg\s*==\s*`(s[A-Z]\w*)',e)
    if m:
        t=smask[m[1]];return full^t,t
    if e.startswith('!') and not e.startswith('!='):
        f,t=support(e[1:]);return t,f
    if re.fullmatch(r'\w+',e) and e in orig:
        if e in active:return full,full
        active.add(e)
        v=support(orig[e])
        active.remove(e)
        return v
    return full,full
req_expr=orig['bank_req'].strip()
assert req_expr[0]=='{' and req_expr[-1]=='}'
reqs=list(reversed(split_top(req_expr[1:-1],',')))
assert len(reqs)==16
supports=[support(r)[1] for r in reqs]
print('Conservative eligible states:')
for k,(r,su) in reversed(list(enumerate(zip(reqs,supports)))):
    print(f'  {k:2} {r.strip():42} '+('all' if su==full else ','.join(s[1:] for s in state_list if su&smask[s])))
masks=[sum(1<<j for j in range(k+1,16) if supports[k]&supports[j]) for k in range(16)]
removed=120-sum(m.bit_count() for m in masks)
# For each valid state exhaust ALL admissible 16-bit request combinations,
# even impossible correlations. Compare priority grant bits exactly.
n=0
for s in state_list:
    eligible=[i for i,su in enumerate(supports) if su&smask[s]]
    for v in product((0,1),repeat=len(eligible)):
        req=sum(b<<i for b,i in zip(v,eligible))
        oldtake=0 if req==0 else 1<<(req.bit_length()-1)
        newtake=sum(1<<i for i in eligible if req&(1<<i) and not req&masks[i])
        assert oldtake==newtake,(s,req,oldtake,newtake)
        n+=1
print(f'PASS priority equivalence: {n:,} legal-state/admissible-request combinations; removed {removed}/120 higher-priority dependencies')
# Exact replacement of state comparisons in the specified cone only.
edits=[];used=set();count=0
for m in pat.finditer(clean):
    if m[1] not in names:continue
    rhs=old[m.start(2):m.end(2)]
    def sub(q):
        global count
        s=q[1];assert s in statebit
        used.add(s);count+=1
        return 'addr_st_'+s[1:].lower()
    replaced=re.sub(r'state_reg\s*==\s*`(s[A-Z]\w*)',sub,rhs)
    assert rhs!=replaced,m[1]
    edits.append((m.start(2),m.end(2),replaced))
for a,b,t in sorted(edits,reverse=True):old=old[:a]+t+old[b:]
assert len(edits)==len(names)
for s in used:
    for v in states.values():assert (v==states[s])==bool(v&(1<<statebit[s]))
first=old.index('  wire mix_push_loop =')
header='''  // N13b: Y80 pseudo-one-hot state decode for address launch.
  // MACHINE resets to zero; all next states are 1 | (1 << n).
  // Use the existing state FF directly, rather than 32-bit equality.
  // No new state, latch, cycle, or change of CE/WAIT.
'''
for s in sorted(used,key=statebit.get):
    header+=f'  wire addr_st_{s[1:].lower():5} = state_reg[{statebit[s]}]; // {s}\n'
old=old[:first]+header+old[first:]
start=old.index('  wire [15:0] bank_take;')
end=old.index('  wire [7:0] addr_upper =',start)
origarb=old[start:end]
assert 'gen_bank_take' in origarb and 'bank_req[15:bank_i+1]' in origarb
arb='''  // N13b: states that cannot coexist need no mutual priority gate.
  // Preserve the original high-to-low priority for every overlapping
  // state set (including all requests not constrained by state).
  // Each mask is derived conservatively from the request equations;
  // check_native_n13b.py exhaustively verifies the legal-state domain.
  wire [15:0] bank_take;
'''
for i in range(15,-1,-1):
    rhs=f'bank_req[{i}]'
    if masks[i]:rhs+=f" && !(|(bank_req & 16'h{masks[i]:04x}))"
    arb+=f'  assign bank_take[{i}] = {rhs};\n'
old=old[:start]+arb+old[end:]
if '--generate' in sys.argv:
    (cur/'datapath.v').write_text(old)
assert (cur/'datapath.v').read_text()==old
for f in base.glob('*.v'):
    if f.name!='datapath.v':assert f.read_bytes()==(cur/f.name).read_bytes(),f
print(f'PASS {count} state comparisons in {len(edits)} expressions, {len(used)} existing FF bits, {len(used)*32} direct-decode checks; only datapath.v changed')
btests=base.parents[2]/'tests';ctests=cur.parents[2]/'tests'
files=[f for f in btests.rglob('*') if f.is_file()]
assert all(f.read_bytes()==(ctests/f.relative_to(btests)).read_bytes() for f in files)
commands=[x.strip() for x in (ctests/'RUN12C3.BAT').read_text().splitlines() if x.strip().upper().startswith('ADL')]
assert len(commands)==len(set(commands))==58
assert all((ctests/(c+'.COM')).exists() for c in commands)
print('PASS RUN12C3.BAT and 58 COM binaries unchanged')
