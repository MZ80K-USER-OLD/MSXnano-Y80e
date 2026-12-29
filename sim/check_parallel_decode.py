#!/usr/bin/env python3
"""Source audit: binary decode with valid state values and correlated fetch predecode."""
import re,sys
from pathlib import Path
from itertools import product
from collections import Counter
root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[1]/'fpga/Y80e_ADL/core_src'
s=(root/'control.v').read_text()
defines=(root/'defines.v').read_text()
dp=(root/'datapath.v').read_text()
# Guard the model of the correlated one-hot predecode.
capture=re.search(r"else if \(cpu_ce && (?:ld_inst|\(ld_inst \|\| im0_inject\))\) begin\s*inst_reg <= data_in;.*?opcode_prefix <= (.*?);.*?opcode_pair <= (.*?);",dp,re.S)
assert capture, "fetch predecode did not match"
assert re.findall(r"data_in == 8'h([0-9a-f]+)", capture[1])==['fd','ed','dd','cb']
assert re.findall(r"data_in\[(\d+:\d+)\] == 2'b([01]{2})",capture[2])==[(g,v) for g in ('7:6','5:4','3:2','1:0') for v in ('11','10','01','00')]
assert "opcode_pair <= 16'h1111" in dp and "opcode_prefix <= 4'b0000" in dp
def blank(m): return re.sub(r'[^\n]',' ',m[0])
clean=re.sub(r'//[^\n]*|/\*.*?\*/',blank,s,flags=re.S)
defs=dict(re.findall(r"`define\s+(\w+)\s+(\d+'b[01xX_]+)",defines))
def pat(t):
 t=defs[t[1:]] if t.startswith('`') else t
 n,p=t.split("'b");p=p.replace('_','').lower()
 assert len(p)==int(n),(n,p)
 return p
def mask(p):return int(p.replace('x','0'),2),(int(''.join('0' if x=='x' else '1' for x in p),2))
# case headers and nesting
stack=[]; cases=[]
for m in re.finditer(r'\b(case[xz]?)\s*\(([^()]*)\)|\bendcase\b',clean):
 if m[1]:
  c={'start':m.start(),'body':m.end(),'header':m[2],'type':m[1],'children':[],'pc':bool(re.search('parallel_case',s[m.end():s.find('\n',m.end())]))}
  if stack:stack[-1]['children'].append(c)
  cases.append(c);stack.append(c)
 else:
  c=stack.pop();c['end']=m.start();c['stop']=m.end()
assert not stack
tag=r"(?:`\w+|\d+'b[01xX_]+|default)"
label=re.compile(r'(?m)^\s*('+tag+r'(?:\s*,\s*'+tag+r')*)\s*:')
states=[(k,int(pat('`'+k),2)) for k in defs if re.match(r's[A-Z]',k)]
stats=Counter(); conflicts=[]
for c in cases:
 body=clean[c['body']:c['end']]
 for ch in reversed(c['children']):
  a,b=ch['start']-c['body'],ch['stop']-c['body']
  body=body[:a]+re.sub(r'[^\n]',' ',body[a:b])+body[b:]
 labels=list(label.finditer(body))
 assert labels,(c['header'],s.count('\n',0,c['start'])+1)
 # Check that any direct literal/macro at the start of a line, followed
 # by comma/colon, is covered by the parser. Nested case text is masked.
 raw_tags=re.findall(r'(?m)^\s*('+tag+r')\s*[,|:]',body)
 for m in re.finditer(r'(?m)^\s*('+tag+r')\s*[,|:]',body):
  assert any(x.start()<=m.start() and m.end()<=x.end() for x in labels), (c['header'],m[0])
 clauses=[]
 for i,m in enumerate(labels):
  pos=c['body']+m.start(1)
  end=c['body']+(labels[i+1].start() if i+1<len(labels) else len(body))
  action=re.sub(r'\s+','',clean[c['body']+m.end():end])
  pats=[] if m[1]=='default' else [pat(p.strip()) for p in m[1].split(',')]
  clauses.append((s.count('\n',0,pos)+1,action,pats))
 keys=re.findall(r'\w+',c['header'])
 stats['all_cases']+=1
 if c['pc']:stats['annotated']+=1
 if not c['pc']:continue
 assert c['type']=='casex',c['type']
 # legal binary state & opcode combinations, all 16 raw pages
 vals=[]
 if keys in [['state_reg'],['state_nxt']]:
  vals=[(n,v,True) for n,v in states]
  assert len(vals)==32
 else:
  widths={'page_reg':4,'inst_reg':8,'opcode_pair':16,'opcode_prefix':4}
  assert all(k in widths for k in keys),keys
  for pg,op in product(range(16) if 'page_reg' in keys else [0], range(256)):
   d={'page_reg':pg,'inst_reg':op,'opcode_pair':sum(1<<(4*g+((op>>(2*g))&3)) for g in range(4)), 'opcode_prefix':{0xcb:1,0xdd:2,0xed:4,0xfd:8}.get(op,0)}
   if 'inst_reg' not in keys and 'opcode_pair' not in keys and 'opcode_prefix' in keys and op not in [0,0xcb,0xdd,0xed,0xfd]:continue
   v=0
   for k in keys:v=(v<<widths[k])|d[k]
   vals.append((f'page={pg:X} op={op:02X}',v,pg<=8))
 width=32 if keys in [['state_reg'],['state_nxt']] else sum(widths[k] for k in keys)
 assert all(len(p)==width for _,_,pats in clauses for p in pats),(c['header'],width)
 ms=[(line,act,[mask(p) for p in pats]) for line,act,pats in clauses if pats]
 stats['explicit_labels']+=sum(len(x[2]) for x in ms)
 stats['binary_inputs']+=len(vals)
 for descr,v,valid in vals:
  hits=[(line,act) for line,act,pats in ms if any(v&m==b for b,m in pats)]
  if len(hits)>1:
   if len(set(act for line,act in hits))==1:stats['same_action_overlap']+=1;continue
   stats['different_action_overlap']+=1
   if valid:stats['valid_overlap']+=1
   conflicts.append((s.count('\n',0,c['start'])+1,descr,valid,hits))
print(root,stats)
groups={}
for line,descr,valid,hits in conflicts:
 k=(line,tuple((l,a) for l,a in hits));groups.setdefault(k,[]).append((descr,valid))
for (line,hits),examples in groups.items():
 print('CONFLICT',line,'n=',len(examples),'legal=',sum(v for d,v in examples),'examples=',','.join(d for d,v in examples[:4]),'hits=',hits)

if '--report-only' not in sys.argv: assert not conflicts, 'conflicting parallel_case outputs'
