#!/usr/bin/env python3
"""Compare the N11e1 address routing equations with saved N11e RTL.
Binary equivalence only: no compiled RTL simulation, STA or placement.
Exhaust all independent request combinations; use unique constant-weight
signature bytes to prove exact source choice and detect OR of two sources.
Exhaust all input bits for the low-word OR combiner and all transaction
override flags, raw transaction encodings, CE and output inhibit.
"""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
ext=(src/'extint.v').read_text()
ref=(root/'sim/ref_n11e_address.txt').read_text()
defines=(src/'defines.v').read_text()
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defines)}
macros.update({k:int(v) for k,v in re.findall(r"`define\s+(TT_\w+)\s+(\d+)\b",defines)})
def expr(s,n):
    m=re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',s)
    assert m,n
    return m[1].strip()
def flat(s):return re.sub(r'\s+','',s)
def ternary(s):
    s=s.strip()
    # Remove an encompassing pair of parentheses only.
    if s.startswith('(') and s.endswith(')'):
        depth=0;whole=True
        for i,c in enumerate(s):
            depth+=(c=='(')-(c==')')
            if depth==0 and i!=len(s)-1:whole=False;break
        if whole:return '('+ternary(s[1:-1])+')'
    dep=0;q=-1
    for i,c in enumerate(s):
        dep+=(c=='(')-(c==')')
        if c=='?' and dep==0:q=i;break
    if q<0:return s
    dep=0;nested=0
    for j in range(q+1,len(s)):
        c=s[j];dep+=(c=='(')-(c==')')
        if dep==0:
            if c=='?':nested+=1
            if c==':':
                if nested:nested-=1
                else:return '('+ternary(s[q+1:j])+' if '+ternary(s[:q])+' else '+ternary(s[j+1:])+')'
    raise ValueError(s)
def compile_expr(s):
    s=re.sub(r'`(\w+)',lambda m:str(macros[m[1]]),s)
    s=re.sub(r"\d+'h([0-9a-fA-F]+)",lambda m:str(int(m[1],16)),s)
    s=re.sub(r'\{(?:8|16)\{([^{}]+)\}\}',r'(-int(\1))',s)
    s=re.sub(r'\(\|(\w+)(?:\[(\d+):(\d+)\])?\)',lambda m:
        f'((({m[1]}>>{m[3]}) & {(1<<(int(m[2])-int(m[3])+1))-1}) != 0)' if m[2] else f'({m[1]} != 0)',s)
    s=re.sub(r'\b(\w+)\[(\d+):(\d+)\]',lambda m:f'(({m[1]}>>{m[3]}) & {(1<<(int(m[2])-int(m[3])+1))-1})',s)
    s=re.sub(r'\b(\w+)\[(\d+)\]',r'((\1>>\2)&1)',s)
    s=s.replace('&&',' and ').replace('||',' or ')
    s=re.sub(r'!(?!=)',' not ',s)
    return compile(' '.join(ternary(s).split()),'<N11e1 RTL equation>','eval')
def codes(s,names):return [(n,compile_expr(expr(s,n))) for n in names]
def update(e,code):
    for n,c in code:e[n]=eval(c,{'__builtins__':{},'int':int},e)

# Check the exact concatenation and generated priority rule; only two
# higher-priority requests are new. Verify actual source gating below.
old_req=expr(ref,'bank_req')
new_req=expr(dp,'bank_req')
assert flat(new_req)==flat('{abs_rr_loop,(stack_plus2_addr || stack_pop_loop),'+old_req.strip()[1:])
for text,hi in ((ref,15),(dp,17)):
    assert f'wire [{hi}:0] bank_req' in text
    assert f'wire [{hi}:0] bank_take;' in text
    assert f'assign bank_take[{hi}] = bank_req[{hi}];' in text
    assert f'for (bank_i=0; bank_i<{hi}; bank_i=bank_i+1)' in text
    assert f'assign bank_take[bank_i] = bank_req[bank_i] && !(|bank_req[{hi}:bank_i+1]);' in text
assert expr(dp,'stack_pop_loop')=='stack_pop && stack_loop'
assert expr(dp,'stack_plus2_addr')=='stack_ex && stack_loop'
old_launch=codes(ref,['launch_take_rr','launch_take_ex','launch_take_pop','launch_take_normal'])
new_launch=codes(dp,['stack_pop_loop','launch_plus2','launch_take_pop','launch_take_normal'])
old_hi=codes(ref,['addr_upper','addr_reg_in[23:16]'])
new_hi=codes(dp,['addr_reg_in[23:16]'])
old_lo=codes(ref,['addr_reg_in[15:0]'])
new_lo=codes(dp,['io_addr_reg_in','addr_reg_in[15:0]'])
sources=['im2_vec_bank','block_pc_bank','addr_bank_result','hl_long','rr_xfer_bank','stack_addr_bank',
         'ctrl_target_bank','ctrl_indirect_bank','pc_reg','jp_upper','bc_long','de_long','mem_addr_bank','mbase']
