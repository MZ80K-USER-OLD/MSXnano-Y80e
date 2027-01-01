#!/usr/bin/env python3
"""Static two-state equivalence for the N14 transaction/CE refactor.

Usage: python check_native_n14.py N13d1-root N14-root
Extracts and evaluates the actual RTL expressions; checks connectivity and
the sequential-block delta, including the continued asynchronous reset.
Not a Verilog compilation, RTL simulation, timing or hardware test.
"""
from pathlib import Path
from itertools import product
import re
import sys

base, curr = map(Path, sys.argv[1:3])
core = Path("fpga/Y80e_ADL/core_src")
old, new = [(p/core/"y80_top.v").read_text() for p in (base,curr)]
xe0, xe1 = [(p/core/"extint.v").read_text() for p in (base,curr)]

def strip(s):
    return re.sub(r"/\*.*?\*/|//[^\n]*", "", s, flags=re.S)

def norm(s):
    return re.sub(r"\s+", "", strip(s))

def expr(src,n):
    m = re.findall(r"\b(?:wire\s+(?:\[[^\]]+\]\s*)?|assign\s+)"
                   +re.escape(n)+r"\s*=\s*([^;]+);",strip(src))
    assert len(m)==1, (n,m)
    return m[0]

defs = (base/core/"defines.v").read_text()
macros = {}
for m in re.finditer(r"^\s*`define\s+(\w+)\s+(?:(\d+)'b([01]+)|(\d+))\b",defs,re.M):
    macros[m[1]]=int(m[3],2) if m[3] is not None else int(m[4])
assert [macros["TRAN_"+n] for n in ("RSTVAL","IAK","IDL","IF","IO","MEM","STK")]==[0,1,2,4,8,16,32]
assert [macros["TT_"+n] for n in ("IAK","IDL","IF","IO","MEM","STK")]==list(range(6))

# Limited parser for the actual expression grammar used in these blocks:
# !, &&, ||, bitwise &, |, ?:, bit-selects and constant replication.
# Generates two-state Python expressions, preserving Verilog precedence.
pat = re.compile(r"\s*(\d+'[bB][01]+|`\w+|[A-Za-z_]\w*|\d+|&&|\|\||[!&|?:(){}\[\]])")
class Parser:
    def __init__(self,s):
        self.t=[]
        i=0
        while i<len(s):
            if not s[i:].strip():break
            m=pat.match(s,i)
            assert m, ("unparsed",s[i:])
            self.t.append(m[1])
            i=m.end()
        self.i=0
    def peek(self):return self.t[self.i] if self.i<len(self.t) else None
    def pop(self,k=None):
        t=self.peek()
        assert t is not None and (k is None or k==t),(k,t,self.t)
        self.i+=1
        return t
    def parse(self):
        s=self.ternary()
        assert self.peek() is None,self.t[self.i:]
        return compile(s,"<RTL>","eval")
    def ternary(self):
        c=self.binary(0)
        if self.peek()=="?":
            self.pop("?")
            a=self.ternary()
            self.pop(":")
            b=self.ternary()
            return f"(({a}) if ({c}) else ({b}))"
        return c
    def binary(self,level):
        ops=("||","&&","|","&")
        if level==len(ops):return self.unary()
        a=self.binary(level+1)
        op=ops[level]
        while self.peek()==op:
            self.pop()
            b=self.binary(level+1)
            py={"||":"or","&&":"and","|":"|","&":"&"}[op]
            a=f"(int(bool({a}) {py} bool({b})))" if op in ("||","&&") else f"(({a}) {py} ({b}))"
        return a
    def unary(self):
        t=self.pop()
        if t=="!":return f"int(not ({self.unary()}))"
        if t=="(":
            a=self.ternary();self.pop(")");return f"({a})"
        if t=="{":
            width=int(self.pop());self.pop("{")
            a=self.ternary();self.pop("}");self.pop("}")
            return f"({(1<<width)-1} if ({a}) else 0)"
        if t.startswith("`"):t=str(macros[t[1:]])
        elif "'b" in t.lower():t=str(int(t.lower().split("'b")[1],2))
        if self.peek()=="[":
            self.pop("[")
            idx=self.pop()
            if idx.startswith("`"):idx=str(macros[idx[1:]])
            self.pop("]")
            return f"(({t} >> {int(idx)}) & 1)"
        return t

def code(src,n):return Parser(expr(src,n)).parse()
def ev(c,e):return int(eval(c,{"__builtins__":{},"int":int,"bool":bool},e))

# All text apart from the intentional transaction block and one new port is
# unchanged in y80_top.  This protects state_nxt, all bus strobes/flags,
# ALU, address data paths, and other control consumers.
def without_tran(src):
    a=src.index("  // N14: retain" if "  // N14: retain" in src else "  assign tran_sel = im0_ack")
    b=src.index("  // CALL's original OF2A",a)
    return norm(src[:a]+src[b:]).replace(".ld_mem_addr(ld_mem_addr),","")
assert without_tran(old)==without_tran(new)
# Compare the entire EXTINT module except its address register load logic.
def ext_rest(src,updated):
    s=norm(src)
    if updated:
        anchor=norm("""always @ (posedge clkc or negedge resetb) begin
          if (!resetb) mem_addr_out <= 24'h000000;
          else if (cpu_ce && ld_mem_addr)
            mem_addr_out <= (output_inh) ? 24'h000000 : addr_reg_in;
          end""")
        assert s.count(anchor)==1
        s=s.replace(anchor,"")
        assert s.count("wr_frst,ld_mem_addr);")==1
        s=s.replace("wr_frst,ld_mem_addr);","wr_frst);")
        assert s.count("inputld_mem_addr;")==1
        s=s.replace("inputld_mem_addr;","")
    else:
        for target in ("wire ld_mem_addr;",
                       "assign ld_mem_addr = "+expr(src,"ld_mem_addr")+";",
                       "mem_addr_out <= 24'h000000;",
                       "if (ld_mem_addr) mem_addr_out <= (output_inh) ? 24'h000000 : addr_reg_in;"):
            target=norm(target)
            assert s.count(target)==1,target
            s=s.replace(target,"")
    return s
