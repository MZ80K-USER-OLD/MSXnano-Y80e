#!/usr/bin/env python3
"""Focused N5 synthesis log and prior N4b index/prefix gate; not timing proof."""
import re, sys, zipfile, subprocess
from pathlib import Path
p=Path(sys.argv[1]); here=Path(__file__).resolve().parent
r=subprocess.run([sys.executable,str(here/'check_gowin_n4b.py'),str(p)])
if r.returncode: sys.exit(r.returncode)
if p.is_file():
    with zipfile.ZipFile(p) as z:
        log=z.read(next(n for n in z.namelist() if 'gwsynthesis/' in n and n.endswith('.log'))).decode(errors='replace')
        vg=z.read(next(n for n in z.namelist() if 'gwsynthesis/' in n and n.endswith('.vg'))).decode(errors='replace')
else:
    log=next(p.rglob('gwsynthesis/*.log')).read_text(errors='replace')
    vg=next(p.rglob('gwsynthesis/*.vg')).read_text(errors='replace')
names=r'\b(?:pc_inc_bank|pc_dec_bank|pc_inc_low|pc_low_wrap_inc|pc_seq_bank|pc_rel_adjusted|block_pc_bank|addr_plus2_base|addr_plus2)\b'
warnings=[l for l in log.splitlines() if re.search(names,l) and re.search(r'WARN|Undeclared symbol|implicitly declared|does not have a driver|error',l,re.I)]
if warnings:
    print('\n'.join(warnings)); sys.exit('FAIL N5 synthesis warning')
for label in ('pc_inc_bank','pc_dec_bank','pc_inc_low','addr_plus2'):
    n=len(re.findall(r'\bALU\s+'+label+r'_\w+\s*\(',vg))
    print(label,'named ALU cells:',n,'(informational; optimizer can rename)')
print('PASS: focused warnings. Review actual ALU/carry mapping, CPU slack and hardware separately.')