sig={n:((i<<4)|(i^15)) for i,n in enumerate(sources)}
assert len(set(sig.values()))==len(sources) and all(v.bit_count()==4 for v in sig.values())
sig={n:v<<16 if n in ('hl_long','pc_reg','bc_long','de_long') else v for n,v in sig.items()}
def take(req,nbits):
    # Exact generate statement above: bit i selected iff no higher bit.
    return sum(1<<i for i in range(nbits) if req&(1<<i) and not(req>>(i+1)))
for req in range(1<<18):
    t=take(req,18)
    assert t==(1<<(req.bit_length()-1) if req else 0)
    low=req&65535
    o=take(low,16)
    rr=bool(req&0x20000);ex=bool(req&0x10000)
    for index in range(2):
        e=dict(sig,ind_rr_index=index,abs_rr_loop=rr,stack_plus2_addr=ex,stack_pop=False,stack_loop=False)
        e.update(bank_req=low,bank_take=o)
        update(e,old_launch);update(e,old_hi)
        result=e['addr_reg_in[23:16]']
        e.update(bank_req=req,bank_take=t)
        update(e,new_hi)
        assert e['addr_reg_in[23:16]']==result,(req,index,t,o)
print('PASS N11e vs N11e1 upper byte: 524,288 request/index combinations, exact selected data signature')
# For all low address bit patterns and all override flags (including
# hypothetical overlaps), compare both equations for each individual bit.
count=0
for rr,ex,pop,loop,im2 in product(range(2),repeat=5):
    e=dict(abs_rr_loop=rr,stack_plus2_addr=ex,stack_pop=pop,stack_loop=loop,im2_vec_loop=im2)
    for bits in product(range(2),repeat=7):
        e.update(dict(zip(['addr_plus2','adda_out','addr_alu8','addr_alu','addr_hl','addr_pc','addr_sp'],[v*0xffff for v in bits])))
        update(e,old_launch);update(e,old_lo)
        result=e['addr_reg_in[15:0]']
        update(e,new_launch);update(e,new_lo)
        assert result==e['addr_reg_in[15:0]'],(rr,ex,pop,loop,im2,bits)
        count+=1
print(f'PASS N11e vs N11e1 low word: {count:,} select/data combinations')
# Ensure every I/O override and the EXTINT update conditions are literally
# unchanged, including TRAN_RSTVAL hold and output inhibit clearing.
assert flat(expr(top,'tran_sel'))==flat(expr(ref,'tran_sel'))
assert flat(expr(ext,'ld_io_addr'))==flat(expr(ref,'ld_io_addr'))
assert flat(expr(ext,'ld_mem_addr'))==flat(expr(ref,'ld_mem_addr'))
old_block=ref[ref.index('    else if (cpu_ce) if (|tran_sel) begin'):].strip()
assert old_block.replace('addr_reg_in[15:0];','io_addr_reg_in;') in ext
assert "io_addr_out  <= 16'h0000;" in ext
assert 'wire [15:0] io_addr_reg_in;' in top
assert len(re.findall(r'\.io_addr_reg_in\(io_addr_reg_in\)',top))==2
assert 'output [15:0] io_addr_reg_in;' in dp and 'input  [15:0] io_addr_reg_in;' in ext
tc=codes(top,['tran_sel'])
ec=codes(ext,['ld_io_addr'])
flags=('im0_ack','im0_fetch','im2_push_start','im2_vec_loop','im2_push_end','im2_vec_end',
       'mix_ret_restart','jp_extra','abs_rr_loop','stack_loop')
n=0
for bits in product(range(2),repeat=len(flags)):
    e=dict(zip(flags,bits))
    for raw in range(64):
        e['tran_sel_raw']=raw; update(e,tc);tran=e['tran_sel']
        if tran&macros['TRAN_IO']:
            assert not(e['abs_rr_loop'] or e['stack_loop'] or e['im2_vec_loop'])
        for ex,pop in product(range(2),repeat=2):
            e.update(stack_plus2_addr=bool(ex and e['stack_loop']),stack_pop=pop,
                addr_plus2=0x1234,adda_out=0x5678,addr_alu8=0x00a5,addr_alu=0x1230,
                addr_hl=0x0400,addr_pc=0x8000,addr_sp=0x0020)
            update(e,old_launch);update(e,old_lo);old=e['addr_reg_in[15:0]']
            update(e,new_launch);update(e,new_lo);new=e['io_addr_reg_in']
            for ce,inh in product(range(2),repeat=2):
                e['output_inh']=inh;update(e,ec)
                active=bool(ce and tran and e['ld_io_addr'])
                old_next=(0 if inh else old) if active else 0xdead
                new_next=(0 if inh else new) if active else 0xdead
                assert old_next==new_next
                n+=1
print(f'PASS I/O address latch: {n:,} transaction/override/data/CE/inhibit cases')
print('PASS port connections, unchanged I/O reset and bus update controls.')
print('LIMIT: binary expressions and static wiring; HDL compile/simulation, Gowin and board not executed.')
