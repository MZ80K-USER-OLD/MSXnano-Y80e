#!/usr/bin/env python3
"""Evaluate the N7c1 RTL equations against N7b2a behavior.
Binary combinational comparison, not HDL simulation or synthesis.
Test every raw opcode-flag combination, including unreachable overlaps.
"""
import re
from itertools import product
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
rtl=(src/'datapath.v').read_text()
defs=(src/'defines.v').read_text()
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defs)}
def expr(n):
    m=re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',rtl)
    assert m,n
    return m[1].strip()
def compile_expr(e):
    # Handle only the restricted syntax of the tested equations.
    e=re.sub(r'\{8\{([^{}]+)\}\}',r'(-int(\1))',e)
    e=re.sub(r'\(&([A-Za-z_]\w*)\[(\d+):(\d+)\]\)',lambda m:
        f'((({m[1]}>>{m[3]}) & {(1<<(int(m[2])-int(m[3])+1))-1}) == {(1<<(int(m[2])-int(m[3])+1))-1})',e)
    e=re.sub(r'\b([A-Za-z_]\w*)\[(\d+):(\d+)\]',lambda m:
        f'(({m[1]}>>{m[3]}) & {(1<<(int(m[2])-int(m[3])+1))-1})',e)
    e=re.sub(r'\b([A-Za-z_]\w*)\[(\d+)\]',r'((\1>>\2)&1)',e)
    e=re.sub(r"`(\w+)",lambda m:str(macros[m[1]]),e)
    e=e.replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'!(?!=)',' not ',e)
    def ternary(e):
        questions = [i for i,c in enumerate(e) if c=='?']
        if not questions: return e
        q=questions[0]
        # Find matching colon, ignoring colons in nested ternaries.
        nested=0
        for j in range(q+1,len(e)):
            if e[j]=='?': nested+=1
            elif e[j]==':':
                if nested: nested-=1
                else: return '('+ternary(e[q+1:j])+' if '+ternary(e[:q])+' else '+ternary(e[j+1:])+')'
        raise ValueError(e)
    return compile(' '.join(ternary(e).split()),'<N7c1 RTL equation>','eval')
def codes(names):return [(n,compile_expr(expr(n))) for n in names]
scope={'__builtins__':{},'int':int}
def update(env,code):
    for n,c in code:env[n]=eval(c,scope,env)
flags=['op_call','op_rst','op_ret','op_push_main','op_pop_main',
       'op_push_index','op_pop_index','op_ex_sp','op_pea']
names=['ctrl_call','ctrl_rst','ctrl_ret','ctrl_push','stack_main_page',
       'stack_index_page','stack_page','pea24','stack_main_push_op','stack_main_pop_op',
       'stack_push','stack_pop','stack_ex','stack_wr1b','stack_rd2b','stack_wr2b',
       'stack_main_extra','stack_index_extra','stack_ex_extra','stack_loop']
c=codes(names)
count=0
# Enumerate all encodings of page_reg and all flag combinations.
# For the state only equality to WR1B/RD2B/WR2B is meaningful:
# the fourth representative is the entire "all other states" class.
main=macros['MAIN_PG'];dd=macros['DD_PAGE'];fd=macros['FD_PAGE'];ed=macros['ED_PAGE']
wr1=macros['sWR1B'];rd2=macros['sRD2B'];wr2=macros['sWR2B']
for page,native,long,third in product(range(16),range(2),range(2),range(2)):
    for bits in product(range(2),repeat=len(flags)):
        e=dict(zip(flags,bits))
        e.update(page_reg=page,native_ctrl=native,data_long=long,stack_third=third,ctrl_irq=False,ctrl_iret=False,mixed_irq=False,mixed_ret=False,mix_push_loop=False,mix_ret_adl=False,mixed_call=False,mixed_rst=False,mixed_push=False,imm_long=False)
        # N9: model the same-edge page decode, proven separately.
        e.update(page_is_main=page==main, page_is_ed=page==ed,
                 page_is_dd=page==dd, page_is_fd=page==fd,
                 page_is_index=page in (dd,fd),
                 page_is_cb=page==macros['CB_PAGE'],
                 page_is_indexcb=page in (macros['DDCB_PG'],macros['FDCB_PG']))
        call,rst,ret,push_m,pop_m,push_i,pop_i,ex,pea=bits
        stack_page=page in (main,dd,fd)
        ctrl_push=native and page==main and (call or rst)
        ctrl_ret=native and page==main and ret
        # N12a: intended change only for PEA; use instruction width.
        old_push=bool((long and page==ed and pea) or
            (long and stack_page and (ctrl_push or (push_m if page==main else push_i))))
        old_pop=bool(long and stack_page and (ctrl_ret or (pop_m if page==main else pop_i)))
        old_ex=bool(long and stack_page and ex)
        for state in (0,wr1,rd2,wr2):
            e['state_reg']=state
            update(e,c)
            old_loop=not third and ((old_push and state==wr1) or
                     ((old_pop or old_ex) and state==rd2) or (old_ex and state==wr2))
            assert tuple(bool(e[n]) for n in ['stack_push','stack_pop','stack_ex','stack_loop'])==(old_push,old_pop,old_ex,old_loop),(page,bits,native,long,third,state)
            count+=1
print(f'PASS stack instruction/state/page and extra-cycle decode: {count:,} combinations')

# PC relative bank selection: exhaust all bank values, direction and
# boundary decisions, including bank 00/FF wrapping.
c=codes(['pc_rel_adjusted','pc_rel_bank'])
nr=0
for bank,wrap,sign in product(range(256),range(2),range(2)):
    e=dict(pc_reg=bank<<16,pc_rel_wrap=wrap,din0_reg=sign<<7,
           pc_dec_bank=(bank-1)&255,pc_inc_bank=(bank+1)&255)
    update(e,c)
    old=(bank+(-1 if sign else 1))&255 if wrap else bank
    assert e['pc_rel_bank']==old
    nr+=1
print(f'PASS PC relative bank selection: {nr:,} combinations')

# Stack bank selection: exhaustive independent selectors and bank bytes;
# for the low word there are only four boundary-equivalence classes:
# 0000, FFFE, FFFF, and all other values.
c=codes(['stack_addr_bank'])
ns=0
for bank,low,push,p1,p2 in product(range(256),(0,1,0xfffe,0xffff),range(2),range(2),range(2)):
    e=dict(spl_reg=bank<<16|low,spl_low_wrap_inc=low==0xffff,spl_low_wrap_dec=low==0,
           spl_inc_bank=(bank+1)&255,spl_dec_bank=(bank-1)&255,
           stack_push_addr=push,stack_plus1_addr=p1,stack_plus2_addr=p2,mixed_push=False,mixed_ret=False,stack_use_long=True)
    update(e,c)
    old=((bank-1)&255 if push and low==0 else
         (bank+1)&255 if (p1 and low==0xffff) or (p2 and low>=0xfffe) else bank)
    assert e['stack_addr_bank']==old,(bank,low,push,p1,p2)
    ns+=1
print(f'PASS SP bank priority and wrap: {ns:,} combinations')
# Unchanged +2 and native address adder, carry candidates and stage count.
assert "wire [15:0] addr_plus2 = addr_plus2_base + 16'd2;" in rtl
assert 'assign addr_sum = adda_full + addr_b_operand;' in rtl
assert 'wire [7:0] pc_inc_bank = pc_reg[23:16] + 8\'d1;' in rtl
print(f'PASS N7c1 equations: {count+nr+ns:,} combinations total')
print('NOTE: binary expression comparison only; not RTL simulation or a timing report.')
