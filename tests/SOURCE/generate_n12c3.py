#!/usr/bin/env python3
"""Guarded RST test: native ADL vectors in hidden bank 00, MB=01.
Never overwrite a Z80/MSX restart vector. Save/restore private vectors.
Unknown RTL faults may still require reset. Short-target RST is CPU-bench only.
"""
from itertools import product
from generate_n12a import Test, addr, HERE

SP0=0x030001
NAMES=[('DEF',None),('LIL',0x5b)]
def main():
    p=Test('ADL34R')
    def mem(op,label,bank=2,off=0):addr(p,(op,),label,bank,off)
    def jp(label,op=0xc3):mem(op,label,2)
    def put(label,v,bank=2):p.imm(v);mem(0x32,label,bank)
    def check_at(a,v,fail):
        p.absolute(0x3a,a);p.db(0xfe,v);jp(fail,0xc2)
    def check_label(label,v,fail,bank=2,off=0):
        mem(0x3a,label,bank,off);p.db(0xfe,v);jp(fail,0xc2)
    def mb(v):p.imm(v);p.db(0xed,0x6d)
    # Verify original MBASE and separation before touching private bank00.
    p.begin('ENTRY');p.db(0xed,0x6e);p.done_adl();p.check(0,'MB_ENTRY')
    p.begin('BANK2')
    put('scratch',0x35,0);put('scratch',0x92,2)
    mem(0x3a,'scratch',2);p.done_adl();p.check(0x92,'BANK2')
    p.db(0x3a);p.addr('scratch');p.check(0x35,'BANK2_ALIAS')
    p.begin('COPY')
    mem(0x21,'worker',0);mem(0x11,'worker',2)
    ix=len(p.code);line=len(p.lines);p.db(0x01,0,0,0);p.db(0xed,0xb0)
    addr(p,(0xed,0x73),'saved_spl',2)
    jp('worker')
    # Short-mode result display. Keep all BDOS calls after restoring MB,
    # MADL, SPS (never changed in this test) and SPL.
    p.lab('result')
    p.db(0x32);p.addr('result_code')
    p.db(0xb7,0xca);p.addr('passed')
    p.db(0xfb);p.puts('failmsg')
    p.db(0x3a);p.addr('result_code');p.db(0x0f,0x0f,0x0f,0x0f,0xe6,0x0f)
    p.db(0xcd);p.addr('hex_digit')
    p.db(0x3a);p.addr('result_code');p.db(0xe6,0x0f,0xcd);p.addr('hex_digit')
    p.db(0x1e,13,0x0e,2,0xcd,5,0,0x1e,10,0x0e,2,0xcd,5,0)
    p.db(0xc3);p.addr('done')
    p.lab('hex_digit');p.db(0xc6,0x30,0xfe,0x3a,0x38,0x02,0xc6,0x07,0x5f,0x0e,2,0xc3,5,0)
    p.lab('passed');p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg','ADL34R START (private RST vectors)')
    p.text('passmsg','ADL34R PASS')
    p.lab('failmsg');p.db(*b'ADL34R FAIL CASE=',36)
    for tag in p.failures:p.text('msg_'+tag,'ADL34R FAIL '+tag)
    p.lab('result_code');p.db(0)
    p.lab('scratch');p.db(0x35)
    # All code from here executes in private bank02, with no interrupts.
    p.lab('worker')
    p.db(0xed,0x7e)
    put('status',0xf1);mb(1);p.db(0xed,0x6e,0xfe,1);jp('exit_no_vector',0xc2)
    put('scratch',0xa6,0);check_label('scratch',0xa6,'exit_no_vector',0)
    put('status',0xf2);mb(0);check_label('scratch',0x35,'exit_no_vector',0)
    put('status',0xf3);mb(1);check_label('scratch',0xa6,'exit_no_vector',0)
    # Backup private bank00 bytes 00..3F. Each 8-byte RST vector:
    # LD A,vector-ID (1..8); JP.L bank02:handler (unprefixed, already ADL).
    p.pair(0x21,0);mem(0x11,'vector_save',2);p.pair(0x01,64);p.db(0xed,0xb0)
    put('status',0xf4)
    for v in range(8):
        a=v*8
        p.store(a,0x3e);p.store(a+1,v+1);p.store(a+2,0xc3)
        mem(0x21,'handler',2)
        p.db(0x7d);p.absolute(0x32,a+3);p.db(0x7c);p.absolute(0x32,a+4);p.store(a+5,2)
        for off,val in [(0,0x3e),(1,v+1),(2,0xc3),(5,2)]:check_at(a+off,val,'exit_vector')
        mem(0x21,'handler',2);p.absolute(0x3a,a+3);p.db(0xbd);jp('exit_vector',0xc2)
        p.absolute(0x3a,a+4);p.db(0xbc);jp('exit_vector',0xc2)
    for i,(v,(key,px),madl) in enumerate(product(range(8),NAMES,range(2)),1):
        marker=bool(madl or px is not None)
        tag=f'{i:02X}_RST{v*8:02X}_{key}_M{madl}'
        p.comment(tag);p.lab('case_'+tag);put('status',i);put('seen',0)
        put('vector_id',v+1);put('mix',int(marker));p.db(0xed,0x7d if madl else 0x7e)
        mem(0x21,'after_'+tag,2);mem(0x22,'expected')
        p.pair(0x31,SP0)
        p.db(*(() if px is None else (px,)),0xc7+8*v)
        p.lab('after_'+tag)
        check_label('seen',0xa5,'exit_vector')
        addr(p,(0xed,0x73),'snap',2)
        for j in range(3):check_label('snap',SP0>>(8*j)&255,'exit_vector',2,j)
    put('status',0);jp('exit_vector')
    # Verify independently selected vector, SPL and byte order BEFORE
    # RET. A wrong frame never returns through its unverified PC.
    p.lab('handler')
    p.db(0x47);mem(0x3a,'vector_id');p.db(0xb8);jp('exit_vector',0xc2)
    addr(p,(0xed,0x73),'snap',2);mem(0x3a,'mix');p.db(0xb7);jp('frame0',0xca)
    for marker in (1,0):
        p.lab('frame'+str(marker));frame=SP0-3-marker
        for j in range(3):check_label('snap',frame>>(8*j)&255,'exit_vector',2,j)
        if marker:check_at(frame,3,'exit_vector')
        for j in range(3):
            mem(0x3a,'expected',2,j);p.db(0x47);p.absolute(0x3a,frame+marker+j);p.db(0xb8);jp('exit_vector',0xc2)
        put('seen',0xa5)
        p.db(*((0x5b,0xc9) if marker else (0xc9,)))
    p.lab('exit_vector')
    mem(0x21,'vector_save',2);p.pair(0x11,0);p.pair(0x01,64);p.db(0xed,0xb0)
    p.lab('exit_no_vector')
    p.db(0xed,0x7e);addr(p,(0xed,0x7b),'saved_spl',2);mb(0)
    put('scratch',0x35,0)
    mem(0x3a,'status');p.db(0x40,0xc3);p.addr('result')
    for label,n in [('vector_save',64),('expected',3),('snap',3),('saved_spl',3),('status',1),('seen',1),('mix',1),('vector_id',1)]:
        p.lab(label);p.db(*([0]*n))
    p.lab('worker_end')
    n=p.labels['worker_end']-p.labels['worker'];assert n<0x8000
    p.code[ix:ix+4]=bytes((1,n&255,n>>8,0));p.lines[line]='    db 01h,'+f'0{n&255:02X}h,0{n>>8:02X}h,00h'
    p.write();(HERE/'ADL34R.COM').replace(HERE.parent/'ADL34R.COM')
    b=(HERE.parent/'RUN12C1.BAT').read_bytes()+b'ADL34R\r\n'
    assert len(b.splitlines())==len(set(b.splitlines()))==58
    assert all((HERE.parent/(x.decode()+'.COM')).is_file() for x in b.splitlines())
    (HERE.parent/'RUN12C3.BAT').write_bytes(b)
    print('ADL34R: 32 cases; COM',len(p.code),'bytes; worker',n,'bytes')
if __name__=='__main__':main()
