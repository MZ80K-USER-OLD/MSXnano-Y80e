#!/usr/bin/env python3
"""N13c source-level Boolean/transition equivalence (not HDL simulation).
Usage: python check_native_n13c.py N13b-root N13c-root
"""
from itertools import product
from pathlib import Path
import re, sys, hashlib
base, curr = map(Path, sys.argv[1:3])
rel = Path('fpga/Y80e_ADL/core_src/datapath.v')
old, new = [(p / rel).read_text() for p in (base, curr)]
def norm(s):
    s = re.sub(r'/\*.*?\*/|//[^\n]*', '', s, flags=re.S)
    return re.sub(r'\s+', '', s)
def contains(source, s):
    assert norm(s) in norm(source), s

# Anchor the model to the exact old and new source equations and guard ordering.
contains(old, """else if (cpu_ce) begin
      if (mix_irq_accept) adl_mode <= 1'b1;
      else if (im0_inject && madl_mode) adl_mode <= 1'b1;
      else if (mix_ret_commit) adl_mode <= mix_ret_adl;
      else if (mix_call_commit) adl_mode <= mix_dest_long;
      else if ((jp_commit || jp_indirect_commit) && prefix_valid) adl_mode <= data_long;
      if (mb_write) mbase <= aa_reg_out;
    end""")
contains(old, """assign data_long = prefix_valid ? prefix_data_long : adl_mode;
  assign imm_long = prefix_valid ? prefix_imm_long : adl_mode;""")
contains(old, """if (state_reg == `sDEC1) begin
        prefix_pending <= width_opcode;
        if (width_opcode) begin
          prefix_valid <= 1'b1;
          prefix_data_long <= inst_reg[3];
          prefix_imm_long <= inst_reg[4];
        end
      end
      if (state_reg == `sIF1B) begin
        if (!prefix_pending) prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end
      if (state_reg == `sINTA || state_reg == `sDMA1) begin
        prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end""")
contains(new, """else if (cpu_ce) begin
      if (adl_mode_write) adl_mode <= adl_mode_value;
      if (mb_write) mbase <= aa_reg_out;
    end""")
contains(new, """wire adl_enter = mix_irq_accept || (im0_inject && madl_mode);
  assign adl_mode_write = adl_enter || mix_ret_commit || mix_call_commit ||
                          ((jp_commit || jp_indirect_commit) && prefix_valid);
  assign adl_mode_value = adl_enter ? 1'b1 :
                          mix_ret_commit ? mix_ret_adl :
                          mix_call_commit ? mix_dest_long : data_long;
  wire prefix_width_set = ld_ctrl && state_reg == `sDEC1 && width_opcode;
  wire prefix_width_clear = ld_ctrl &&
      ((state_reg == `sIF1B && !prefix_pending) ||
       state_reg == `sINTA || state_reg == `sDMA1);
  wire adl_mode_after = adl_mode_write ? adl_mode_value : adl_mode;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      data_long <= 1'b0;
      imm_long <= 1'b0;
    end else if (cpu_ce) begin
      if (prefix_width_clear) begin
        data_long <= adl_mode_after;
        imm_long <= adl_mode_after;
      end else if (prefix_width_set) begin
        data_long <= inst_reg[3];
        imm_long <= inst_reg[4];
      end else if (!prefix_valid && adl_mode_write) begin
        data_long <= adl_mode_value;
        imm_long <= adl_mode_value;
      end
    end
  end""")
# Prefix valid/pending/MADL transition remains precisely unchanged.
def prefix_block(s):
    p=s.index("      madl_mode <= 1'b0;")
    a=s.rindex("  always @(posedge clkc or negedge resetb) begin", 0, p)
    b=s.index("  wire mb_write",p)
    return re.sub(r"^\s*prefix_(?:data|imm)_long\s*<=.*?;\n","",s[a:b],flags=re.M)
assert norm(prefix_block(old)) == norm(prefix_block(new))
assert 'regprefix_data_long' not in norm(new)
contains(new, "output reg data_long, imm_long;")
# Check all source assignments to the affected registers.
for n,expected in [('data_long',4),('imm_long',4),('adl_mode',2)]:
    assert len(re.findall(r'\b'+n+r'\s*<=',new))==expected,n
for n in ('prefix_pending','prefix_valid','madl_mode','mbase'):
    assert re.findall(r'\b'+n+r'\s*<=\s*([^;]+);',old)==re.findall(r'\b'+n+r'\s*<=\s*([^;]+);',new),n
# Mode-update grouping including concurrent commits. Treat all events as
# freely varying even if the real decoder makes combinations impossible.
for irq, inj, madl, ret, call, jp, jpi, pv, rm, dest, d, adl in product((0,1),repeat=12):
    old_next = 1 if irq else 1 if inj and madl else rm if ret else dest if call else d if (jp or jpi) and pv else adl
    enter = irq or (inj and madl)
    write = enter or ret or call or ((jp or jpi) and pv)
    value = 1 if enter else rm if ret else dest if call else d
    assert old_next == (value if write else adl)
