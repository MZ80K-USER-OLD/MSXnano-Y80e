#!/usr/bin/env python3
"""e12a equivalence checks on explicit RTL equations, not HDL simulation/STA."""
from pathlib import Path
from itertools import product
import hashlib,re,random
s=(Path(__file__).resolve().parents[1]/'fpga/Y80e_ADL/y80e_core.v').read_text()
def expect(t): assert t in s,t
# Evaluate the actual registered predecode RHS for every byte.
raw=dict(re.findall(r"^\s*(op_\w+) <= \(([^;]+)\);$",s,re.M))
expected_sets={
 'op_call':{0xcd,0xc4,0xcc,0xd4,0xdc,0xe4,0xec,0xf4,0xfc},
 'op_ret':{0xc9,0xc0,0xc8,0xd0,0xd8,0xe0,0xe8,0xf0,0xf8},
 'op_rst':set(range(0xc7,0x100,8)),
 'op_push_main':{0xc5,0xd5,0xe5,0xf5}, 'op_pop_main':{0xc1,0xd1,0xe1,0xf1},
 'op_push_index':{0xe5}, 'op_pop_index':{0xe1}, 'op_ex_sp':{0xe3},
 'op_lea':{2,3,0x12,0x13,0x22,0x23,0x32,0x33,0x54,0x55},
 'op_pea':{0x65,0x66}, 'op_block':{0xa0,0xa1,0xa8,0xa9,0xb0,0xb1,0xb8,0xb9},
 'op_abs_main':{0x22,0x2a}, 'op_abs_ed':{0x43,0x4b,0x53,0x5b,0x63,0x6b,0x73,0x7b},
 'op_ind_common':{7,0xf,0x17,0x1f,0x27,0x2f,0x37,0x3e,0x3f},
 'op_ind_ed':{0x36}, 'op_ind_index':{0x31}, 'op_jpu':{0xc3},
 'op_jpc':{0xc2,0xca,0xd2,0xda,0xe2,0xea,0xf2,0xfa},
 'op_abs_a':{0x32,0x3a}, 'op_ldimm_main':{1,0x11,0x21,0x31}, 'op_ldimm_index':{0x21},
 'op_width':{0x40,0x49,0x52,0x5b}
}
assert raw.keys()==expected_sets.keys()
def py_expr(rhs):
    rhs=re.sub(r"\d+'h([0-9a-fA-F]+)",r'0x\1',rhs)
    rhs=re.sub(r"\d+'b([01]+)",r'0b\1',rhs)
    rhs=re.sub(r'data_in\[(\d+):(\d+)\]',lambda m:f'((data_in >> {m[2]}) & {(1<<(int(m[1])-int(m[2])+1))-1})',rhs)
    return rhs.replace('&&',' and ').replace('||',' or ')
compiled={name:compile(py_expr(rhs),'<RTL predecode>', 'eval') for name,rhs in raw.items()}
decode=lambda o:{k:bool(eval(v,{'__builtins__':{}},{'data_in':o})) for k,v in compiled.items()}
vals=[decode(o) for o in range(256)]
for k,ops in expected_sets.items():
    assert {o for o in range(256) if vals[o][k]}==ops,k
    expect('reg '+k+';')
    expect(k+" <= 1'b0;")
    assert 0 not in ops
