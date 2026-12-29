#!/usr/bin/env python3
"""MLT SP: all width prefixes in both modes; restore SPS/SPL before branches or DOS."""
from pathlib import Path
from generate_n10 import Test
from generate_n11a import abs_label, short_load

def main():
    p=Test('ADL18S')
    p.db(0xed,0x73);p.addr('saved_sps')
    p.begin('SAVE_SPL')
    p.db(0xed);abs_label(p,0x73,'saved_spl')
    p.done_adl()
    # Two deliberately distinct stack values. No access to either stack
    # with its temporary value; interrupts masked until both restored.
    sps_values=[0x12fe,0x00ff,0xfffe,0x8181,0x0203]
    spl_values=[0x0365a7,0x02fffe,0x0180ff,0x0400ab,0x03ffff]
    for origin in (0,1):
        for i,(suffix,prefix) in enumerate([('DEF',None),('SIS',0x40),('LIS',0x49),('SIL',0x52),('LIL',0x5b)]):
            tag=('A_' if origin else 'Z_')+suffix
            sps=sps_values[i];spl=spl_values[i]
            long=bool(origin if prefix is None else prefix&8)
            word=spl&0xffff if long else sps
            result=(word>>8)*(word&255)
            p.comment(f'{tag}: SPS={sps:04X} SPL={spl:06X}; selected product={result:04X}')
            p.db(0x31,sps&255,sps>>8)
            p.begin(tag)
            p.pair(0x31,spl)
            if not origin:p.done_adl()
            p.db(0xaf,0x37,0x3e,0x5a) # Z,PV,C set; A=5A
            if prefix is not None:p.db(prefix)
            p.db(0xed,0x7c)
            if origin:p.done_adl()
            # Preserve flags through mode switch, direct memory store/load.
            p.db(0xed,0x73);p.addr('snap_sps')
            p.db(0xed,0x7b);p.addr('saved_sps')
            p.begin(tag+'_SAVE')
            p.db(0xed);abs_label(p,0x73,'snap_spl')
            p.db(0xed);abs_label(p,0x7b,'saved_spl')
            p.done_adl()
            for op,flag in [(0xc2,'Z'),(0xd2,'C'),(0xe2,'PV'),(0xfa,'S')]:
                p.fail_if(op,tag+'_'+flag)
            p.check(0x5a,tag+'_A')
            expected_sps=sps if long else result
            expected_spl=(spl&0xff0000)|result if long else spl
            for label,val,n in [('snap_sps',expected_sps,2),('snap_spl',expected_spl,3)]:
                for j in range(n):
                    short_load(p,label,j)
                    p.check((val>>(j*8))&255,tag+('_SPS' if n==2 else '_SPL')+str(j))
    p.db(0xfb);p.puts('passmsg');p.db(0xc3);p.addr('done')
    for tag in p.failures:
        p.lab('fail_'+tag);p.db(0xfb);p.puts('msg_'+tag);p.db(0xc3);p.addr('done')
    p.lab('done');p.db(0xfd,0xe1,0xdd,0xe1,0xc9)
    p.text('startmsg',p.name+' START');p.text('passmsg',p.name+' PASS')
    for tag in p.failures:p.text('msg_'+tag,p.name+' FAIL '+tag)
    for label,n in [('saved_sps',2),('saved_spl',3),('snap_sps',2),('snap_spl',3)]:
        p.lab(label);p.db(*([0]*n))
    p.write()
    here=Path(__file__).resolve().parent
    (here/(p.name+'.COM')).replace(here.parent/(p.name+'.COM'))

if __name__=='__main__':main()
