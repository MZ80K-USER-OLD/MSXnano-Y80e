#!/usr/bin/env python3
"""Checks actual legacy decode table entries, and independent arithmetic/address equations.
This is NOT Verilog compilation, RTL simulation, or Gowin timing analysis."""
from pathlib import Path
import re, random
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()

def decode(title,state,op,page):
    start=re.search(r"(?m)^ +/\* +"+re.escape(title)+r"\s+\*/",s).end()
    block=s[start:].split('  /*****************************************************************************************/',2)[1]
    block=re.sub(r'//[^\n]*','',block)
    # Match top-level state alternatives, including grouped labels.
    pattern=r"(?m)^ {6}((?:`[A-Z0-9]+,\s*\n {6})*`[A-Z0-9]+):\s*"
    labels=list(re.finditer(pattern,block))
    for i,m in enumerate(labels):
        if '`'+state not in re.findall(r'`[A-Z0-9]+',m.group(1)):continue
        body=block[m.end():labels[i+1].start() if i+1<len(labels) else len(block)]
        casem=re.match(r'begin\s*casex\s*\((inst_reg|\{page_reg, inst_reg\})\)\s*',body)
        if not casem:
            return re.match(r'\w+\s*=\s*([^;]+);',body).group(1).strip()
        table=body[casem.end():].split('endcase',1)[0]
        width=8 if casem.group(1)=='inst_reg' else 12
        bits=f'{op:08b}' if width==8 else f'{page:04b}{op:08b}'
        matches=[]; default=None
        for pat,val in re.findall(r"((?:\s*(?:\d+'b[01x]+|default)\s*,?)+)\s*:\s*\w+\s*=\s*([^;]+);",table):
            if 'default' in pat:default=val.strip()
            for p in re.findall(r"\d+'b([01x]+)",pat):
                if len(p)==width and all(a=='x' or a==b for a,b in zip(p,bits)):matches.append(val.strip())
        if matches:
            assert len(set(matches))==1,(title,state,op,page,matches)
            return matches[0]
        assert default is not None,(title,state,op,page)
        return default
    # All sections end with a top-level default assignment.
    return re.findall(r'(?m)^ {6}default:\s*\w+\s*=\s*([^;]+);',block)[-1].strip()

def expect(title,st,p,o,wanted):
    got=decode(title,st,o,p)
    assert got==wanted,(title,st,p,f'{o:02X}',got,wanted)

arithmetic=[]
for page,dst in [(0,'HL'),(4,'IX'),(5,'IY')]:
    for src,op in [('BC',0x09),('DE',0x19),(dst,0x29),('SP',0x39)]:
        arithmetic.append((page,op,dst,src,'ADD'))
for src,op in [('BC',0x42),('DE',0x52),('HL',0x62),('SP',0x72)]:
    arithmetic.extend([(8,op,'HL',src,'SBC'),(8,op+8,'HL',src,'ADC')])
for p,o,dst,src,kind in arithmetic:
    ds='DEC1' if p==0 else 'DEC2'
    for t,st,v in [('next state control',ds,'`sIF1B'),
                   ('alu operation control',ds,'`ALUOP_'+kind),
                   ('alu a input control',ds,'`ALUA_'+dst),
                   ('alu b input control',ds,'`ALUB_'+src),
                   ('register write control','IF1B','`WREG_'+dst),
                   ('s flag control','IF1B',"1'b"+str(int(kind!='ADD'))),
                   ('z flag control','IF1B',"1'b"+str(int(kind!='ADD'))),
                   ('h flag control','IF1B','`HFLG_H'),
                   ('pv flag control','IF1B','`PFLG_'+('NUL' if kind=='ADD' else 'V')),
                   ('n flag control','IF1B','`NFLG_'+('1' if kind=='SBC' else '0')),
                   ('c flag control','IF1B',"1'b1")]:
        expect(t,st,p,o,v)
    print(f'{p:X}:{o:02X} {kind} {dst},{src} decode, writes, flag enables PASS')

absolute=[]
for p,r in [(0,'HL'),(4,'IX'),(5,'IY')]:
    absolute.extend([(p,0x22,r,False),(p,0x2a,r,True)])
for r,o in [('BC',0x43),('DE',0x53),('HL',0x63),('SP',0x73)]:
    absolute.extend([(8,o,r,False),(8,o+8,r,True)])
for p,o,r,read in absolute:
    ds='DEC1' if p==0 else 'DEC2'
    a='RD' if read else 'WR'
    for st,nxt in [(ds,'OF1B'),('OF1B','OF2A'),('OF2A','OF2B'),('OF2B','ADR1'),('ADR1','ADR2'),
                   ('ADR2',a+'1A'),(a+'1A',a+'1B'),(a+'1B',a+'2A'),
                   (a+'2A',a+'2B'),(a+'2B','IF1A')]:
        expect('next state control',st,p,o,'`s'+nxt)
    for title,st,want in [
        ('address output control','ADR1','`ADD_ALU'),
        ('alu operation control','ADR1','`ALUOP_PASS'),
        ('alu b input control','ADR1','`ALUB_DIN'),
        ('register write control','ADR2','`WREG_TMP'),
        ('transaction type control','ADR2','`TRAN_MEM'),
        ('address output control',a+'1A','`ADD_ALU'),
        ('alu operation control',a+'1A','`ALUOP_ADD'),
        ('alu a input control',a+'1A','`ALUA_ONE'),
        ('alu b input control',a+'1A','`ALUB_TMP'),
        ('transaction type control',a+'1B','`TRAN_MEM'),
        ('address output control',a+'2A','`ADD_PC'),
        ('transaction type control',a+'2B','`TRAN_IF')]:
        expect(title,st,p,o,want)
    if read:
        expect('data input register control','RD1B',p,o,'`DI_DI0')
        expect('data input register control','RD2B',p,o,'`DI_DI1')
        expect('alu b input control','IF1A',p,o,'`ALUB_DIN')
        expect('alu operation control','IF1A',p,o,'`ALUOP_PASS')
        expect('register write control','IF1B',p,o,'`WREG_'+r)
    else:
        expect('data output register control','WR1A',p,o,'`DO_LSB')
        expect('data output register control','WR2A',p,o,'`DO_MSB')
    print(f'{p:X}:{o:02X} {r} absolute {"read" if read else "write"} legacy state/bus path PASS')
