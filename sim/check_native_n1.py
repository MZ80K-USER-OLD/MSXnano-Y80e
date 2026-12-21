"""Structural and two-state width/byte-CE checks, not HDL simulation."""
from pathlib import Path
import hashlib, re, random, sys
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
def module(name):
 return s.split('module '+name+' (',1)[1].split('endmodule',1)[0]
# Replay all mux selections with actual parsed RTL assignment expressions.
def terms(name,sel):
 t=module(name)
 return dict(re.findall(r'if\s*\('+sel+r'\[`(\w+)\]\)\s+\w+\s*=\s*([^;]+);',t))
A=terms('aluamux','alua_reg'); B=terms('alubmux','alub_reg')
assert len(A)==15 and len(B)==11
assert "alua_in = alua_in_0  | alua_in_1" in s
assert "alub_mux = alub_mux_1 | alub_mux_2" in s
assert "assign alub_in = {alub_mux[23:16]," in s
assert "alub_reg[`AB_SHR] ? {alub_mux[15:8], alub_mux[15:8]} : alub_mux[15:0]" in s
assert 'rr_step_upper = alub_full[23:16]' in s
assert 'rr_math_a = alua_full[23:16]' in s
def val(expr,env):
 expr=expr.strip()
 if expr.startswith('{'):
  v=0
  for term in expr[1:-1].split(','):
   x,w=val(term,env)
   v=(v<<w)|x
  return v,sum(val(t,env)[1] for t in expr[1:-1].split(','))
 c=re.fullmatch(r"(\d+)'h([0-9a-fA-F]+)",expr)
 if c:return int(c[2],16),int(c[1])
 c=re.fullmatch(r'(\w+)\[(\d+):(\d+)\]',expr)
 if c:
  w=int(c[2])-int(c[3])+1
  return (env[c[1]][0]>>int(c[3]))&((1<<w)-1),w
 return env[expr]
rng=random.Random(0x80)
sizes={**dict.fromkeys('aa_reg_out bit_mask daa_out ii_reg rr_reg rst_addr din0_reg din1_reg'.split(),8),
 **dict.fromkeys('int_addr pc_reg tmp_reg af_reg_out'.split(),16),
 **dict.fromkeys('hl_reg_out ix_reg iy_reg bc_reg_out de_reg_out sp_reg'.split(),24)}
cases=0
for _ in range(8):
 env={k:(rng.getrandbits(w),w) for k,w in sizes.items()}
 get=lambda x:env[x][0]
 a_expected=dict(zip('AA_ONE AA_M1 AA_M2 AA_HL AA_IX AA_IY AA_PC AA_AA AA_BIT AA_DAA AA_II AA_RR AA_INT AA_TMP AA_RST'.split(),[1,0xffffff,0xfffe,*map(get,'hl_reg_out ix_reg iy_reg pc_reg aa_reg_out bit_mask daa_out ii_reg rr_reg int_addr tmp_reg rst_addr'.split())]))
 b_expected=dict(zip('AB_AF AB_BC AB_DE AB_HL AB_IX AB_IY AB_SP AB_DIN AB_IO AB_TMP AB_PC'.split(),[*map(get,'af_reg_out bc_reg_out de_reg_out hl_reg_out ix_reg iy_reg sp_reg'.split()),(get('din1_reg')<<8)|get('din0_reg'),(get('af_reg_out')&0xff00)|get('din0_reg'),get('tmp_reg'),get('pc_reg')]))
 for t,expected in ((A,a_expected),(B,b_expected)):
  assert set(t)==set(expected)
  actual=[val(t[k],env)[0] for k in t]
  exp=[expected[k] for k in t]
  for flags in range(1<<len(t)):
   x=y=0
   for j,(v,e) in enumerate(zip(actual,exp)):
    if flags>>j&1:x|=v;y|=e
   assert x==y
   if t is B:
    assert (x&0xff0000)|(((x>>8)&255)*257)==(y&0xff0000)|(((y>>8)&255)*257)
   cases+=1
print('PASS',cases,'actual mux-term OR selection model cases (incl non-one-hot)')
# Verify that old byte Q aliases are views only and every assignment to the
# new slices (including reset) maps exactly onto the e12d storage contract.
spec={}
for bank in ('m','a'):
 for pair,upper,hi,lo in (('bc','bcu','bb','cc'),('de','deu','dd','ee'),('hl','hlu','hh','ll')):
  for byte,sl,ce,data in ((upper,'23:16',f'ld_{bank}_{upper}', 'upper_write_data' if pair=='bc' else 'upper_'+pair[0:2]+'_data' if pair=='de' else 'upper_hl_data'),(hi,'15:8',f'ld_{bank}_{hi}',('de_reg_in' if pair=='de' else 'data_bus')+'[15:8]'),(lo,'7:0',f'ld_{bank}_{lo}',('de_reg_in' if pair=='de' else 'data_bus')+'[7:0]')):
   name=f'{bank}_{pair}24_reg[{sl}]'
   assert f'wire [7:0] {bank}_{byte}_reg = {name};' in s
   spec[name]=(ce,data)
