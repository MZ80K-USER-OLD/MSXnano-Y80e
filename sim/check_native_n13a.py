#!/usr/bin/env python3
"""Audit N13a RTL against pristine N12c3. Binary reachable raw predecode values.
Not an HDL simulator. Usage: python check_native_n13a.py N12c3-root N13a-root
"""
import sys,re
from pathlib import Path
from collections import Counter
base,cur=(Path(x)/'fpga/Y80e_ADL/core_src' for x in sys.argv[1:3])
assert base.is_dir() and cur.is_dir()
def uncomment(s):return re.sub(r'//[^\n]*|/\*.*?\*/',lambda m:re.sub(r'[^\n]',' ',m[0]),s,flags=re.S)
def compact(s):return re.sub(r'\s+','',s)
def cases(s):
 s=uncomment(s);stack=[];out=[]
 for m in re.finditer(r'\b(case[xz]?)\s*\(([^()]*)\)|\bendcase\b',s):
  if m[1]:
   c=dict(start=m.start(),body=m.end(),kind=m[1],header=compact(m[2]),children=[])
   if stack:stack[-1]['children'].append(c)
   out.append(c);stack.append(c)
  else:stack.pop().update(end=m.start(),stop=m.end())
 assert not stack
 # Direct label and action text, with nested cases masked (each verified independently).
 tag=r"(?:`\w+|\d+'b[01xX_]+|default)"
 lab=re.compile(r'(?m)^\s*('+tag+r'(?:\s*,\s*'+tag+r')*)\s*:')
 for c in out:
  b=s[c['body']:c['end']]
  for ch in reversed(c['children']):
   i,j=ch['start']-c['body'],ch['stop']-c['body']
   b=b[:i]+re.sub(r'[^\n]',' ',b[i:j])+b[j:]
  ls=list(lab.finditer(b));assert ls
  c['clauses']=[([compact(t) for t in m[1].split(',')],compact(b[m.end():ls[i+1].start() if i+1<len(ls) else len(b)])) for i,m in enumerate(ls)]
 # Verify unchanged text outside all outermost case statements.
 roots=[c for c in out if not any(c in p['children'] for p in out)]
 for c in reversed(roots):s=s[:c['start']]+'CASE'+s[c['stop']:]
 return out,compact(s)
old=(base/'control.v').read_text();new=(cur/'control.v').read_text()
ol,ot=cases(old);nl,nt=cases(new)
assert len(ol)==len(nl)
# Exact text outside cases: port + declaration + sensitivity additions only.
nt=nt.replace(',opcode_class);',');',1).replace('input[1:0]opcode_class;','',1).replace('always@(opcode_classor','always@(')
assert nt==ot
dp=(cur/'datapath.v').read_text()
dp0=(base/'datapath.v').read_text()
d=uncomment(dp)
m=re.search(r"else if \(cpu_ce && \(ld_inst \|\| im0_inject\)\) begin\s*inst_reg <= data_in;.*?opcode_class\s*<=\s*\{(.*?)\};.*?opcode_pair\s*<=",d,re.S)
assert m
exprs=m[1].split(',');assert len(exprs)==2
def eval_verilog(e,op):
 e=re.sub(r"data_in\[(\d+):(\d+)\]",lambda m:str((op>>int(m[2]))&((1<<(int(m[1])-int(m[2])+1))-1)),e)
 e=e.replace('data_in',str(op))
 e=re.sub(r"\d+'([hb])([0-9a-f]+)",lambda m:str(int(m[2],16 if m[1]=='h' else 2)),e)
 e=e.replace('||',' or ').replace('&&',' and ')
 return bool(eval(compact(e).replace('or',' or ').replace('and',' and '),{'__builtins__':{}}))