for o,r in [(0x4c,'BC'),(0x5c,'DE'),(0x6c,'HL'),(0x7c,'SP')]:
    expect('next state control','DEC2',8,o,'`sIF1B')
    expect('alu operation control','DEC2',8,o,'`ALUOP_MLT')
    expect('alu b input control','DEC2',8,o,'`ALUB_'+r)
    expect('register write control','IF1B',8,o,'`WREG_'+r)
    print(f'ED {o:02X} MLT {r} uses unchanged multiplier path PASS')

math_set={(p,o) for p,o,*_ in arithmetic}
abs_set={(p,o) for p,o,*_ in absolute}
seen_math=set();seen_abs=set()
for p in range(16):
    for o in range(256):
        if (p in (0,4,5) and o>>6==0 and o&15==9) or (p==8 and o>>6==1 and o&7==2):
            seen_math.add((p,o))
        if (p in (0,4,5) and o in (0x22,0x2a)) or (p==8 and o>>6==1 and o&7==3):
            seen_abs.add((p,o))
assert seen_math==math_set and seen_abs==abs_set
for token in ('rr_math_result = (carry16 ^ rr_math_sub) ? rr_math_c1 : rr_math_c0',
              'rr_math_carry = rr_math_result[8] ^ rr_math_sub',
              'rr_math_zero = !(|{rr_math_result[7:0], adder_out})',
              'abs_rr_loop = data_long && (abs_rr_opcode || ind_rr_opcode) && !abs_rr_third',
              'abs_rr_third && state_reg == `sRD2B',
              'abs_rr_third && state_reg == `sWR2A',
              'abs_rr_plus2 = rr_xfer_base_low + 16\'d2',
              'abs_rr_loop || (abs_rr_second && tmp_reg[0])',
              'wire [15:0] mult_out = alub_in[15:8] * alub_in[7:0];'):
    assert token in s,token
print('Page/opcode guard model: 20 arithmetic, 14 absolute (4096 combinations), PASS')

# Exhaustively test upper ALU for all byte pairs, carry/borrow, add/sub.
for sub in (0,1):
    for a in range(256):
        for b in range(256):
            c0=a+(b^(255 if sub else 0))
            c1=c0+1
            for low_c in (0,1):
                u=c1 if low_c^sub else c0
                ref=a-b-low_c if sub else a+b+low_c
                assert u&255==ref&255
                assert (u>>8)^sub==int(ref<0 if sub else ref>255)
print('Upper-byte carry-select equations: 262144 cases PASS')

def signed24(x):
    return x-0x1000000 if x&0x800000 else x
rng=random.Random(0x050e7)
corner=[0,1,0x7ff,0x800,0xfff,0x1000,0x7fff,0x8000,0xfffe,0xffff,0x10000,0x10001,0x7ffffe,0x7fffff,0x800000,0x800001,0xfffffe,0xffffff]
count=0
for sub in (0,1):
    for a,b in [(a,b) for a in corner for b in corner]+[(rng.randrange(1<<24),rng.randrange(1<<24)) for _ in range(50000)]:
        for c in (0,1):
            lo=(a&65535)-(b&65535)-c if sub else (a&65535)+(b&65535)+c
            cy=int(lo<0 if sub else lo>65535)
            ah,bh=a>>16,b>>16
            u=ah+(bh^(255 if sub else 0))+(cy^sub)
            r=((u&255)<<16)|(lo&65535)
            ref=a-b-c if sub else a+b+c
            signed=signed24(a)-signed24(b)-c if sub else signed24(a)+signed24(b)+c
            ov=int(((ah>>7)^(bh>>7))==sub and ((ah>>7)^((u>>7)&1)))
            assert r==ref&0xffffff
            assert (u>>8)^sub==int(ref<0 if sub else ref>0xffffff)
            assert bool(ov)==(not -0x800000<=signed<=0x7fffff)
            assert bool(r&0x800000)==bool((ref&0xffffff)&0x800000)
            assert (r==0)==(ref&0xffffff==0)
            count+=1
print(f'24-bit arithmetic/carry/zero/sign/overflow equation model: {count} cases PASS')

# Check all low values with representative banks; additional full-address boundary
# cases include FF:FFFF->00:0000 modulo 24-bit.
count=0
for high in (0,1,0x7f,0xfe,0xff):
    for low in range(65536):
        for off in (0,1,2):
            carry=(low>>1==0x7fff) and (off==2 or (off==1 and bool(low&1)))
            addr=(((high+int(carry))&255)<<16)|((low+off)&65535)
            assert addr==((((high<<16)|low)+off)&0xffffff)
            count+=1
print(f'Absolute 24-bit address +0/+1/+2 equations: {count} cases PASS')
