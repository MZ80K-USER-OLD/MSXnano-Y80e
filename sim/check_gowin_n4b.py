#!/usr/bin/env python3
"""Focused post-synthesis gate. Usage: python check_gowin_n4b.py impl|impl.zip."""
import re,sys,zipfile,subprocess
from pathlib import Path
p=Path(sys.argv[1]); here=Path(__file__).resolve().parent
r=subprocess.run([sys.executable,str(here/'check_gowin_index.py'),str(p)])
if r.returncode: sys.exit(r.returncode)
if p.is_file():
    with zipfile.ZipFile(p) as z:
        names=z.namelist()
        log=z.read(next(n for n in names if 'gwsynthesis/' in n and n.endswith('.log'))).decode(errors='replace')
        vg=z.read(next(n for n in names if 'gwsynthesis/' in n and n.endswith('.vg'))).decode(errors='replace')
else:
    log=next(p.rglob('gwsynthesis/*.log')).read_text(errors='replace')
    vg=next(p.rglob('gwsynthesis/*.vg')).read_text(errors='replace')
warnings=[l for l in log.splitlines() if re.search(r'\b(?:opcode_prefix|opcode_pair|index_addr_upper|state_nxt|tran_sel)(?:\b|\[)',l)
          and re.search(r'WARN|Undeclared symbol|implicitly declared|does not have a driver|error',l,re.I)]
if warnings:
    print('\n'.join(warnings)); sys.exit('FAIL targeted synthesis warning')
for name,want in [('opcode_pair',16),('opcode_prefix',4)]:
    n=len(re.findall(r'\bDFF\w*\s+'+name+r'_\w+\s*\(',vg))
    print(name,'named FF cells:',n)
    if n!=want: sys.exit('REVIEW: expected named FF count differs; inspect mapping manually before hardware')
print('PASS: focused warning/FF/index carry gate, not a complete functional or timing equivalence check.')
