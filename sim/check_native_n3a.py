"""Static source/differential equation verification; not RTL simulation."""
from pathlib import Path
from itertools import product
import hashlib,re,sys
# Reuse actual CONTROL decoder parser. It also verifies the preceding arithmetic controls.
from check_e7 import decode,expect
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
for t in ('wire  [23:0] data_bus24;', 'wire  [15:0] data_bus = data_bus24[15:0];',
          '.data_bus(data_bus24)', '.adder_out(adder_full), .hi_byte(hi_byte)',
          '.lea_upper(index_addr_upper)', '.ex_upper(stack_ex_upper)', '.mem_upper(data_in)',
          'assign data_bus[23:16] =', '({8{upper_src_alu}} & adder_out[23:16])',
          'assign data_bus[15:0] = (hi_byte) ? {alu_result[7:0], alu_result[7:0]} : alu_result[15:0];',
          '(upper_ex_dehl ? hl_long[23:16] : data_bus24[23:16])',
          'hl_reg_in_upper = upper_ex_dehl ? de_long[23:16] : data_bus24[23:16];',
          '(ex_dehl_reg ? hl_reg_out : data_bus24[15:0])',
          'reg  [23:0] logic_out;', 'reg  [23:0] alu_result;'):
 assert t in s,t
assert not any(x in s for x in ('upper_write_data','upper_de_data','upper_hl_data','upper_arith_data'))
# Preserve the low-word EX DE,HL producer; the upper exchange is explicit again.
for label,val in [('alu operation control','ALUOP_PASS'),('alu b input control','ALUB_DE'),('next state control','sIF1B')]:
 expect(label,'DEC1',0,0xeb,'`'+val)
expect('register write control','IF1B',0,0xeb,'`WREG_DEHL')
assert "8'b11101011:      ex_dehl_inst = 1'b1;" in s
assert 'ex_dehl_reg <= ex_dehl_inst && ld_ctrl;' in s
assert "assign hi_byte    = (wr_addr[`WR_AA] && !wr_addr[`WR_FF]) ||" in s
print('PASS native bus, restored N2 upper-source and local exchange contract')
# Exact N2 source comparison (with path provided).
if len(sys.argv)>1:
 old=Path(sys.argv[1]).read_text()
 assert hashlib.sha256(old.encode()).hexdigest()=='028256852b3a8bcbe530fe160622231a5921f5008ef0cb7de9247803aed4d255'
 def modules(t):return {m[1]:m[0] for m in re.finditer(r'^module\s+(\w+)\b.*?^\s*endmodule\b',t,re.M|re.S)}
 om=modules(old); nm=modules(s)
 assert set(om)==set(nm)
 assert {k for k in om if om[k]!=nm[k]}=={'datapath','alu_log','aluout'}
 # Normalize only the exact 24 register slices in the new datapath back
 # to original names and compare all sequential blocks as well as guards.
 z=nm['datapath']
 for bank in 'ma':
  for rr in ('bc','de','hl'):
   name=f'{bank}_{rr}24_reg'
   oldhi={'bc':'upper_write_data','de':'upper_de_data','hl':'upper_hl_data'}[rr]
   newhi='hl_reg_in_upper' if rr=='hl' else ('de_reg_in' if rr=='de' else 'data_bus24')+'[23:16]'
   z=z.replace(f'{name}[23:16] <= {newhi};',f'{name}[23:16] <= {oldhi};')
 for rr in ('ix','iy'):
  z=z.replace(f'{rr}24_reg[23:16] <= data_bus24[23:16];',f'{rr}24_reg[23:16] <= upper_write_data;')
 z=z.replace('<= data_bus24[15:8];','<= data_bus[15:8];').replace('<= data_bus24[7:0];','<= data_bus[7:0];')
 def seq(x):return re.findall(r'always\s*@\s*\([^)]*posedge[^)]*\).*?(?=\n\s*(?:always\s*@|/\*|assign\s|wire\s|endmodule))',x,re.S)
 assert seq(z)==seq(om['datapath'])
 for name in ('upper_word_sel','upper_pair_wr','upper_early_wr','upper_dest_ce','upper_ex_dehl','ld_m_bcu','ld_a_bcu','ld_m_deu','ld_a_deu','ld_m_hlu','ld_a_hlu','ld_ixu','ld_iyu','upper_src_lea','upper_src_ex','upper_src_mem'):
  pat=r'\b'+name+r'\s*=\s*[^;]+;'
  assert re.search(pat,old)[0]==re.search(pat,s)[0],name
 # Original clock/reset, PC/SP/ADDR and all write strobes unchanged.
 for start,end in [('  // v050e12c: reuse the original 16-bit register-write selection.','  // Same organization'),('  // v050e12a: priority only on the one-bit controls','  endmodule')]:
  assert old[old.index(start):old.index(end,old.index(start))]==s[s.index(start):s.index(end,s.index(start))]
 ref=(root/'sim/aluout_n2_ref.v').read_text()
 assert om['alu_log'].strip().replace('module alu_log  (','module alu_log_n2_ref (',1) in ref
 assert om['aluout'].strip().replace('module aluout (','module aluout_n2_ref (',1) in ref
 # N2 raw upper mux and N3a output lane are the same expression after
 # replacing the corresponding data-source port and net names.
 old_mux=re.search(r'wire \[7:0\] upper_write_data =\s*(.*?);',old,re.S)[1]
 new_mux=re.search(r'assign data_bus\[23:16\] =\s*(.*?);',s,re.S)[1]
 for a,b in [('upper_src_arith','upper_src_alu'),('upper_arith_data','adder_out[23:16]'),
             ('index_addr_upper','lea_upper'),('stack_ex_upper','ex_upper'),('data_in','mem_upper')]:
  old_mux=old_mux.replace(a,b)
 assert re.sub(r'\s+','',old_mux)==re.sub(r'\s+','',new_mux)
 assert 'upper_arith_data = adder_full[23:16]' in old
 assert 'upper_hl_data = upper_ex_dehl ? de_long[23:16] : upper_write_data;' in old
 assert 'upper_de_data = upper_ex_dehl ? hl_long[23:16] : upper_write_data;' in old
 assert 'upper_src_arith = !(upper_src_lea || upper_src_ex || upper_src_mem)' in old
 assert 'upper_src_alu = !(upper_src_lea || upper_src_ex || upper_src_mem)' in s
 print('PASS exact N2 upper-source expression and HL/DE exchange overrides')
 print('PASS exact source diff: only datapath/ALULOG/ALUOUT modified; all sequential logic except register data slice wiring unchanged')
