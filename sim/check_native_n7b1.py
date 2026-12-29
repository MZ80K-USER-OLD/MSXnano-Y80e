#!/usr/bin/env python3
"""Exhaustive binary bit-lane test of the exact N7b1 RTL select equations.
This evaluates the restricted expression form used in the edited muxes;
not a Verilog compiler, 4-state RTL simulator or timing check.
"""
import itertools, re, hashlib
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
rtl=(src/'datapath.v').read_text()
defines=(src/'defines.v').read_text()
def macro(name):
    return int(re.search(r"`define\s+"+name+r"\s+8'b([01]+)",defines)[1],2)
def expr(name):
    m=re.search(r"\b"+re.escape(name)+r"\s*=\s*([^;]+);",rtl)
    assert m, name
    return m[1].strip()
def translate(e):
    # Every vector data input in a test is 0 or all ones for its lane.
    # A replicated selector becomes -1 or 0 (a mask of every bit).
    e=re.sub(r"\{(?:8|16|24)\{([^{}]+)\}\}", r"(-int(\1))",e)
    e=re.sub(r"\(\|([A-Za-z_][A-Za-z0-9_]*)(?:\[(\d+):(\d+)\])?\)",lambda m:
        "(("+m[1]+ (" >> "+m[3] + ") & "+str((1<<(int(m[2])-int(m[3])+1))-1) if m[2] else ")") + " != 0)", e)
    # Handle slices of the PC and adder directly (data set to aligned value).
    e=re.sub(r"\b([A-Za-z_][A-Za-z0-9_]*)\[(\d+):(\d+)\]",lambda m:
        "(("+m[1]+">>"+m[3]+") & "+str((1<<(int(m[2])-int(m[3])+1))-1)+")",e)
    e=re.sub(r"\b([A-Za-z_][A-Za-z0-9_]*)\[(\d+)\]",r"((\1 >> \2) & 1)",e)
    e=re.sub(r"`(ALUOP_[A-Za-z0-9_]+)",lambda m:str(macro(m[1])),e)
    # Expressions have explicit parentheses around compound boolean masks.
    e=e.replace("&&"," and ").replace("||"," or ")
    e=re.sub(r"!(?!=)"," not ", e)
    return compile(e.strip().replace("\n"," "),"<RTL select equation>","eval")
names=['pc_bank_take['+str(i)+']' for i in range(5)] + [
    'pc_bank_default','pc_bank_write','addr_take_sum','addr_take_a','addr_take_b',
    'addr_alu_full','addr_bank_take_native','addr_bank_take_wrap','addr_bank_take_base','addr_bank_result',
    'launch_take_rr','launch_take_ex','launch_take_pop','launch_take_normal','addr_reg_in[23:16]','addr_reg_in[15:0]']
code={n:translate(expr(n)) for n in names}
def get(n,env):
    return eval(code[n],{"__builtins__":{},"int":int},env)
def update(env,keys):
    for n in keys:
        env[n]=get(n,env)
# For a bitwise mask combiner, all binary input patterns in one lane
# exhaust the Boolean function identically for every bit in that lane.
pc_data=['block_pc_bank','ctrl_target_bank','stack_ex_upper','ctrl_indirect_bank',
         'pc_rel_bank','pc_inc_bank','pc_reg','mbase']
cases=0
for req,adl,step in itertools.product(range(32),range(2),range(2)):
    env=dict(pc_bank_req=req,adl_mode=adl,pc_bank_step=step,mixed_ret=False,mix_ret_adl=False)
    env['pc_bank_take']=sum(get(f'pc_bank_take[{i}]',env)<<i for i in range(5))
    update(env,['pc_bank_default'])
    oldidx=next((4-i for i in reversed(range(5)) if (req>>i)&1),5 if adl and step else 6 if adl else 7)
    for data in itertools.product(range(2),repeat=8):
        env.update({n:(0xff if v else 0) << (16 if n=='pc_reg' else 0) for n,v in zip(pc_data,data)})
        assert get('pc_bank_write',env)==data[oldidx]*0xff,(req,adl,step,data)
        cases+=1
print(f'PASS PC bank: {cases:,} exhaustive binary select/data combinations')
cases=0
for op in range(256):
    signed=op==macro('ALUOP_ADS')
    add=op in (macro('ALUOP_ADD'),macro('ALUOP_BADD'))
    env=dict(aluop_reg=op,addr_add=add,addr_signed=signed)
    update(env,['addr_take_sum','addr_take_a','addr_take_b'])
    for data in itertools.product(range(2),repeat=3):
        env.update({n:v*0xffffff for n,v in zip(['addr_sum','adda_full','addb_full'],data)})
        idx=0 if signed or add else 1 if op==macro('ALUOP_APAS') else 2
        assert get('addr_alu_full',env)==data[idx]*0xffffff,(op,data)
        cases+=1
print(f'PASS address ALU: {cases:,} exhaustive binary opcode/data combinations')
cases=0
for native,wrap in itertools.product(range(2),repeat=2):
    env=dict(addr_bank_native=native,addr_bank_wrap=wrap)
    update(env,['addr_bank_take_native','addr_bank_take_wrap','addr_bank_take_base'])
    for data in itertools.product(range(2),repeat=3):
        env.update(addr_sum=data[0]*0xff0000,addr_bank_adjusted=data[1]*0xff,addr_bank_base=data[2]*0xff)
        assert get('addr_bank_result',env)==data[0 if native else 1 if wrap else 2]*0xff
        cases+=1
print(f'PASS address bank: {cases:,} exhaustive binary select/data combinations')
cases=0
for rr,ex,pop,loop in itertools.product(range(2),repeat=4):
    env=dict(abs_rr_loop=rr,stack_plus2_addr=ex,stack_pop=pop,stack_loop=loop,im2_vec_loop=0)
    # N11b: preserve the N7b1 legacy launch test with IM2 inactive.
    update(env,['launch_take_rr','launch_take_ex','launch_take_pop','launch_take_normal'])
    for data in itertools.product(range(2),repeat=10):
        env.update({n:v*0xff for n,v in zip(['rr_xfer_bank','stack_addr_bank','addr_upper'],data[:3])})
        env.update({n:v*0xffff for n,v in zip(['addr_plus2','adda_out','addr_alu8','addr_alu','addr_hl','addr_pc','addr_sp'],data[3:])})
        idx_hi=0 if rr else 1 if ex or pop and loop else 2
        idx_lo=3 if rr or ex else 4 if pop and loop else None
        assert get('addr_reg_in[23:16]',env)==data[idx_hi]*0xff
        assert get('addr_reg_in[15:0]',env)==(data[idx_lo] if idx_lo is not None else any(data[5:]))*0xffff
        cases+=1
print(f'PASS address launch: {cases:,} exhaustive binary select/data combinations')
assert 'pc_reg <= {pc_bank_write, pc_low_write};' in rtl
assert 'assign addr_sum = adda_full + addr_b_operand;' in rtl
assert "addr_bank_base + (addr_bank_dec ? 8'hff : 8'h01)" in rtl
print('NOTE: evaluated extracted RTL equations in a binary model; simulator/timing not executed.')