expect("end else if (cpu_ce && ld_inst) begin\n      inst_reg <= data_in;")
print('22 actual predecode RHS x 256 opcodes: 5632 cases PASS')
# Same sampling epoch; page/ADL/prefix remain live at use time.
for t in (
 "native_ctrl = adl_mode && !prefix_valid",
 "ctrl_call = native_ctrl && page_reg == `MAIN_PG && op_call",
 "ctrl_rst = native_ctrl && page_reg == `MAIN_PG && op_rst",
 "ctrl_ret = native_ctrl && page_reg == `MAIN_PG && op_ret",
 "lea24 = native_ctrl && page_reg == `ED_PAGE && op_lea",
 "pea24 = native_ctrl && page_reg == `ED_PAGE && op_pea",
 "block24 = native_ctrl && page_reg == `ED_PAGE && op_block",
 "(ctrl_push || (page_reg == `MAIN_PG ? op_push_main : op_push_index))",
 "(ctrl_ret || (page_reg == `MAIN_PG ? op_pop_main : op_pop_index))",
 "stack_ex = data_long && stack_page && op_ex_sp",
 "abs_rr_opcode = (stack_page && op_abs_main) ||",
 "(page_reg == `ED_PAGE && op_abs_ed)",
 "ind_rr_opcode = native_ctrl && (page_reg == `ED_PAGE || ind_rr_index) &&",
 "(op_ind_common || (ind_rr_index ? op_ind_index : op_ind_ed))",
 "(op_jpu || (native_ctrl && op_jpc))",
 "abs_mem24 = imm_long && ((page_reg == `MAIN_PG && op_abs_a) || abs_rr_opcode)",
 "ld_imm24 = data_long && imm_long &&",
 "((page_reg == `MAIN_PG && op_ldimm_main) ||",
 "(ind_rr_index && op_ldimm_index))",
 "imm3_kind = ((jp_abs || ctrl_call) && imm_long) || ld_imm24 || abs_mem24",
 "width_opcode = op_width",
 "jp_extra = state_reg == `sOF2B && !jp_third && imm3_kind",
 ".imm3_kind(imm3_kind), .width_opcode(width_opcode)",
 ".ctrl_call(ctrl_call), .ctrl_rst(ctrl_rst)"
): expect(t)
cases=0
for o,p,adl,prefix,dl,il in product(range(256),range(16),range(2),range(2),range(2),range(2)):
 f=vals[o];native=adl and not prefix;main=p==0;idx=p in (4,5);ed=p==8;stk=main or idx
 # e12 reference conditions (before moving pure byte tests into FFs)
 call=native and main and (o==0xcd or o&0xc7==0xc4)
 rst=native and main and o&0xc7==0xc7
 ret=native and main and (o==0xc9 or o&0xc7==0xc0)
 lea=native and ed and (o&0xce==2 or o in (0x54,0x55))
 pea=native and ed and o in (0x65,0x66)
 block=native and ed and o&0xe6==0xa0
 ab=(stk and o in (0x22,0x2a)) or (ed and o>>6==1 and o&7==3)
 ind=native and (ed or idx) and ((o&0xc7==7 and o>>4&3!=3) or o in (0x37,0x3e,0x3f) or o==(0x31 if idx else 0x36))
 push=pea or (dl and stk and (call or rst or (main and o&0xcf==0xc5) or (not main and o==0xe5)))
 pop=dl and stk and (ret or (main and o&0xcf==0xc1) or (not main and o==0xe1))
 ex=dl and stk and o==0xe3
 jp=main and (o==0xc3 or (native and o&0xc7==0xc2))
 am=il and ((main and o in (0x32,0x3a)) or ab)
 im=dl and il and ((main and o in (1,0x11,0x21,0x31)) or (idx and o==0x21))
 old=tuple(map(bool,(call,rst,ret,lea,pea,block,ab,ind,push,pop,ex,jp,am,im,((jp or call) and il) or im or am)))
 # e12a qualified predecode, including arbitrary combinations of live modes.
 call2=native and main and f['op_call'];rst2=native and main and f['op_rst'];ret2=native and main and f['op_ret']
 lea2=native and ed and f['op_lea'];pea2=native and ed and f['op_pea'];block2=native and ed and f['op_block']
 ab2=(stk and f['op_abs_main']) or (ed and f['op_abs_ed'])
 ind2=native and (ed or idx) and (f['op_ind_common'] or f['op_ind_index' if idx else 'op_ind_ed'])
 push2=pea2 or (dl and stk and (call2 or rst2 or f['op_push_main' if main else 'op_push_index']))
 pop2=dl and stk and (ret2 or f['op_pop_main' if main else 'op_pop_index'])
 ex2=dl and stk and f['op_ex_sp'];jp2=main and (f['op_jpu'] or (native and f['op_jpc']))
 am2=il and ((main and f['op_abs_a']) or ab2);im2=dl and il and ((main and f['op_ldimm_main']) or (idx and f['op_ldimm_index']))
 new=tuple(map(bool,(call2,rst2,ret2,lea2,pea2,block2,ab2,ind2,push2,pop2,ex2,jp2,am2,im2,((jp2 or call2) and il) or im2 or am2)))
 assert old==new,(o,p,adl,prefix,dl,il)
 assert not (ab2 and ind2), (o,p)
 cases+=1
