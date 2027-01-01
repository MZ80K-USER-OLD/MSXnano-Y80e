#!/usr/bin/env python3
"""N13d1 static equation and transition proof; not compiled RTL.
Usage: python check_native_n13d1.py N13d-root N13d1-root
"""
from itertools import product
from pathlib import Path
import re,sys
base,curr=map(Path,sys.argv[1:3])
rel=Path('fpga/Y80e_ADL/core_src/datapath.v')
old,new=((p/rel).read_text() for p in (base,curr))
def blank(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
def norm(s):return re.sub(r'\s+','',blank(s))
def contains(src,s):assert norm(s) in norm(src),s
def wire(src,n):
    a=re.findall(r'\b(?:wire\s+(?:\[[^\]]+\]\s*)?|assign\s+)'+re.escape(n)+r'\s*=\s*([^;]+);',blank(src))
    assert len(a)==1,(n,a)
    return a[0]
def compile_expr(e):
    e=re.sub(r"(\d+)'h([0-9a-fA-F]+)",lambda m:str(int(m[2],16)),e)
    e=re.sub(r"(\d+)'b([01]+)",lambda m:str(int(m[2],2)),e)
    e=re.sub(r'(\w+)\[(\d+):(\d+)\]',lambda m:f"(({m[1]} >> {m[3]}) & {(1<<(int(m[2])-int(m[3])+1))-1})",e)
    e=re.sub(r'(\w+)\[(\d+)\]',lambda m:f"(({m[1]} >> {m[2]}) & 1)",e)
    e=re.sub(r'!(?!=)',' not ',e).replace('&&',' and ').replace('||',' or ')
    return compile(re.sub(r'\s+',' ',e).strip(),'<RTL equation>','eval')
def ev(c,e):return bool(eval(c,{'__builtins__':{}},e))
defs=(base/rel.parent/'defines.v').read_text()
pages={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+4'b([01]{4})",defs)}
MAIN,ED,DD,FD=(pages[x] for x in ('MAIN_PG','ED_PAGE','DD_PAGE','FD_PAGE'))
assert len({MAIN,ED,DD,FD})==4
raw_names=('op_abs_main','op_abs_ed','op_ind_common','op_ind_ed','op_ind_index')
new_names=('op_abs_rr','op_ind_rr','op_rr_read','op_rr_write','op_ind_to_iy')
oldexpr=[]
for n in raw_names:
    a=re.findall(r'\b'+n+r'\s*<=\s*([^;]+);',blank(old))
    assert len(a)==2 and norm(a[0])=="1'b0",(n,a)
    oldexpr.append(compile_expr(a[1]))
f=re.search(r'rr_opcode_decode\s*=\s*\{([^}]+)\};',blank(new))
assert f
newexpr=[compile_expr(x) for x in f[1].split(',')]
assert len(newexpr)==8
rawmap={}
for byte in range(256):
    raw=tuple(ev(e,{'data_in':byte}) for e in oldexpr)
    dec=tuple(ev(e,{'opcode':byte}) for e in newexpr)
    assert dec==raw+(bool(byte&8),byte in (0x31,0x3e),bool(byte&1)),(byte,raw,dec)
    rawmap[byte]=dec
classes=sorted(set(rawmap.values()))
print(f'PASS actual raw decode equations: 256/256 opcodes, {len(classes)} behavioral classes')
# Guard/registration proof: actual original byte/page blocks unchanged except
# removal of five old raw assignments. New flags share the existing N13d CE.
def block(src,anchor):
    p=src.index(anchor)
    a=src.rfind('always @',0,p)
    b=src.index('\n  end\n',p)+len('\n  end\n')
    assert a>=0
    return src[a:b]
def remove_assignments(s,names):
    for n in names:s=re.sub(r'^\s*'+n+r'\s*<=\s*.*?;\n','',s,flags=re.M|re.S)
    return s
assert norm(remove_assignments(block(old,"inst_reg <= 8'h00;"),raw_names))==norm(block(new,"inst_reg <= 8'h00;"))
assert norm(block(old,"page_reg        <= `MAIN_PG;"))==norm(block(new,"page_reg        <= `MAIN_PG;"))
assert norm(block(old,"op_call_main <= 1'b0;"))==norm(remove_assignments(block(new,"op_call_main <= 1'b0;"),new_names))
contains(old,'else if (cpu_ce && (ld_inst || im0_inject)) begin inst_reg <= data_in;')
contains(old,'else if (cpu_ce && (ld_page || im0_inject) && ld_ctrl) begin page_reg <= page_sel;')
contains(new,'''wire stack_inst_load = ld_inst || im0_inject;
wire stack_page_load = (ld_page || im0_inject) && ld_ctrl;''')
contains(new,'''wire stack_main_next = stack_page_load ? (page_sel == `MAIN_PG) : page_is_main;
wire stack_ed_next = stack_page_load ? (page_sel == `ED_PAGE) : page_is_ed;''')
contains(new,'''wire [7:0] rr_opcode_next = stack_inst_load ?
      rr_opcode_decode(data_in) : rr_opcode_decode(inst_reg);
wire rr_index_next = stack_page_load ?
      ((page_sel == `DD_PAGE) || (page_sel == `FD_PAGE)) : page_is_index;
wire rr_page_lsb_next = stack_page_load ? page_sel[0] : page_reg[0];
wire rr_abs_next = ((stack_main_next || rr_index_next) && rr_opcode_next[7]) ||
                     (stack_ed_next && rr_opcode_next[6]);
wire rr_ind_next = (stack_ed_next || rr_index_next) &&
      (rr_opcode_next[5] || (rr_index_next ? rr_opcode_next[3] : rr_opcode_next[4]));''')
contains(new,'''op_abs_rr <= 1'b0;
op_ind_rr <= 1'b0;
op_rr_read <= 1'b0;
op_rr_write <= 1'b0;
op_ind_to_iy <= 1'b1;
end else if (cpu_ce && (stack_inst_load || stack_page_load)) begin''')
contains(new,'''op_abs_rr <= rr_abs_next;
op_ind_rr <= rr_ind_next;
op_rr_read <= (rr_abs_next && rr_opcode_next[2]) ||
                    (rr_ind_next && !rr_opcode_next[2]);
op_rr_write <= (rr_abs_next && !rr_opcode_next[2]) ||
                     (rr_ind_next && rr_opcode_next[2]);
op_ind_to_iy <= rr_index_next ?
          (rr_page_lsb_next ^ rr_opcode_next[1]) : !rr_opcode_next[0];''')
for n in new_names:assert len(re.findall(r'\b'+n+r'\s*<=',blank(new)))==2,n
assert not re.search(r'\b(?:'+ '|'.join(raw_names)+r')\b',blank(new))
# Anchor the old and new transfer equations, including old special read
# polarity and the direction of the IX/IY destination.
contains(old,'''assign abs_rr_opcode = (stack_page && op_abs_main) ||
                         (page_is_ed && op_abs_ed);''')
contains(old,'''wire ind_rr_index = page_is_index;
wire ind_rr_opcode = data_long && (page_is_ed || ind_rr_index) &&
                       (op_ind_common || (ind_rr_index ? op_ind_index : op_ind_ed));
wire ind_rr_read = !inst_reg[3];
wire ind_rr_to_iy = ind_rr_index ?
      (page_reg[0] ^ (inst_reg == 8'h31 || inst_reg == 8'h3e)) : !inst_reg[0];''')
contains(old,'''wire rr_xfer_read = ind_rr_opcode ? ind_rr_read : inst_reg[3];
assign abs_rr_loop = data_long && (abs_rr_opcode || ind_rr_opcode) && !abs_rr_third &&
                      ((rr_xfer_read && (addr_st_rd2b)) ||
                       (!rr_xfer_read && (addr_st_wr2b)));''')
contains(old,'''wire upper_mem_wr = abs_rr_third && (abs_rr_opcode || ind_rr_opcode) && rr_xfer_read &&
                      (state_reg == `sRD2B) && ld_ctrl;''')
contains(new,'''assign abs_rr_opcode = op_abs_rr;''')
contains(new,'''wire ind_rr_opcode = data_long && op_ind_rr;
wire ind_rr_read = !inst_reg[3];
wire ind_rr_to_iy = op_ind_to_iy;''')
contains(new,'''assign abs_rr_loop = data_long && !abs_rr_third &&
                      ((op_rr_read && addr_st_rd2b) ||
                       (op_rr_write && addr_st_wr2b));''')
contains(new,'''wire upper_mem_wr = abs_rr_third && op_rr_read && (abs_rr_opcode || data_long) &&
                      (state_reg == `sRD2B) && ld_ctrl;''')
for n in ('stack_main_page','stack_index_page','stack_page','ind_rr_index','rr_xfer_read'):
    assert norm(wire(old,n))==norm(wire(new,n)),n
def old_class(raw,p):
    am,ae,ic,ie,ii,b3,special,b0=raw
    ix=p in (DD,FD);ed=p==ED
    a=((p==MAIN or ix) and am) or (ed and ae)
    ind=(ed or ix) and (ic or (ii if ix else ie))
    iy=bool((p&1)^special) if ix else not b0
    return a,ind,iy
def new_class(raw,p):
    am,ae,ic,ie,ii,b3,special,b0=raw
    idx=p in (DD,FD);ed=p==ED;main=p==MAIN
    a=((main or idx) and am) or (ed and ae)
    ind=(ed or idx) and (ic or (ii if idx else ie))
    rd=(a and b3) or (ind and not b3)
    wr=(a and not b3) or (ind and b3)
    iy=bool((p&1)^special) if idx else not b0
    return a,ind,rd,wr,iy
count=0;transfer_forms=0
for byte,p in product(range(256),range(16)):
    raw=rawmap[byte]
    a,ind,iy=old_class(raw,p)
    na,ni,nr,nw,ny=new_class(raw,p)
    assert (a,ind,iy)==(na,ni,ny),(byte,p)
    assert not (a and ind),(byte,p,'overlap')
    assert nr!=nw if a or ind else not(nr or nw)
    transfer_forms+=int(a or ind)
    # All state bits, exact-state test and ld_ctrl independent, deliberately
    # stronger than the legal state encoding. Preserve absolute writes when
    # data_long=0, and the indirect-data-long qualification.
    for dl,third,rd2,wr2,rd_exact,ctrl in product((0,1),repeat=6):
        active_ind=dl and ind
        direction=not raw[5] if active_ind else raw[5]
        old_loop=dl and (a or active_ind) and not third and ((direction and rd2) or (not direction and wr2))
        old_upper=third and (a or active_ind) and direction and rd_exact and ctrl
        new_loop=dl and not third and ((nr and rd2) or (nw and wr2))
        new_upper=third and nr and (na or dl) and rd_exact and ctrl
        assert bool(old_loop)==bool(new_loop),(byte,p,dl,third,rd2,wr2,rd_exact,ctrl)
        assert bool(old_upper)==bool(new_upper),(byte,p,dl,third,rd2,wr2,rd_exact,ctrl)
        count+=1
assert transfer_forms==44,transfer_forms # abs: 3*2+8=14; ind: 3*10=30
print(f'PASS all 4,096 opcode/page combinations, 44 transfer encodings and disjoint classes')
print(f'PASS loop/third-byte write CE and width: {count:,} combinations')
# Inductive registered-state equivalence. Full page codes partition into
# MAIN, ED, DD, FD, other (including every non-page code).
others=[p for p in range(16) if p not in (MAIN,ED,DD,FD)]
pc=[MAIN,ED,DD,FD,others[0]]
for raw in classes:
    for p in others:assert new_class(raw,p)==new_class(raw,others[0])
qmap={(raw,p):new_class(raw,p) for raw,p in product(classes,pc)}
assert qmap[rawmap[0],MAIN]==(False,False,False,False,True)
count=0
for prior,inp,p,ps,ce,li,lp,ctrl,im0 in product(classes,classes,pc,pc,(0,1),(0,1),(0,1),(0,1),(0,1)):
    old_raw=inp if ce and (li or im0) else prior
    old_page=ps if ce and (lp or im0) and ctrl else p
    expect=qmap[old_raw,old_page]
    fetch=li or im0;page_load=(lp or im0) and ctrl
    got=qmap[prior,p]
    if ce and (fetch or page_load):
        got=qmap[inp if fetch else prior,ps if page_load else p]
    assert got==expect
    count+=1
print(f'PASS registered transition invariant: {count:,} combinations, reset/CE/ld_ctrl/IM0/independent captures')
# Exact preservation of important downstream expressions and every other HDL.
for n in ('rr_xfer_read','rr_xfer_base_low','abs_rr_first','abs_rr_second','ind_rr_first',
          'ind_rr_second','ind_rr_cross','abs_rr_wrap','rr_xfer_bank_step',
          'rr_xfer_bank','addr_plus2_base','addr_plus2','stack_use_long',
          'launch_take_rr','launch_take_ex','launch_take_pop','launch_take_normal',
          'abs_mem24','imm3_kind','abs_sp_opcode','upper_src_mem','upper_early_wr',
          'upper_dest_ce','abs_rr_store_upper','mem_fetch_valid'):
    # mem_fetch_valid is an input in this module, not a local equation.
    if n=='mem_fetch_valid':continue
    assert norm(wire(old,n))==norm(wire(new,n)),n
for n in range(6):
    pattern=r'assign\s+rr_transfer_sel\['+str(n)+r'\]\s*=\s*([^;]+);'
    assert norm(re.search(pattern,old)[1])==norm(re.search(pattern,new)[1])
# Abs_rr_third state block is preserved exactly.
assert norm(block(old,"if (!resetb) abs_rr_third"))==norm(block(new,"if (!resetb) abs_rr_third"))
print('PASS bank/wrap, address launch, byte loop state, upper transfer selection and writeback consumers unchanged')
for sub in ('fpga','tests'):
    a={x.relative_to(base):x for x in (base/sub).rglob('*') if x.is_file()}
    b={x.relative_to(curr):x for x in (curr/sub).rglob('*') if x.is_file()}
    assert a.keys()==b.keys()
    for p in a:
        if p!=rel:assert a[p].read_bytes()==b[p].read_bytes(),p
    print(f'PASS {sub}: {len(a)-(1 if sub=="fpga" else 0)} other files byte-identical')
bat=(curr/'tests/RUN12C3.BAT').read_text().splitlines()
names=[m.group(1) for line in bat if (m:=re.match(r'^\s*([A-Z][A-Z0-9]+)(?:\.COM)?\s*$',line,re.I)) and (curr/'tests'/f'{m.group(1).upper()}.COM').exists()]
assert len(names)==58,len(names)
print('PASS RUN12C3.BAT: 58 existing COM invocations unchanged')
print('LIMIT: source-equation and transition model, not compiled RTL or Gowin P&R.')
