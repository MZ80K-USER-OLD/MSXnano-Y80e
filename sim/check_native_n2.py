from pathlib import Path
import hashlib,re,sys
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
mod=s.split('module alu_math (',1)[1].split('endmodule',1)[0]
for token in ("sum_ext = {1'b0, alua_in, 1'b1} + {1'b0, bx, cin};", "wire [23:0] bx = b_ext ^ {24{sub}};", "assign adder_out = sum_ext[24:1];", "assign carry24 = sum_ext[25] ^ sub;", "assign adder_c = word_op ? carry16 : daa_op ? carry_daa : c8;", "assign adder_hc = word_op ? c12 : c4;"):
 assert token in mod,token
for k in (4,8,12,16):
 assert f"adder_out[{k}]" in mod and f"alua_in[{k}]" in mod and f"bx[{k}]" in mod
assert mod.count(' + ')==1
assert not any(x in s for x in ('rr_math_c0','rr_math_c1','alu0_out','alu1_out','alu2_out','alu3_out'))
assert 'wire [7:0] upper_arith_data = adder_full[23:16];' in s
assert 'assign adder_out = adder_full[15:0];' in s
assert '.alua_in(alua_full), .alub_in(alub_full)' in s
assert 'block_step_bank = (aluop_reg == `ALUOP_ADD && block_wrap)' in s
assert '.carry16(carry16), .carry24(carry24)' in s
assert hashlib.sha256(s.split('module datapath (',1)[0].encode()).hexdigest()=='f8523a0e7a92b224e7a8af2d7d4b4963aedd67c381c6032fe699250e9ff6cd69'
print('PASS single native sum, carry taps, common arithmetic write lane, independent block address, CONTROL hash')
if len(sys.argv)>1:
 old=Path(sys.argv[1]).read_text()
 assert hashlib.sha256(old.encode()).hexdigest()=='19f925b721e1f0dc8f0bb44f028bc28de7f5076938b22b67d4b24397da4ad41b'
 def modules(t):
  return {m[1]:m[0] for m in re.finditer(r'^module\s+(\w+)\b.*?^\s*endmodule\b',t,re.M|re.S)}
 om=modules(old); nm=modules(s)
 assert set(om)==set(nm)
 assert {k for k in om if om[k]!=nm[k]}=={'datapath','alu_math'}
 def sequential(t):
  return re.findall(r'always\s*@\s*\([^)]*posedge[^)]*\).*?(?=\n\s*(?:always\s*@|/\*|assign\s|wire\s|endmodule))',t,re.S)
 assert sequential(om['datapath'])==sequential(nm['datapath'])
 ref=(root/'sim/alu_math_n1_ref.v').read_text()
 oldmod=om['alu_math'].strip().replace('module alu_math (','module alu_math_n1_ref (',1)
 assert oldmod in ref
 print('PASS exact module comparison: only datapath and ALUMATH changed; all sequential blocks and N1 reference unchanged')