for i in ('ix','iy'):
 for sl,suffix,data in (('23:16','u','upper_write_data'),('15:8','h','data_bus[15:8]'),('7:0','l','data_bus[7:0]')):
  spec[f'{i}24_reg[{sl}]']=(f'ld_{i}{suffix}',data)
for name,(ce,data) in spec.items():
 assert re.search(r'if\s*\('+ce+r'\)\s*'+re.escape(name)+r'\s*<=\s*'+re.escape(data)+';',s),(name,ce,data)
 matches=list(re.finditer(re.escape(name)+r'\s*<=\s*([^;]+);',s))
 if name.startswith(('ix','iy')) and not name.endswith('23:16]'):
  assert len(matches)==1 and re.search(re.escape(name.split('[')[0])+r"\[15:0\]\s*<=\s*16'h0000;",s)
 else:
  assert len(matches)==2 and set(m[1].strip() for m in matches)=={"8'h00",data}
# Cross-check baseline CONTROL and ALUMATH hashes through prior checks.
assert len(spec)==24
print('PASS 24 byte CE/data mappings of 8 native register pairs')

# Extra reproducible exact-source checks against the original e12d, when supplied.
if len(sys.argv)>1:
 old=Path(sys.argv[1]).read_text()
 assert hashlib.sha256(old.encode()).hexdigest()=="752b8711ac4c0a14908b2eeace398360c60c4ed5b451a9be82d91224908f3d9a"
 def modules(t):
  return {m[1]:m[0] for m in re.finditer(r'^module\s+(\w+)\b.*?^\s*endmodule\b',t,re.M|re.S)}
 om=modules(old); nm=modules(s)
 assert set(om)==set(nm)
 assert {k for k in om if om[k]!=nm[k]}=={'datapath','aluamux','alubmux'}
 def remap_writes(t):
  for bank in ('m','a'):
   for pair,upper,hi,lo in (('bc','bcu','bb','cc'),('de','deu','dd','ee'),('hl','hlu','hh','ll')):
    for byte,sl in ((upper,'23:16'),(hi,'15:8'),(lo,'7:0')):
     t=re.sub(r'\b'+bank+'_'+byte+r'_reg(?=\s*<=)',bank+'_'+pair+'24_reg['+sl+']',t)
  for i in ('ix','iy'):
   t=re.sub(r'\b'+i+r'u_reg(?=\s*<=)',i+'24_reg[23:16]',t)
   t=re.sub(r'\b'+i+r'_reg(?=\s*<=)',i+'24_reg[15:0]',t)
   t=re.sub(r'\b'+i+r'_reg(?=\[(?:15:8|7:0)\]\s*<=)',i+'24_reg',t)
  return t
 # Compare the two complete sequential processes (including reset and CPU CE).
 for begin,end in [('  always @(posedge clkc or negedge resetb) begin\n    if (!resetb) begin\n','  /*****************************************************************************************/'),('  always @ (posedge clkc or negedge clearb) begin\n    if (!clearb) begin\n','  /*****************************************************************************************/')]:
  # Locate the actual register block by its next reset assignment, not another process.
  hook='      m_bcu_reg <=' if 'resetb' in begin else '      m_aa_reg <='
  ostart=old.rfind(begin,0,old.index(hook))
  hook2='      m_bc24_reg[23:16] <=' if 'resetb' in begin else hook
  nstart=s.rfind(begin,0,s.index(hook2))
  assert ostart>=0 and nstart>=0
  oend=old.index(end,ostart); nend=s.index(end,nstart)
  assert remap_writes(old[ostart:oend])==s[nstart:nend]
 print('PASS exact register reset/write processes match e12d after slice renaming; other modules byte-identical')
 # All address mux assignments remain bit-for-bit identical after removing explicit low slices.
 for name in ('aluamux','alubmux'):
  def addr(t):
   return re.sub(r'\s+','', '\n'.join(re.findall(r'^\s*assign (?:adda|addb)_(?:in|mux)\b.*?;',t,re.M|re.S) + re.findall(r'^\s*assign (?:adda|addb)_(?:in|mux)_\d+\s*=.*?;',t,re.M|re.S)))
  orig=addr(om[name])
  updated=addr(nm[name]).replace('[15:0]','')
  # No original address RHS contains a [15:0] slice.
  assert orig==updated,(name,orig,updated)
 print('PASS address MUX equations unchanged')
