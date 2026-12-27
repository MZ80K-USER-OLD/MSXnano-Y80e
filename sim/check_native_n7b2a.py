#!/usr/bin/env python3
"""Exhaustive binary comparison of retained N7b2 DATAPATH equations.
The restricted evaluator is not an HDL parser or a four-state simulator.
Checks independent priority requests too (including unreachable overlaps).
"""
from pathlib import Path
import re
import hashlib
from itertools import product
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
au=(src/'aluout.v').read_text()
defs=(src/'defines.v').read_text()
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defs)}
def expr(s,n):
    m=re.search(r"\b"+re.escape(n)+r"\s*=\s*([^;]+);",s)
    assert m,n
    return m[1].strip()
def compile_expr(e):
    # Only the edited combinational masks, Boolean operators, and
    # field comparisons are accepted. Vector operands are integer words.
    e=re.sub(r"\{(?:8|16|24)\{([^{}]+)\}\}",r"(-int(\1))",e)
    e=e.replace("{8'h00, shft_out}","shft_out")
    e=re.sub(r"\b([A-Za-z_]\w*)\[(\d+):(\d+)\]",lambda m:
        "(("+m[1]+">>"+m[3]+") & "+str((1<<(int(m[2])-int(m[3])+1))-1)+")",e)
    e=re.sub(r"\b([A-Za-z_]\w*)\[(\d+)\]",r"((\1 >> \2) & 1)",e)
    e=re.sub(r"\b\d+'b([01]+)",lambda m:str(int(m[1],2)),e)
    e=re.sub(r"\b\d+'h([0-9a-fA-F]+)",lambda m:str(int(m[1],16)),e)
    e=re.sub(r"`(\w+)",lambda m:str(macros[m[1]]),e)
    e=e.replace("&&"," and ").replace("||"," or ")
    e=re.sub(r"!(?!=)"," not ",e)
    return compile(' '.join(e.split()),"<extracted RTL equation>","eval")
def codes(s,names): return {n:compile_expr(expr(s,n)) for n in names}
def get(c,n,env): return eval(c[n],{"__builtins__":{},"int":int},env)
def upd(c,env,names):
    for n in names: env[n]=get(c,n,env)

# Third-byte register destination: validate the two guard equations
# before exhaustively testing the decoder with independent requests.
guards=['xfer_dd','xfer_fd','xfer_sp_req','xfer_field_req']
g=codes(dp,guards)
count=0
for page,abs_sp,imm_sp,ld_imm,push,pop in product(range(16),*([range(2)]*5)):
    e=dict(page_reg=page,abs_sp_opcode=abs_sp,imm_sp_opcode=imm_sp,ld_imm24=ld_imm,stack_push=push,stack_pop=pop)
    upd(g,e,guards)
    assert e['xfer_dd']==(page==macros['DD_PAGE'])
    assert e['xfer_fd']==(page==macros['FD_PAGE'])
    assert e['xfer_sp_req']==bool(abs_sp or imm_sp and ld_imm)
    assert e['xfer_field_req']==bool(page==macros['ED_PAGE'] or push or pop or ld_imm)
    count+=1
print(f'PASS transfer guard equations: {count:,} combinations')

