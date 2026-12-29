#!/usr/bin/env python3
"""Checks COM source roundtrip and diagnostic flow with a small instruction model.
This is NOT an eZ80 RTL simulation and cannot establish actual flag semantics.
Model deliberately assumes specified OUT instructions and can inject Z faults.
"""
from pathlib import Path
import re
from contextlib import redirect_stdout
from io import StringIO
from generate_adl25m import make
HERE=Path(__file__).resolve().parent
with redirect_stdout(StringIO()): spec=make()
orig=(HERE.parent/'ADL25M.COM').read_bytes()
assert orig==spec.b
labels={}; code=bytearray(); fix=[]
for l in (HERE/'ADL25M.ASM').read_text().splitlines():
    l=l.split(';')[0].strip()
    if not l or l.lower()=='org 0100h':continue
    if l.endswith(':'):labels[l[:-1]]=len(code)+0x100;continue
    op,x=l.split(None,1)
    if op=='db':code.extend(int(a[:-1],16) for a in x.split(','))
    else:
        assert op=='dw';fix.append((len(code),x));code.extend(b'\0\0')
for off,expr in fix:
    m=re.fullmatch(r'(\w+)([+-]\d+)?',expr)
    code[off:off+2]=(labels[m[1]]+int(m[2] or 0)).to_bytes(2,'little')
assert bytes(code)==orig
print('PASS independent ASM db/dw round-trip',len(orig),'bytes')

def model(fault=None):
    mem=bytearray(65536);mem[0x100:0x100+len(orig)]=orig
    pc=0x100; long=False; A=0;F=0; B=0;D=0;H=0; stack=[];out=[];case=0;store_count=None
    def fetch(n=1):
        nonlocal pc
        v=int.from_bytes(mem[pc:pc+n],'little');pc+=n;return v
    def setz(z):
        nonlocal F
        F=(F&~0x40)|(0x40 if z else 0)
    def wr(a,v,n):
        assert a>=0x100 and a+n<=0x100+len(orig)
        mem[a:a+n]=v.to_bytes(n,'little')
    for _ in range(30000):
        op=fetch();width=3 if long else 2
        if op in (0xf3,0xfb):pass
        elif op in (0x5b,0x40):
            assert fetch()==0xc3
            long=op==0x5b;pc=fetch(3 if long else 2)
            assert not stack or len(stack)==2 # only saved IX/IY remain
        elif op==0x3e:A=fetch()
        elif op==0x0e:B=(B&~255)|fetch()
        elif op==0x01:B=fetch(width)
        elif op==0x11:D=fetch(width)
        elif op==0x21:H=fetch(width)
        elif op==0x32:wr(fetch(width),A,1)
        elif op==0x3a:A=mem[fetch(width)]
        elif op==0x22:wr(fetch(width),H,width);store_count=1
        elif op==0xed:
            op2=fetch()
            if op2 in (0x43,0x53):
                wr(fetch(width),B if op2==0x43 else D,width)
                store_count=(store_count or 0)+1
                if fault=='store' and case==2 and store_count==3:setz(False)
            else:
                assert op2 in (0xa4,0xac,0xab)
                assert B&255==0xa0
                count=((B>>8)-1)&255
                c=((B&255)+(1 if op2==0xa4 else -1 if op2==0xac else 0))&255
                B=(B&0xff0000)|(count<<8)|c
                F=(2 if mem[H]&0x80 else 0)
                setz(count==0)
                H=(H+(1 if op2==0xa4 else -1))&((1<<(width*8))-1)
                case+=1
                if fault=='out' and case==2:setz(False)
        elif op==0xc2:
            ptr=fetch(width)
            if not F&0x40:pc=ptr
        elif op==0xc3:pc=fetch(width)
        elif op==0xcd:
            ptr=fetch(width);assert not long
            if ptr==5:
                assert B&255==9
                end=mem.index(36,D);out.append(mem[D:end].decode('ascii'))
            else:stack.append(pc);pc=ptr
        elif op==0xc9:
            assert not long
            if not stack:break
            pc=stack.pop()
        elif op in (0xdd,0xfd):
            assert not long
            ins=fetch()
            if ins==0xe5:stack.append(0xbeef)
            else:assert ins==0xe1;stack.pop()
        elif op==0xf5:assert not long;stack.append((A<<8)|F)
        elif op==0xe1:assert not long;H=stack.pop()
        elif op==0xf1:assert not long;v=stack.pop();A=v>>8;F=v&255
        elif op==0x7d:A=H&255
        elif op==0xb7:setz(A==0)
        elif op==0xaf:A=0;setz(True)
        elif op==0x0f:A=(A>>1)|((A&1)<<7)
        elif op==0xe6:A&=fetch();setz(A==0)
        elif op==0xfe:
            n=fetch();F=(0x40 if A==n else 0)|(1 if A<n else 0)
        elif op==0x38:
            d=fetch();pc+=(d if d<128 else d-256) if F&1 else 0
        elif op==0xc6:A=(A+fetch())&255
        elif op==0x77:wr(H,A,1)
        elif op==0x23:H=(H+1)&0xffff
        else:raise AssertionError((hex(op),hex(pc-1)))
    else:raise AssertionError('no DOS return in model')
    assert case==11 and len(out)==13 and not stack and not long and 'ADL25M END' in out[-1]
    return out
normal=model()
for (tag,line,op,val,count,long,upper),row in zip(spec.cases,normal[1:-1]):
    z='1' if count==1 else '0';hl=labels['scratch_data']+(1 if op==0xa4 else -1)
    bc=(upper<<16)|((count-1)<<8)|(0xa0+(1 if op==0xa4 else -1 if op==0xac else 0))
    assert f'Z={z}{z}' in row
    assert f'HL={hl:06X} BC={bc:06X} DE={(upper<<16)|0x12a0:06X}' in row
    f=int(re.search(r'F=([0-9A-F]{2})',row)[1],16);assert bool(f&64)==(count==1)
print('PASS model: 11 cases, register displays, expected Z/F, DOS return')
assert 'Z=00 F=02' in model('out')[2]
assert 'Z=10 F=02' in model('store')[2]
print('PASS model: injected immediate vs post-store Z errors distinguishable')
print('LIMIT: diagnostic code flow model only; not a simulator of current Y80e RTL.')
