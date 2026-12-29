#!/usr/bin/env python3
"""ADL25I diagnostic variant. Requires the original ADL25I.ASM and .COM.
Usage: python3 generate_adl25d.py path/ADL25I.ASM path/ADL25I.COM output_directory
The original test and addresses are preserved; only the OUTD2_Z failure handler is redirected.
"""
import re,sys
from pathlib import Path
def assemble(txt):
    labels={}; data=bytearray(); fix=[]
    for line in txt.splitlines():
        line=line.split(';')[0].strip()
        if not line or line.lower()=='org 0100h':continue
        if line.endswith(':'):
            name=line[:-1]; assert name not in labels;labels[name]=0x100+len(data);continue
        op,expr=line.split(None,1)
        if op=='db':data.extend(int(x.rstrip('hH'),16) for x in expr.split(','))
        elif op=='dw':fix.append((len(data),expr));data.extend(b'\0\0')
        else:raise ValueError(line)
    for i,expr in fix:
        m=re.fullmatch(r'(\w+)([+-]\d+)?',expr);assert m,expr
        val=labels[m[1]]+int(m[2] or 0);data[i:i+2]=val.to_bytes(2,'little')
    return bytes(data),labels
def make(src,original):
    old,labs=assemble(src);assert old==original
    start=src.index('fail_OUTD2_Z:\n')
    stop=src.index('fail_OUTD2_N:\n',start)
    assert labs['fail_OUTD2_N']-labs['fail_OUTD2_Z']==12
    src=src[:start]+'fail_OUTD2_Z:\n    db 0C3h\n    dw diag_outd2\n    db '+','.join(['000h']*9)+'\n'+src[stop:]
    out=['; Diagnostic reached in short mode; preserve F before any arithmetic.', 'diag_outd2:']
    def db(*v):out.append('    db '+','.join(f'0{x:02X}h' for x in v))
    def dw(l):out.append('    dw '+l)
    def lab(l):out.append(l+':')
    def abs16(op,l):db(op);dw(l)
    def abs24(op,l):abs16(op,l);db(0)
    db(0xf5,0xe1,0x7d);abs16(0x32,'diag_f')
    db(0xf3,0x5b,0xc3);dw('diag_native');db(0)
    lab('diag_native')
    for i in range(9):
        a=0x028420+i;db(0x3a,a&255,a>>8&255,a>>16);abs24(0x32,f'diag_values+{i}')
    db(0x40,0xc3);dw('diag_short')
    lab('diag_short')
    msg='ADL25I FAIL OUTD2_Z F=__ HL=______ BC=______ DE=______'
    pos=msg.index('__')
    fields=[('diag_f',pos)]
    for key,index in [('HL',0),('BC',3),('DE',6)]:
        pos=msg.index(key+'=')+3
        for j in range(3):fields.append((f'diag_values+{index+2-j}',pos+2*j))
    for ref,pos in fields:
        abs16(0x3a,ref);abs16(0x21,f'diag_msg+{pos}');abs16(0xcd,'diag_hexbyte')
    db(0xfb);abs16(0x11,'diag_msg');db(0x0e,9,0xcd,5,0);abs16(0xc3,'done')
    lab('diag_hexbyte');db(0xf5,0x0f,0x0f,0x0f,0x0f);abs16(0xcd,'diag_hexnib');db(0xf1)
    lab('diag_hexnib');db(0xe6,0x0f,0xfe,0x0a,0x38,0x02,0xc6,0x07,0xc6,0x30,0x77,0x23,0xc9)
    lab('diag_f');db(0)
    lab('diag_values');db(*([0]*9))
    lab('diag_msg');db(*msg.encode(),13,10,36)
    src=src+'\n'+'\n'.join(out)+'\n'
    new,labels=assemble(src)
    for k,v in labs.items():assert labels[k]==v,(k,v,labels[k])
    o=labs['fail_OUTD2_Z']-0x100
    assert new[:o]==old[:o] and new[o+12:len(old)]==old[o+12:]
    assert new[o]==0xc3 and int.from_bytes(new[o+1:o+3],'little')==labels['diag_outd2']
    assert labels['diag_outd2']==len(old)+0x100 and len(new)<0x8000
    print(f'PASS diagnostic layout: {len(old)} -> {len(new)} bytes; original only 12-byte failure stub replaced.')
    return src,new
if __name__=='__main__':
    a,c,o=map(Path,sys.argv[1:]); s,b=make(a.read_text(),c.read_bytes());o.mkdir(parents=True,exist_ok=True);(o/'ADL25D.ASM').write_text(s);(o/'ADL25D.COM').write_bytes(b)