assert ext_rest(xe0,False)==ext_rest(xe1,True)
# Exact named port list and declaration coverage; no extra/missing port.
def ports(top,ext):
    m=re.search(r"\bmodule\s+extint\s*\((.*?)\)\s*;",strip(ext),re.S)
    assert m
    decl=[x.strip() for x in m[1].split(",")]
    ins=re.findall(r"\b(?:input|output)\s+(?:\[[^\]]+\]\s*)?(\w+)\s*;",strip(ext))
    m=re.search(r"\bextint\s+EXTINT\s*\((.*?)\)\s*;",strip(top),re.S)
    assert m
    inst=re.findall(r"\.(\w+)\s*\(",m[1])
    assert len(decl)==len(set(decl))==len(ins)==len(inst)
    assert set(decl)==set(ins)==set(inst)
    return set(decl)
assert ports(new,xe1)==ports(old,xe0)|{"ld_mem_addr"}
assert norm(".ld_mem_addr(ld_mem_addr)") in norm(new)
assert len(re.findall(r"\bmem_addr_out\s*<=",strip(xe1)))==2
print("PASS exact top/extint delta, port declaration/connection, sole address-register driver")

signals=("im0_ack","im0_fetch","im2_push_start","im2_vec_loop","im2_push_end",
         "im2_vec_end","mix_ret_restart","jp_extra","abs_rr_loop","stack_loop")
intermediate=("tran_im2_mem","tran_hi_addr","tran_stop","tran_repeat","tran_lo_addr",
              "tran_allow_lo","tran_take_im2_mem","tran_take_im2_idle","tran_take_jp",
              "tran_take_repeat","tran_take_raw","tran_force_if","tran_force_idle",
              "tran_force_mem","tran_raw_mem_addr")
old_tx=code(old,"tran_sel")
new_tx=code(new,"tran_sel")
old_ld=code(xe0,"ld_mem_addr")
new_ld=code(new,"ld_mem_addr")
compiled=[(n,code(new,n)) for n in intermediate]
assert set(re.findall(r"\btran_\w+",expr(new,"ld_mem_addr")))=={"tran_hi_addr","tran_stop","tran_lo_addr","tran_raw_mem_addr"}
raw_ok={0,1,2,4,8,16,32}
rows=seq=0
# This includes illegal raw multihot transactions and mutually conflicting
# requests, a stronger binary check than only reachable processor states.
for bits in product((0,1),repeat=len(signals)):
    e=dict(zip(signals,bits))
    for raw in range(64):
        e["tran_sel_raw"]=raw
        a=ev(old_tx,e)
        for n,c in compiled:e[n]=ev(c,e)
        b=ev(new_tx,e)
        assert a==b,(bits,raw,a,b)
        assert sum(e[n] for n in ("tran_take_raw","tran_force_if","tran_force_idle","tran_force_mem"))<=1
        if raw in raw_ok:assert b in raw_ok
        e["tran_sel"]=a
        old_load=ev(old_ld,e)
        new_load=ev(new_ld,e)
        assert old_load==new_load,(bits,raw,a)
        assert not new_load or bool(a)
        rows+=1
        # Symbolic exact sequential action (hold, zero or load data),
        # covering reset, clock enable, output inhibit independently.
        for resetb,cpu_ce,output_inh in product((0,1),repeat=3):
            act0="zero" if not resetb else (("zero" if output_inh else "data")
                  if cpu_ce and a and old_load else "hold")
            act1="zero" if not resetb else (("zero" if output_inh else "data")
                  if cpu_ce and new_load else "hold")
            assert act0==act1,(bits,raw,resetb,cpu_ce,output_inh)
            seq+=1
assert rows==65536 and seq==524288
print(f"PASS {rows} actual RTL transaction and address-load combinations; one-hot force outputs")
print(f"PASS {seq} address register actions (reset, CPU CE, output inhibit; arbitrary previous/data values)")
# All other FPGA and test sources/content must remain byte-for-byte intact.
for subtree,allowed in (("fpga",{core/"extint.v",core/"y80_top.v"}),("tests",set())):
    a={p.relative_to(base) for p in (base/subtree).rglob("*") if p.is_file()}
    b={p.relative_to(curr) for p in (curr/subtree).rglob("*") if p.is_file()}
    assert a==b,(a-b,b-a)
    changed={p for p in a if (base/p).read_bytes()!=(curr/p).read_bytes()}
    assert changed==allowed,changed
    print(f"PASS {subtree}: {len(a)} files, {len(changed)} intentionally changed")
bat=(curr/"tests/RUN12C3.BAT").read_text()
commands=[l.strip() for l in bat.splitlines() if re.fullmatch(r"ADL\w+",l.strip(),re.I)]
assert len(commands)==58,len(commands)
assert all((curr/"tests"/(l.upper()+".COM")).is_file() for l in commands)
print("PASS RUN12C3.BAT: all 58 unchanged COM files present")
print("NOTE: static two-state equivalence only; HDL compile/simulation and Gowin/physical verification not run")
