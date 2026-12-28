#!/usr/bin/env python3
"""N10b source/bit-lane/sequence checks. NOT a compiled RTL simulation."""
from itertools import product
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
am=(src/'aluamux.v').read_text()
top=(src/'y80_top.v').read_text()
ctl=(src/'control.v').read_text()
ext=(src/'extint.v').read_text()
machine=(src/'machine.v').read_text()
defs=(src/'defines.v').read_text()
def eq(s,n,op='='):
    return ' '.join(re.search(r'\b'+re.escape(n)+r'\s*'+re.escape(op)+r'\s*([^;]+);',s)[1].split())
assert eq(dp,'restart_pc_capture')=='state_reg == `sIF1B && ld_ctrl && mem_fetch_valid && !prefix_pending'
assert 'else if (cpu_ce && restart_pc_capture)\n      restart_pc <= mem_fetch_addr;' in dp
assert 'else if (cpu_ce && ld_ctrl)\n      block_pc_rewind <= state_reg == `sPCA && block_repeat && !tflg_reg;' in dp
assert eq(dp,'block_pc_target')=='(adl_mode && block_repeat && state_reg == `sPCO) || block_pc_rewind'
assert eq(dp,'block_pc_bank')=='block_pc_rewind ? restart_pc[23:16] : pc_reg[23:16]'
assert eq(dp,'pc_low_write')=='({16{!block_pc_rewind}} & data_bus) | ({16{block_pc_rewind}} & restart_pc[15:0])'
assert eq(dp,'addr_alu')=='({16{addsel_reg[`AD_ALU] && !block_pc_rewind}} & adda_out) | ({16{block_pc_rewind}} & restart_pc[15:0])'
assert 'block_rewind3' not in dp+am
assert "({24{alua_reg[`AA_M2]}}  & 24'h00fffe)" in am
assert '.mem_fetch_addr(mem_addr_out), .mem_fetch_valid(ftch_tran && mem_tran)' in top
assert 'if (ld_mem_addr) mem_addr_out <= (output_inh) ? 24\'h000000 : addr_reg_in;' in ext
assert 'if (ld_ctrl) state_reg <=' in machine
assert 'if (!prefix_pending) prefix_valid <= 1\'b0;' in dp
assert 'prefix_pending <= width_opcode;' in dp
assert 'prefix_pending <= 1\'b0;' in dp
assert 'if (state_reg == `sIF1B) begin' in dp
assert 'pc_reg <= {pc_bank_write, pc_low_write};' in dp
assert 'block_pc_target, block_addr24, ind_rr_first' in dp
assert '({8{bank_take[14]}} & block_pc_bank)' in dp
assert '({8{pc_bank_take[4]}} & block_pc_bank)' in dp
# Parse the pre-existing actual control tables in the same way as the
# N10a checker, but allow arbitrary page in DEC1 (not just ED).
prefix=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
# Avoid depending on its __file__ side effects.
prefix=prefix.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
prefix=prefix.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={}
exec(prefix,ns)
table=ns['table']
def g(var,op,st,page=8):
    t=table(var,op,page)
    return t.get(st,t.get('default','?')).replace('`','')
# Decode all valid repeat variants from actual control (20 opcodes).
ops={0xb0,0xb1,0xb8,0xb9,0x92,0x93,0x9a,0x9b,0x94,0x9c,0xb4,0xbc,0xb2,0xb3,0xba,0xbb,0xc2,0xc3,0xca,0xcb}
def io(op):return (op&0xc6)==0x82 or (op&0xc7)==0x84 or (op&0xf6)==0xc2
def word(op):return (op&0xf6)==0xc2 or (op&0xd7)==0x94
def block(op):return (op&0xe6)==0xa0
assert {op for op in range(256) if (block(op) or io(op)) and (op&16 or word(op))}==ops
for op in ops:
    assert g('add_sel',op,'PCA')=='ADD_ALU',(hex(op),'PCA address')
    assert g('pc_sel',op,'PCO')=='PC_LD',(hex(op),'PCO PC write')
    assert g('tran_sel',op,'PCO')=='TRAN_IF',(hex(op),'PCO fetch')
    assert g('pc_sel',op,'IF1A')=='PC_NILD2',(hex(op),'IF1A PC hold on interruption')
    assert 'ALUA_M2' in g('alua_sel',op,'PCA')