print('PASS ADL update priority: 4,096 unrestricted combinations')
# All legal state encodings partition into DEC1/IF1B/INTA/DMA1/other;
# verify the actual encoding table and the partition before abstracting.
defs=(base/rel.parent/'defines.v').read_text()
states={k:int(v,2) for k,v in re.findall(r"`define\s+(s[A-Z]\w*)\s+32'b([01]{32})",defs)}
assert len(states)==32 and len(set(states.values()))==32
classes=('sDEC1','sIF1B','sINTA','sDMA1','other')
assert all(c in states for c in classes[:4])
assert len([s for s in states if s not in classes])==28
# Induction: prior effective width register equals old mux output.
# Each edge, including CPU CE=0 or ld_ctrl=0, must preserve equality.
# Old raw prefix bits are free even where prefix_valid=0.
count=0
for state in classes:
  for adl,pv,pd,pi,pending,ce,ld,width,b3,b4,enter,ret,call,jp,rm,dest in product((0,1),repeat=16):
    d,i=(pd,pi) if pv else (adl,adl)
    write=enter or ret or call or (jp and pv)
    value=1 if enter else rm if ret else dest if call else d
    adl1=adl
    if ce:
      if enter: adl1=1
      elif ret: adl1=rm
      elif call: adl1=dest
      elif jp and pv: adl1=d
    pv1,pd1,pi1,pend1=pv,pd,pi,pending
    if ce and ld:
      if state=='sDEC1':
        pend1=width
        if width: pv1,pd1,pi1=1,b3,b4
      if state=='sIF1B':
        if not pending: pv1=0
        pend1=0
      if state in ('sINTA','sDMA1'): pv1,pend1=0,0
    expected=(pd1,pi1) if pv1 else (adl1,adl1)
    d1,i1=d,i
    if ce:
      clear=ld and ((state=='sIF1B' and not pending) or state in ('sINTA','sDMA1'))
      set_=ld and state=='sDEC1' and width
      if clear: d1=i1=value if write else adl
      elif set_: d1,i1=b3,b4
      elif not pv and write: d1=i1=value
    assert expected==(d1,i1),(state,adl,pv,pd,pi,pending,ce,ld,width,b3,b4,enter,ret,call,jp,rm,dest,expected,d1,i1)
    count+=1
# asynchronous reset: old adl, prefix_valid, raw prefix bits all ->0,
# new effective widths ->0, and prefix valid/pending/MADL reset identical.
contains(old,"if (!resetb) begin adl_mode <= 1'b0; mbase <= 8'h00; end")
contains(new,"if (!resetb) begin adl_mode <= 1'b0; mbase <= 8'h00; end")
contains(old,"if (!resetb) begin madl_mode <= 1'b0; prefix_valid <= 1'b0; prefix_data_long <= 1'b0; prefix_imm_long <= 1'b0; prefix_pending <= 1'b0; end")
print(f'PASS effective widths: {count:,} combinations across 5 classes / 32 legal states; reset, CE, ld_ctrl, prefix and ADL updates')
# Verify parallel stack selection and its two-stage mode priority.
contains(old,"wire mixed_push = mixed_call || mixed_rst;")
contains(new,"wire mixed_push = mixed_call || mixed_rst;")
contains(old,"wire mix_dest_long = mixed_call ? imm_long : data_long;")
contains(new,"wire mix_dest_long = mixed_call ? imm_long : data_long;")
contains(old,"wire mix_push_long = mix_dest_long || mix_push_phase[1];")
contains(old,"wire mix_ret_long = imm_long || !mix_ret_seen || (mix_ret_adl && !mix_ret_upper_seen);")
contains(old,"wire stack_use_long = mixed_push ? mix_push_long : mixed_ret ? mix_ret_long : data_long;")
contains(new,"""wire stack_ret_take = !mixed_push && mixed_ret;
wire stack_use_long =
      (data_long && !mixed_call && !stack_ret_take) ||
      (imm_long && (mixed_call || stack_ret_take)) ||
      (mixed_push && mix_push_phase[1]) ||
      (stack_ret_take && (!mix_ret_seen || (mix_ret_adl && !mix_ret_upper_seen)));""")
for call,rst,ret,d,i,phase,seen,retadl,upper in product((0,1),repeat=9):
    push=call or rst
    old_stack=((i if call else d) or phase) if push else (i or not seen or (retadl and not upper)) if ret else d
    take=not push and ret
    new_stack=(d and not call and not take) or (i and (call or take)) or (push and phase) or (take and (not seen or (retadl and not upper)))
    assert old_stack==new_stack
print('PASS SPS/SPL select: 512 unrestricted combinations, including overlapping push/return')
# Byte compare every other RTL file and every supplied test, recursively.
for sub in ('fpga','tests'):
    files0={p.relative_to(base): p for p in (base/sub).rglob('*') if p.is_file()}
    files1={p.relative_to(curr): p for p in (curr/sub).rglob('*') if p.is_file()}
    assert files0.keys()==files1.keys()
    for path,p in files0.items():
        if path!=rel: assert p.read_bytes()==files1[path].read_bytes(),path
    print(f'PASS {sub}: {len(files0)-(1 if sub=="fpga" else 0)} other files byte-identical')
bat=(curr/'tests/RUN12C3.BAT').read_text().splitlines()
names=[m.group(1) for line in bat if (m:=re.match(r'^\s*([A-Z][A-Z0-9]+)(?:\.COM)?\s*$',line,re.I)) and (curr/'tests'/f'{m.group(1).upper()}.COM').exists()]
assert len(names)==58,(len(names),names)
print('PASS RUN12C3.BAT: 58 existing COM invocations, unchanged')
print('LIMIT: source-level Boolean model, not compiled RTL or Gowin P&R.')