classes=[(eval_verilog(exprs[0],op)<<1)|eval_verilog(exprs[1],op) for op in range(256)]
assert classes==[((op in (0xb2,0xba,0xc2,0xca))<<1)|(op&7==2) for op in range(256)]
assert re.search(r"if \(!resetb\) begin\s*inst_reg <= 8'h00;\s*opcode_class <= 2'b00;",d)
assert d.count('opcode_class <=')==2
# All datapath state equations except the two new class writes are byte-identical.
dr=dp.replace(', opcode_class);',');',1)
dr=re.sub(r'^  output reg \[1:0\] opcode_class;[^\n]*\n','',dr,flags=re.M)
dr=re.sub(r'^      opcode_class <= 2\x27b00;[^\n]*\n','',dr,flags=re.M)
dr=re.sub(r'      // N13a: fold.*?\n      opcode_class <= .*?;\n','',dr,flags=re.S)
assert dr==dp0
top=(cur/'y80_top.v').read_text();assert top.count('.opcode_class(opcode_class)')==2
assert re.sub(r'^  wire\s+\[1:0\] opcode_class;[^\n]*\n','',top,flags=re.M).replace('.opcode_class(opcode_class), ','')==(base/'y80_top.v').read_text()
for f in base.glob('*.v'):
 if f.name not in ('control.v','datapath.v','y80_top.v'):assert f.read_bytes()==(cur/f.name).read_bytes(),f
def val(op,pre,cl):
 v=(op<<16)|sum(1<<(4*g+((op>>(2*g))&3)) for g in range(4))
 if pre:v=(v<<4)|{0xcb:1,0xdd:2,0xed:4,0xfd:8}.get(op,0)
 if cl:v=(v<<2)|classes[op]
 return v
def mask(p):
 return int(p.replace('x','0'),2),int(''.join('0' if ch=='x' else '1' for ch in p),2)
def bitmap(labels,h):
 pg='page_reg' in h;pre='opcode_prefix' in h;cl='opcode_class' in h
 width=24+4*pre+2*cl
 ret=0
 for label in labels:
  if label=='default':return None
  n,p=label.split("'b");p=p.replace('_','').lower()
  assert len(p)==int(n)==width+4*pg
  a,b=mask(p[4:] if pg else p)
  bits=sum(1<<op for op in range(256) if val(op,pre,cl)&b==a)
  if pg:
   a,b=mask(p[:4])
   for page in range(16):
    if page&b==a:ret|=bits<<(256*page)
  else:ret|=bits
 return ret
st=Counter()
for i,(a,b) in enumerate(zip(ol,nl)):
 assert a['kind']==b['kind'] and a['header']==b['header'].replace(',opcode_class',''),i
 assert len(a['clauses'])==len(b['clauses']),i
 if a['header']==b['header']:
  assert a['clauses']==b['clauses'],i
  st['unchanged_cases']+=1;continue
 assert 'opcode_class' in b['header']
 st['changed_cases']+=1
 for (al,aa),(bl,ba) in zip(a['clauses'],b['clauses']):
  assert aa==ba,(i,aa,ba)
  assert bitmap(al,a['header'])==bitmap(bl,b['header']),(i,al,bl)
  st['clauses']+=1
  st['opcode_page_clause_checks']+=256*(16 if 'page_reg' in a['header'] else 1)
  st['old_labels']+=len(al);st['new_labels']+=len(bl)
for f in (base.parents[2]/'tests').glob('*'):
 if f.is_file():assert f.read_bytes()==(cur.parents[2]/'tests'/f.name).read_bytes(),f
# Check 58 commands, every binary present.
test=cur.parents[2]/'tests'
bat=[l.strip() for l in (test/'RUN12C3.BAT').read_text().splitlines() if l.strip().upper().startswith('ADL')]
assert len(bat)==len(set(bat))==58
assert all((test/(x+'.COM')).is_file() for x in bat)
print('PASS: exact control actions/other RTL, capture guard, reset, ports; all 256 predecode values')
print('PASS:',dict(st))
print('PASS: unchanged RUN12C3.BAT and 58 COM binaries')
