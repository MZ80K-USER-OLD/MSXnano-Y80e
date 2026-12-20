#!/usr/bin/env python3
"""Compare active upper register writes with e12b, using actual WREG decode.
Two-state model (not whole-RTL simulation/STA)."""
from pathlib import Path
from itertools import product
from functools import lru_cache
import hashlib,re
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
# Load the existing table decoder without running its other test cases.
exec('def decode'+(root/'sim/check_e7.py').read_text().split('def decode',1)[1].split('\ndef expect',1)[0])
pairs=[('BB','CC'),('DD','EE'),('HH','LL'),('IXH','IXL'),('IYH','IYL')]
for i,(h,l) in enumerate(pairs):
 assert f'wr_addr[`WR_{h}] && wr_addr[`WR_{l}]' in s
assert 'wire upper_pair_wr = upper_step_valid || rr_math_wr ||' in s
assert 'stack_ex_upper_wr || lea_wr || block_step_wr;' in s
assert 'wire upper_early_wr = upper_imm_wr || upper_mem_wr || stack_pop_upper_wr;' in s
assert '({5{upper_pair_wr}} & upper_word_sel)' in s
assert '({5{upper_early_wr}} & rr_transfer_sel[4:0])' in s
assert 'assign rr_transfer_sel[transfer_i] = (abs_rr_dest == transfer_i);' in s
assert '(abs_sp_opcode || (imm_sp_opcode && ld_imm24)) ? 3\'d5 :' in s
assert '(page_reg == `ED_PAGE || stack_push || stack_pop || ld_imm24) ?' in s
for i,reg in enumerate(('bc_long[23:16]','de_long[23:16]','hl_long[23:16]','ixu_reg','iyu_reg','spl_reg[23:16]')):
 assert f'({{8{{rr_transfer_sel[{i}]}}}} & {reg})' in s
assert 'wire [2:0] lea_dest' not in s and 'upper_regular_dest' not in s
assert 'assign wr_addr = (jp_extra && ctrl_call) ? `WREG_NUL : wr_addr_raw;' in s
# Decode real WREG constants, not a separately written table.
macros={n:int(bits,2) for n,bits in re.findall(r"`define\s+(WREG_\w+)\s+17'b([01]+)",s)}
bits={n:int(v) for n,v in re.findall(r"`define\s+WR_(\w+)\s+(\d+)\b",s)}
@lru_cache(None)
def raw(st,o,p):
 token=decode('register write control',st,o,p)
 assert token.startswith('`WREG_'),(st,o,p,token)
 val=macros[token[1:]]
 mask=sum((bool(val>>bits[h]&1) and bool(val>>bits[l]&1))<<i for i,(h,l) in enumerate(pairs))
 return val,mask
