#!/usr/bin/env python3
"""Focused post-synthesis gate for the observed N3/N3c IX-bank regression.
Usage: python check_gowin_index.py <impl directory or impl.zip>
Not a general netlist equivalence proof. Names may change with synthesis.
"""
import re,sys,zipfile
from pathlib import Path
p=Path(sys.argv[1])
if p.is_file():
    with zipfile.ZipFile(p) as z:
        names=z.namelist()
        logname=next(n for n in names if 'gwsynthesis/' in n and n.endswith('.log'))
        vgname=next(n for n in names if 'gwsynthesis/' in n and n.endswith('.vg'))
        log=z.read(logname).decode(errors='replace')
        vg=z.read(vgname).decode(errors='replace')
else:
    log=next(p.rglob('gwsynthesis/*.log')).read_text(errors='replace')
    vg=next(p.rglob('gwsynthesis/*.vg')).read_text(errors='replace')
warnings=[x for x in log.splitlines() if 'index_addr_upper' in x and
          re.search(r'Undeclared symbol|implicitly declared|does not have a driver|WARN|error',x,re.I)]
for w in warnings: print(w)
m=re.search(r'^module datapath\b.*?^endmodule',vg,re.M|re.S)
if not m:
    sys.exit('REVIEW: datapath module renamed or flattened; inspect netlist manually')
a=m[0]
alu=len(re.findall(r'\bALU index_adjusted_\w+',a))
print('Named index_adjusted ALU cells:',alu)
m=re.search(r'\bALU addr_disp_sum_15_s\s*\(.*?\);',a,re.S)
if m:
    cout=re.search(r'\.COUT\(([^)]+)\)',m[0])[1]
    # Check actual primitive input use, not wire-name string count.
    uses=len(re.findall(r'\.(?:I\d+|CIN|DI\w*|D)\s*\(\s*'+re.escape(cout)+r'\s*\)',a))
    print('Low-word final carry:',cout,'local primitive input uses:',uses)
    # N3d/N4a synthesis can move the carry-dependent bank select into
    # ALUOUT. Follow scalar port binding and its child input declaration.
    if uses==0:
        for inst in re.finditer(r'(?m)^\s*(\w+)\s+(\w+)\s*\((.*?)\);',a,re.S):
            typ,name,ports=inst.groups()
            if typ!='aluout' or name!='ALUOUT': continue
            child=re.search(r'^module '+typ+r'\b.*?^endmodule',vg,re.M|re.S)
            if not child: continue
            for pm in re.finditer(r'\.(\w+)\s*\(\s*'+re.escape(cout)+r'\s*\)',ports):
                port=pm[1]
                dec=re.search(r'(?m)^input\s+(?:\[(\d+):(\d+)\]\s+)?'+re.escape(port)+r'\s*;',child[0])
                if not dec: continue
                hi,lo=dec.groups()
                if hi is not None and hi!=lo: continue
                net=port if hi is None else port+'['+hi+']'
                n=len(re.findall(r'\.(?:I\d+|CIN|DI\w*|D)\s*\(\s*'+re.escape(net)+r'\s*\)',child[0]))
                print('ALUOUT child input:',net,'primitive input uses:',n)
                uses+=n
else:
    uses=None
    print('REVIEW: displacement carry cell renamed or removed')
if warnings or uses==0:
    sys.exit('FAIL: targeted warning or unused displacement carry; do not proceed to hardware')
if uses is None or alu!=7:
    sys.exit('REVIEW: mapping differs from known-good N3b; inspect complete netlist')
print('PASS: no index_addr_upper warnings; seven named ALU cells and live displacement carry')
print('Focused gate only; hardware and full timing tests are still required.')