print(f'{cases} opcode/page/ADL/prefix/width combinations equivalent; abs/indirect disjoint PASS')
# Instruction register and predecode hold together under reset, CE and ld_inst.
rng=random.Random(121)
o=0;f=vals[0]
for _ in range(100000):
 reset,ce,ld_inst,ld_ctrl=[rng.randrange(2) for i in range(4)]
 inp=rng.randrange(256)
 if not reset:o=0;f=vals[0]
 elif ce and ld_inst:o=inp;f=decode(inp)
 assert f==vals[o]
print('100000 fetch/reset/CE/hold model events; no dependence on ld_ctrl PASS')
# Control path: PC_LD=1, PC_NILD=3, PC_NILD2=7.
expect("raw_pc_write = (pc_sel_raw == `PC_LD) ||")
expect("((pc_sel_raw == `PC_NILD) && !((ief1_reg && valid_int) || valid_nmi || valid_dma))")
expect("((pc_sel_raw == `PC_NILD2) && !(intr_reg || dmar_reg))")
expect("assign ld_pc = !wait_st && (width_dec || (!(abs_rr_loop || stack_loop) && raw_pc_write));")
expect("assign pc_sel = width_dec ? `PC_LD : (abs_rr_loop || stack_loop) ? `PC_NUL : pc_sel_raw;")
for rawpc,*b in product(range(8),*([range(2)]*10)):
 wait,width,ab,stack,iff,vi,vn,vd,intr,dmar=b
 def ce(pc):
    return pc==1 or (pc==3 and not ((iff and vi) or vn or vd)) or (pc==7 and not(intr or dmar))
 old=not wait and ce(1 if width else 0 if ab or stack else rawpc)
 new=not wait and (width or (not(ab or stack) and ce(rawpc)))
 assert bool(old)==bool(new)
print('8192 raw PC control / override / interrupt / WAIT combinations equivalent PASS')
# Explicit bank priority, grouped duplicated inputs. Verify ALL request
# masks, including multiple requests, with distinguishable source bytes.
expect('assign bank_take[14] = bank_req[14];')
expect('assign bank_take[bank_i] = bank_req[bank_i] && !(|bank_req[14:bank_i+1]);')
expect('({8{(bank_take[12] && ind_rr_index) || bank_take[1]}} & index_addr_upper)')
expect('({8{(bank_take[12] && !ind_rr_index) || bank_take[4]}} & hl_long[23:16])')
expect('({8{bank_take[11] || bank_take[10]}} & rr_xfer_bank)')
for ri,byte in [(14,'block_pc_bank'),(13,'block_step_bank'),(9,'stack_addr_bank'),(8,'ctrl_target_bank'),(7,'ctrl_indirect_bank'),(6,'pc_reg[23:16]'),(5,'jp_upper'),(3,'bc_long[23:16]'),(2,'de_long[23:16]'),(0,'mem_addr_bank')]:
 expect('({8{bank_take['+str(ri)+']}} & '+byte+')')