cases=active=pair_cases=early_cases=store_cases=0
# Iterate all modes, including combinations that are not produced by the
# prefix registers. Third-byte pending flags modeled only for their
# associated instruction class (set by the unchanged e12b loop logic).
for o,p,adl,pfx,dl,il in product(range(256),range(16),range(2),range(2),range(2),range(2)):
 native=adl and not pfx;main=p==0;idx=p in (4,5);ed=p==8;stk=main or idx
 r=o>>4&3
 lea=native and ed and (o&0xce==2 or o in (0x54,0x55))
 block=native and ed and o&0xe6==0xa0
 call=native and main and (o==0xcd or o&0xc7==0xc4)
 rst=native and main and o&0xc7==0xc7
 ret=native and main and (o==0xc9 or o&0xc7==0xc0)
 pea=native and ed and o in (0x65,0x66)
 push=pea or (dl and stk and (call or rst or (main and o&0xcf==0xc5) or (idx and o==0xe5)))
 pop=dl and stk and (ret or (main and o&0xcf==0xc1) or (idx and o==0xe1))
 ex=dl and stk and o==0xe3
 af=main and r==3 and (push or pop) and not call and not rst and not ret
 ab=(stk and o in (0x22,0x2a)) or (ed and o&0xc7==0x43)
 ind=native and (ed or idx) and ((o&0xc7==7 and r!=3) or o in (0x37,0x3e,0x3f) or o==(0x31 if idx else 0x36))
 read=(not bool(o&8)) if ind else bool(o&8)
 ind_dest=r if r!=3 else (4 if ((bool(p&1)^(o in (0x31,0x3e))) if idx else not(o&1)) else 3)
 abs_sp=ed and r==3 and ab
 imm_sp=main and o==0x31
 imm=dl and il and ((main and o in (1,0x11,0x21,0x31)) or (idx and o==0x21))
 math=dl and ((stk and o&0xcf==9) or (ed and o&0xc7==0x42))
 step=dl and o&0xc7==3 and ((main and r!=3) or (idx and r==2))
 # Old transfer encoding vs new one; only the additional immediate class
 # is allowed to differ. The paired lower decoder has no effect on stores.
 old_x=ind_dest if ind else 3 if p==4 else 4 if p==5 else 5 if abs_sp else 6 if af else r if (ed or push or pop) else 2
 new_x=ind_dest if ind else 3 if p==4 else 4 if p==5 else 5 if (abs_sp or (imm_sp and imm)) else 6 if af else r if (ed or push or pop or imm) else 2
 if ab or ind or push or pop or ex:
  assert old_x==new_x,(o,p,old_x,new_x)
  store_cases+=1
 cases+=1
 if not any((lea,block,ex,imm,dl and (ab or ind) and read,pop,math,step)):
  continue
 for st in ('IF1B','RD1A','RD2A','RD2B','WR1B','WR2B','BLK2','OF2B'):
  # Avoid decoding unrelated states/opcodes. All guards below depend on these.
  possible= (st=='IF1B' and (lea or math or step or ex or block)) or (block and st in ('RD1A','RD2A','RD2B','WR1B','WR2B','BLK2')) or (st=='OF2B' and imm) or (st=='RD2B' and ((dl and (ab or ind) and read) or (pop and not ret and not af)))
  if not possible:continue
  val,wsel=raw(st,o,p)
  for wait,ctrl,third,alt in product((0,1),repeat=4):
   ld_regf=bool(val>>bits['REG']&1) and not wait
   lea_wr=lea and st=='IF1B' and ld_regf
   bc=block and st in ('RD1A','RD2A') and ld_regf
   de=block and not(o&1) and st in ('RD2B','IF1B') and ld_regf
   hl=block and ld_regf and ((not(o&1) and st in ('WR1B','WR2B')) or (bool(o&1) and st=='BLK2'))
   blk=bc or de or hl
   math_wr=math and st=='IF1B' and not wait
   step_wr=step and st=='IF1B' and not wait
   ex_wr=ex and st=='IF1B' and ld_regf
   imm_wr=imm and st=='OF2B' and third and ctrl and not wait
   mem_wr=dl and (ab or ind) and read and st=='RD2B' and third and ctrl
   pop_wr=pop and not ret and not af and st=='RD2B' and third and ctrl
   xfer=mem_wr or pop_wr or ex_wr
   old_wr=lea_wr or blk or math_wr or step_wr or imm_wr or xfer
   lea_dest=(4 if o&1 else 3) if (o&0x40 or r==3) else r
   old_dst=lea_dest if lea_wr else (0 if bc else 1 if de else 2) if blk else old_x if xfer else 5 if imm_sp else 3 if p==4 else 4 if p==5 else 2 if math_wr else r
   old= (1<<old_dst) if old_wr and old_dst<5 else 0
   pair=step_wr or math_wr or ex_wr or lea_wr or blk
   early=imm_wr or mem_wr or pop_wr
   assert not(pair and early),(p,o,st)
   new=(wsel if pair else 0)|((1<<new_x) if early and new_x<5 else 0)
   assert old==new,(p,o,adl,pfx,dl,il,st,wait,ctrl,third,old,new,decode('register write control',st,o,p))
   # Independent main/alternate selection (same circuit as e12b).
   def bank(mask): return ((mask&7)<<(3*alt))|((mask&24)<<3)
   assert bank(old)==bank(new)
   active+=1;pair_cases+=bool(pair);early_cases+=bool(early)
print(f'{cases} opcode/page/mode/width combinations; {store_cases} transfer selector cases PASS')
print(f'{active} active-state/WAIT/ld_ctrl/third-byte/bank model cases; {pair_cases} pair and {early_cases} early write events PASS')
print(f'{raw.cache_info().currsize} actual register-write table entries decoded; old/new destination equivalence PASS')
assert hashlib.sha256(s.split('module datapath (',1)[0].encode()).hexdigest()=='f8523a0e7a92b224e7a8af2d7d4b4963aedd67c381c6032fe699250e9ff6cd69'
print('Legacy CONTROL and macros unchanged PASS')
