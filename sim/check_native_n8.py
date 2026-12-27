#!/usr/bin/env python3
"""Evaluate actual N8 binary expressions against N7c1 reference.
Not a general HDL parser, four-state simulation, synthesis or STA.
All opcode bytes are sampled coherently with the raw opcode flags.
"""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
rtl=(src/'datapath.v').read_text()
defs=(src/'defines.v').read_text()
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defs)}
macros.update({k:int(v) for k,v in re.findall(r"`define\s+(\w+)\s+(\d+)\s*(?:\/\/[^\n]*)?$",defs,re.M)})
scope={'__builtins__':{}}
def expr(n):
    m=re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',rtl)
    assert m,n
    return m[1]
def capture(n,reset=False):
    m=re.findall(r'\b'+re.escape(n)+r'\s*<=\s*([^;]+);',rtl)
    assert len(m)==2,(n,m)
    return m[0 if reset else 1]
def compile_expr(e):
    e=re.sub(r"`(\w+)",lambda m:str(macros[m[1]]),e)
    e=re.sub(r"\d+'h([0-9a-fA-F]+)",lambda m:str(int(m[1],16)),e)
    e=re.sub(r"\d+'b([01]+)",lambda m:str(int(m[1],2)),e)
    e=re.sub(r'\b([A-Za-z_]\w*)\[(\d+):(\d+)\]',lambda m:
      f'(({m[1]}>>{m[3]})&{(1<<(int(m[2])-int(m[3])+1))-1})',e)
    e=re.sub(r'\b([A-Za-z_]\w*)\[(\d+)\]',r'((\1>>\2)&1)',e)
    # Reductions in these expressions are limited to the flag control buses.
    e=re.sub(r'(?<!\|)\|\s*(hflg_ctl|pflg_ctl|nflg_ctl)\b',r'(\1 != 0)',e)
    e=e.replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'!(?!=)',' not ',e)
    return compile(' '.join(e.split()),'<N8 equation>','eval')
def codes(names):return [(n,compile_expr(expr(n))) for n in names]
def update(env,code):
    for n,c in code:env[n]=eval(c,scope,env)
raw=['op_abs_main','op_abs_ed','op_ind_ed_all','op_ind_index_all']
fetch=[(n,compile_expr(capture(n))) for n in raw]
reset=[(n,compile_expr(capture(n,True))) for n in raw]
common=codes(['op_ind_common_d'])
# Same registered load and reset edge must hold for all four class flags.
assert 'end else if (cpu_ce && ld_inst) begin\n      inst_reg <= data_in;' in rtl
for n in raw:
    assert len(re.findall(r'\b'+n+r'\s*<=',rtl))==2
assert not re.search(r'\b(?:op_ind_common|op_ind_ed|op_ind_index)\b',rtl)
main,dd,fd,ed=(macros[n] for n in ['MAIN_PG','DD_PAGE','FD_PAGE','ED_PAGE'])
rd2,wr2=macros['sRD2B'],macros['sWR2B']
c=codes(['native_ctrl','stack_main_page','stack_index_page','stack_page','rr_ed_page',
         'abs_rr_opcode','ind_rr_index','ind_rr_opcode','ind_rr_read',
         'stack_rd2b','stack_wr2b','rr_abs_phase','rr_ind_phase','rr_read_req',
         'abs_rr_loop','upper_mem_wr'])
count=0
# Test all 256 fetched bytes and the asynchronous reset class separately.
for op,was_reset in [(x,False) for x in range(256)]+[(0,True)]:
    f={'data_in':op,'inst_reg':op}
    update(f,common)
    update(f,reset if was_reset else fetch)
    old_abs_main=op in (0x22,0x2a) and not was_reset
    old_abs_ed=(op&0xc7)==0x43 and not was_reset
    old_common=(((op&0xc7)==7 and (op>>4)&3!=3) or op in (0x37,0x3e,0x3f)) and not was_reset
    old_ind_ed=op==0x36 and not was_reset
    old_ind_index=op==0x31 and not was_reset
    assert tuple(bool(f[k]) for k in raw)==(old_abs_main,old_abs_ed,old_common or old_ind_ed,old_common or old_ind_index)
    # Verify the disjointness invariant even before page qualification.
    assert not ((old_abs_main or old_abs_ed) and (old_common or old_ind_ed or old_ind_index))
    # All pages, ADL/prefix states, data width flags, third-byte/ld_ctrl
    # flags and the three equivalence classes of state_reg.
    for page,adl,prefix,long,third,ctrl,state in product(range(16),range(2),range(2),range(2),range(2),range(2),(0,rd2,wr2)):
        e=dict(f,page_reg=page,adl_mode=adl,prefix_valid=prefix,data_long=long,
               abs_rr_third=third,ld_ctrl=ctrl,state_reg=state)
        update(e,c)
        native=adl and not prefix; idx=page in (dd,fd)
        absop=bool((page in (main,dd,fd) and old_abs_main) or (page==ed and old_abs_ed))
        indop=bool(native and (page==ed or idx) and (old_common or (old_ind_index if idx else old_ind_ed)))
        old_read=not bool(op&8) if indop else bool(op&8)
        old_loop=bool(long and (absop or indop) and not third and
                      ((old_read and state==rd2) or (not old_read and state==wr2)))
        old_upper=bool(third and (absop or indop) and old_read and state==rd2 and ctrl)
        assert not (absop and indop)
        assert tuple(bool(e[n]) for n in ['abs_rr_opcode','ind_rr_opcode','rr_read_req','abs_rr_loop','upper_mem_wr'])==(absop,indop,bool((absop or indop) and old_read),old_loop,old_upper),(op,page,adl,prefix,long,third,ctrl,state)
        count+=1
print(f'PASS raw opcode class and direction/state comparison: {count:,} combinations (256 bytes + reset)')
print('PASS absolute/indirect exclusivity for all coherent opcode classes and reset')
# Exhaust every actual flag control bus encoding as well as WR_REG, WR_FF,
# WAIT and AF bank. Other write register bits are irrelevant to these CEs.
c=codes(['flag_update_req','flag_write_req','ld_flag','ld_regf','ld_m_ff','ld_a_ff'])
nf=0
for s,z,carry,h,p,n,wr_reg,wr_ff,wait,alt in product(range(2),range(2),range(2),range(4),range(8),range(4),range(2),range(2),range(2),range(2)):
    e=dict(sflg_en=s,zflg_en=z,cflg_en=carry,hflg_ctl=h,pflg_ctl=p,nflg_ctl=n,
           wr_addr=(wr_reg<<macros['WR_REG'])|(wr_ff<<macros['WR_FF']),
           wait_st=wait,alt_af_reg=alt)
    update(e,c)
    old_flag=bool((s or z or h or p or n or carry) and not wait)
    old_reg=bool(wr_reg and not wait)
    old_m=bool((old_reg and wr_ff or old_flag) and not alt)
    old_a=bool((old_reg and wr_ff or old_flag) and alt)
    assert tuple(bool(e[k]) for k in ['ld_flag','ld_regf','ld_m_ff','ld_a_ff'])==(old_flag,old_reg,old_m,old_a)
    nf+=1
print(f'PASS F/alternate F clock enable and flag-data select guards: {nf:,} combinations')
assert 'assign ff_reg_in    = (ld_flag)     ? new_flags : data_bus[7:0];' in rtl
print(f'PASS N8 equations: {count+nf:,} total')
print('NOTE: binary combinational checks, not RTL simulation or timing analysis.')