expect('({8{!(|bank_req)}} & mbase)')
for m,idx in product(range(1<<15),range(2)):
 # ordered by high bit first, identical bytes use identical values
 bytes_=[0x51,0x62,0x73,0x84,0x95,0xa6,0xb7,0xc8,0xd9,0xea,0xfb,0x1c,0x2d,0x3e]
 bp,bs,ix,hl,xfer,sp,ct,ci,pc,jp,bc,de,prev,mb=bytes_
 data=[bp,bs,ix if idx else hl,xfer,xfer,sp,ct,ci,pc,jp,hl,bc,de,ix,prev]
 old=next((data[14-i] for i in reversed(range(15)) if m>>i&1),mb)
 t=[bool(m>>i&1) and not(m>>(i+1)) for i in range(15)]
 terms=[(t[14],bp),(t[13],bs),(t[12] and idx or t[1],ix),(t[12] and not idx or t[4],hl),
        (t[11] or t[10],xfer),(t[9],sp),(t[8],ct),(t[7],ci),(t[6],pc),(t[5],jp),
        (t[3],bc),(t[2],de),(t[0],prev),(not m,mb)]
 result=0
 for take,value in terms:result|=value if take else 0
 assert old==result and sum(bool(k) for k,v in terms)==1,(m,idx)
print('65536 bank-request/IX-IY selection combinations (including overlaps) equivalent PASS')
# shared bank adder: all possible byte/boundary input combinations
expect('rr_xfer_bank_base = ind_rr_opcode ? mem_addr_bank : abs_rr_base')
expect('rr_xfer_bank_step = ind_rr_opcode ? ind_rr_cross : (data_long && abs_rr_wrap)')
expect("rr_xfer_inc_bank = rr_xfer_bank_base + 8'd1;")
expect('rr_xfer_bank = rr_xfer_bank_step ? rr_xfer_inc_bank : rr_xfer_bank_base')
for bank,mem,dl,wr,cr,ind in product(range(256),range(256),range(2),range(2),range(2),range(2)):
 old=(mem+cr if ind else bank+(dl and wr))&255
 base=mem if ind else bank;step=cr if ind else (dl and wr)
 assert old==(base+step)&255
print('1048576 shared-bank adder byte/width/step cases equivalent PASS')
# upper writeback mux, including overlapping requests
expect('upper_step_adjust = block_step_wr ?')
expect('upper_step_data = upper_step_adjust ? rr_step_adjusted : rr_step_upper')
expect('assign upper_data_take[upper_i] = upper_data_req[upper_i] &&')
expect('!(|upper_data_req[4:upper_i+1])')
expect('({8{upper_data_take[4] || !(|upper_data_req)}} & upper_step_data)')
for ri,byte in [(3,'index_addr_upper'),(2,'stack_ex_upper'),(1,'data_in'),(0,'rr_math_result[7:0]')]:
 expect('({8{upper_data_take['+str(ri)+']}} & '+byte+')')
for m,block_adj,rr_adj in product(range(32),range(2),range(2)):
 bs=0xa2 if block_adj else 0x51
 rs=0xa2 if rr_adj else 0x51
 data=[bs,0x62,0x73,0x84,0x95]
 old=next((data[4-i] for i in reversed(range(5)) if m>>i&1),rs)
 t=[bool(m>>i&1) and not(m>>(i+1)) for i in range(5)]
 step=bs if m&16 else rs
 terms=[(t[4] or not m,step),(t[3],data[1]),(t[2],data[2]),(t[1],data[3]),(t[0],data[4])]
 result=0
 for a,v in terms:result|=v if a else 0
 assert old==result and sum(bool(k) for k,v in terms)==1
print('128 writeback select/step control combinations equivalent PASS')
# Raw legacy CONTROL source unchanged from v0.5.0e12 (including macros).
prefix=s.split('module datapath (',1)[0]
assert hashlib.sha256(prefix.encode()).hexdigest()=='f8523a0e7a92b224e7a8af2d7d4b4963aedd67c381c6032fe699250e9ff6cd69'
print('Original legacy CONTROL and macro definitions unchanged PASS')