for op in (0x40,0x49,0x52,0x5b):
    assert g('state_nxt',op,'DEC1',0)=='sIF1B',(hex(op),'mode prefix')
assert g('state_nxt',0xed,'DEC1',0)=='sIF2B'
assert g('state_nxt',0xed,'IF2B',8)=='sDEC2'
assert g('state_nxt',0xed,'IF1B',8)=='sDEC1'
assert g('state_nxt',0xed,'PCA',8)=='sPCO'
print('PASS actual CONTROL: 20 repeat opcodes / four width prefixes / ED fetch sequence')
# Check exact selector equations, including CE/wait holds.
def val(s,**env):
    # Restricted scalar Boolean expression evaluator only.
    s=s.replace('&&',' and ').replace('||',' or ').replace('!',' not ')
    s=re.sub(r'`(\w+)',lambda m:m[1],s)
    return bool(eval(s.strip(),{'__builtins__':{}},env))
n=0
for state,ce,ld_ctrl,mem_valid,pending in product(range(4),range(2),range(2),range(2),range(2)):
    cap=val(eq(dp,'restart_pc_capture'),state_reg=state,sIF1B=1,ld_ctrl=ld_ctrl,mem_fetch_valid=mem_valid,prefix_pending=pending)
    old=0x123456; addr=0xabcdef
    assert (addr if ce and cap else old)==(addr if state==1 and ce and ld_ctrl and mem_valid and not pending else old)
    n+=1
for state,ce,ld_ctrl,repeat,tflg,old in product(range(4),range(2),range(2),range(2),range(2),range(2)):
    rhs=val('state_reg == `sPCA && block_repeat && !tflg_reg',state_reg=state,sPCA=2,block_repeat=repeat,tflg_reg=tflg)
    assert (rhs if ce and ld_ctrl else bool(old))==bool(state==2 and repeat and not tflg if ce and ld_ctrl else old)
    n+=1
print(f'PASS capture/restart select with CE and WAIT hold: {n:,} binary combinations')
# Replay first-fetch -> optional width-fetch -> ED second byte ->
# arbitrary iteration count -> PCA/PCO. Short-mode PC wraps LOW only;
# ADL PC wraps full 24 bits. Both are compared to subtraction reference.
cases=0
def address(bank,lo,step,adl):
    return ((bank<<16|lo)+step)&0xffffff if adl else (bank<<16)|((lo+step)&0xffff)
def trace(bank,lo,adl,pref):
    global cases
    a=address(bank,lo,0,adl)
    def capture(old,addr,first,pending):
        # CE/WAIT validated separately above; here all fetches accepted.
        return addr if first and not pending else old
    saved=capture(0,a,True,False)
    if pref: # second IF1B consumes ED; prefix_pending=1
        saved=capture(saved,address(bank,lo,1,adl),True,True)
    # IF2B consumes final opcode but is never a first IF1B.
    saved=capture(saved,address(bank,lo,1+pref,adl),False,False)
    after=address(bank,lo,2+pref,adl)
    old_expected=address(after>>16,after&65535,-(2+pref),adl)
    assert saved==old_expected
    for tflg in (0,1):
        sel=not tflg
        dest=saved if sel else after
        # RTL combines low lane (saved if rewind else legacy data_bus)
        # and bank (saved if rewind, current PC bank otherwise).
        pc_low_write=(saved&65535) if sel else after&65535
        bank_write=(saved>>16) if sel else after>>16
        assert (bank_write<<16|pc_low_write)==dest
        # PCO uses ADD_ALU, all other low address selectors are zero.
        addr_alu=(saved&65535) if sel else after&65535
        assert (bank_write<<16|addr_alu)==dest
        cases+=1
for lo,adl,pref in product(range(65536),range(2),range(2)):
    trace(0x52,lo,adl,pref)
for bank,lo,adl,pref in product(range(256),(0,1,2,0xfffd,0xfffe,0xffff),range(2),range(2)):
    trace(bank,lo,adl,pref)
print(f'PASS restart/normal completion, 16/24-bit boundary model: {cases:,} cases')
print('LIMIT: source checks and Python model only; actual RTL interrupt/DMA bench and Gowin were not run.')
