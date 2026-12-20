#!/usr/bin/env python3
"""Two-state equation checks, not RTL simulation or formal netlist equivalence."""
from itertools import product
from pathlib import Path
import hashlib
s=(Path(__file__).resolve().parents[1]/'fpga/Y80e_ADL/y80e_core.v').read_text()
for token in ['upper_arith_data = block24 ? block_step_bank : rr_math_result[7:0]', 'upper_src_lea = lea24;', 'upper_src_ex = stack_ex;', 'upper_src_mem = ld_imm24 || abs_rr_opcode || ind_rr_opcode || stack_pop;', 'upper_src_arith = !(upper_src_lea || upper_src_ex || upper_src_mem);', 'upper_de_data = upper_ex_dehl ? hl_long[23:16] : upper_write_data;', 'upper_hl_data = upper_ex_dehl ? de_long[23:16] : upper_write_data;']:
 assert token in s,token
for src,data in [('arith','upper_arith_data'),('lea','index_addr_upper'),('ex','stack_ex_upper'),('mem','data_in')]:
 assert '({8{upper_src_'+src+'}} & '+data+')' in s
# Exhaustively enumerate opcode/page and live width/mode conditions. Each
# possible write event is allowed independently of microstate, an overapproximation.
n=0; writes=0
for o,p,adl,prefix,dl,il in product(range(256),range(16),range(2),range(2),range(2),range(2)):
 native=adl and not prefix; main=p==0; idx=p in (4,5); ed=p==8; stk=main or idx
 lea=native and ed and (o&0xce==2 or o in (0x54,0x55))
 block=native and ed and o&0xe6==0xa0
 ex=dl and stk and o==0xe3
 ab=(stk and o in (0x22,0x2a)) or (ed and o&0xc7==0x43)
 ind=native and (ed or idx) and ((o&0xc7==7 and o>>4&3!=3) or o in (0x37,0x3e,0x3f) or o==(0x31 if idx else 0x36))
 ret=native and main and (o==0xc9 or o&0xc7==0xc0)
 pop=dl and stk and (ret or (main and o&0xcf==0xc1) or (idx and o==0xe1))
 imm=dl and il and ((main and o in (1,0x11,0x21,0x31)) or (idx and o==0x21))
 math=(stk and o&0xcf==9) or (ed and o&0xc7==0x42)
 step=dl and o&0xc7==3 and ((main and o>>4&3!=3) or (idx and o>>4&3==2))
 mem=imm or ab or ind or pop
 src=[not(lea or ex or mem or math),lea,ex,mem,math]
 assert sum(src)==1,(o,p,src)
 new_src=[not(lea or ex or mem),lea,ex,mem]
 assert new_src==[src[0] or src[4],*src[1:4]],(o,p,src,new_src)
 # old mux selects block/LEA/EX/memory/math/default step on a write.
 possible=[block,lea,ex,imm or ((ab or ind) and (not bool(o&8) if ind else bool(o&8))) or (pop and not ret and not(main and o>>4&3==3)),dl and math,step]
 for i,allowed in enumerate(possible):
  if allowed:
   assert src[[0,1,2,3,4,0][i]],(o,p,i,src)
   assert (i==0)==bool(block),(o,p,i)
   writes+=1
 n+=1
print(f'{n} opcode/page/mode/width cases, {writes} possible write events: source selection and step correction PASS')
# Historical e12b destination decoder reference model (new RTL uses wr_addr;
# check_e12c.py tests the actual common selector).
# Destination decoder equivalence for arbitrary overlapping requests,
# destination encodings, bank selection, exchange, CPU CE and reset.
n=0
for flags,ld,xd,rd,sp,alt,exchange in product(range(64),range(8),range(8),range(8),range(2),range(2),range(2)):
 lea,bc,de,hl,xfer,regular=[bool(flags>>i&1) for i in range(6)]
 block=bc or de or hl; wr=lea or block or xfer or regular
 old=ld if lea else (0 if bc else 1 if de else 2) if block else xd if xfer else 5 if sp else rd
 take_b=not lea and block;take_x=not lea and not block and xfer;take_r=wr and not lea and not block and not xfer and not sp
 ce=[(take_b and (i==0 if bc else i==1 if de else i==2)) or (lea and ld==i) or (take_x and xd==i) or (take_r and rd==i) for i in range(5)]
 assert ce==[wr and old==i for i in range(5)]
 # Compare per-register write source (None = hold), including EX priority.
 old_w=[None]*8;new_w=[None]*8
 def loc(i):return i+3*alt if i<3 else i+3
 if exchange:old_w[loc(1)]='HL';old_w[loc(2)]='DE'
 elif wr and old<5:old_w[loc(old)]='BUS'
 for i in range(5):
  if exchange and i in (1,2):new_w[loc(i)]='HL' if i==1 else 'DE'
  elif not exchange and ce[i]:new_w[loc(i)]='BUS'
 assert old_w==new_w
 n+=1
print(f'{n} historical e12b destination reference cases PASS')
assert hashlib.sha256(s.split('module datapath (',1)[0].encode()).hexdigest()=='f8523a0e7a92b224e7a8af2d7d4b4963aedd67c381c6032fe699250e9ff6cd69'
print('Legacy CONTROL and macros unchanged PASS')