# Evaluate the actual two branches of the new IX/IY selector.
cond,branches=expr(dp,'ind_rr_to_iy').split('?',1)
yes,no=branches.split(':',1)
iy_codes={k:compile_expr(v) for k,v in [('cond',cond),('yes',yes),('no',no)]}
intermediate=['xfer_dd','xfer_fd','xfer_normal','xfer_base','xfer_take_ind_pair','xfer_take_ind_index','xfer_take_field','xfer_take_pair','xfer_take_default']
out=[f'rr_transfer_sel[{i}]' for i in range(6)]
c=codes(dp,intermediate+out)
count=0
for page,op,ind,sp,af,field in product(range(16),range(256),*([range(2)]*4)):
    e=dict(page_reg=page,inst_reg=op,ind_rr_opcode=ind,xfer_sp_req=sp,stack_af=af,xfer_field_req=field)
    ixpage=page in (macros['DD_PAGE'],macros['FD_PAGE'])
    e['ind_rr_index']=ixpage
    e['ind_rr_to_iy']=get(iy_codes, 'yes' if get(iy_codes,'cond',e) else 'no',e)
    upd(c,e,intermediate)
    sel=sum(int(bool(get(c,n,e)))<<i for i,n in enumerate(out))
    f=(op>>4)&3
    iy=((page&1)^int(op in (0x31,0x3e))) if ixpage else not(op&1)
    ind_dest=f if f!=3 else (4 if iy else 3)
    dest=(ind_dest if ind else 3 if page==macros['DD_PAGE'] else 4 if page==macros['FD_PAGE'] else 5 if sp else 6 if af else f if field else 2)
    assert sel==((1<<dest) if dest<6 else 0),(page,op,ind,sp,af,field,sel,dest)
    count+=1
print(f'PASS transfer one-hot decoder: {count:,} combinations')

# N7b2a restores the complete ALUOUT file from hardware-verified N7b1.
# Confirm byte identity rather than testing the removed AND-OR equations.
assert hashlib.sha256((src/'aluout.v').read_bytes()).hexdigest() == '878a64db049fcf80cd2244f38b413ea8083ffad5de3016ca30bf33c05dde1414'
assert hashlib.sha256((src/'datapath.v').read_bytes()).hexdigest() == 'f15c3c07d0f70212555632966ff26e7b69f49fe8c569277600fbfb895cd05e4b'
print('PASS ALUOUT exact N7b1 file; DATAPATH exact N7b2 file')

# Memory write request guards: arbitrary flags and all relevant states.
reqs=['dout_req_pea','dout_req_pc','dout_req_rr']
c=codes(dp,reqs)
count=0
for state,bits in product((0,macros['sWR1A'],macros['sWR2A']),product(range(2),repeat=6)):
    pea,ctrl,third,abs_third,push,ex=bits
    e=dict(state_reg=state,pea24=pea,ctrl_push=ctrl,stack_third=third,abs_rr_third=abs_third,stack_push=push,stack_ex=ex)
    a=state==macros['sWR1A'];b=state==macros['sWR2A']
    assert tuple(bool(get(c,n,e)) for n in reqs)==(bool(pea and not third and a),bool(ctrl and not third and a),bool(abs_third and b or push and not third and a or ex and third and b))
    count+=1
print(f'PASS memory write request guards: {count:,} combinations')
# The data selection has five sources, including high/low word bytes.
takes=['dout_take_pea','dout_take_pc','dout_take_rr','dout_take_word']
c=codes(dp,takes+['dout_mem_data'])
count=0
for pea,pc,rr,hi,bits in product(range(2),range(2),range(2),range(2),product(range(2),repeat=5)):
    e=dict(dout_req_pea=pea,dout_req_pc=pc,dout_req_rr=rr,do_ctl=hi)
    upd(c,e,takes)
    e.update(addr_bank_result=bits[0]*0xff,pc_reg=bits[1]*0xff0000,abs_rr_store_upper=bits[2]*0xff,data_bus=bits[3]*0xff00|bits[4]*0xff)
    idx=0 if pea else 1 if pc else 2 if rr else 3 if hi else 4
    assert get(c,'dout_mem_data',e)==bits[idx]*0xff,(pea,pc,rr,hi,bits)
    count+=1
print(f'PASS memory write data mux: {count:,} combinations')
# Ensure the original register CE and carry-chain structure remains.
assert 'if (ld_dout_mem)\n        dout_mem_reg <= dout_mem_data;' in dp
assert 'assign addr_sum = adda_full + addr_b_operand;' in dp
assert 'wire [4:0] upper_dest_ce = ({5{upper_pair_wr}} & upper_word_sel) |' in dp
assert 'assign data_bus[23:16] =' in au
print('NOTE: binary model of extracted equations; not HDL compilation, simulation, or timing analysis.')
