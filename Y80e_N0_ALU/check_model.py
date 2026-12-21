import random
r=random.Random(80)
M=(1<<24)-1
widths=(4,8,12,16,24)
def check(a,b,sub,cin):
    bb=b^(M if sub else 0); c0=cin^sub
    full=a+bb+c0; y=full&M
    ref=[((a&((1<<w)-1))+(bb&((1<<w)-1))+c0)>>w for w in widths]
    lo=(a&65535)+(bb&65535)+c0
    hi=(a>>16)+(bb>>16)+(lo>>16)
    ya=((hi&255)<<16)|(lo&65535)
    ca=[((ya^a^bb)>>w)&1 for w in widths[:3]]+[lo>>16,hi>>8]
    cb=[((y^a^bb)>>w)&1 for w in widths[:-1]]+[full>>24]
    carry=c0; yc=0; cc=[]
    for i in range(24):
        t=((a>>i)&1)+((bb>>i)&1)+carry
        yc|=(t&1)<<i; carry=t>>1
        if i+1 in widths: cc.append(carry)
    assert ya==y==yc and ca==cb==cc==ref
    assert y==((a-b-cin if sub else a+b+cin)&M)
    for w in (8,16,24):
        mask=(1<<w)-1; sign=1<<(w-1)
        signed=lambda x: (x&mask)-(1<<w) if x&sign else x&mask
        t=signed(a)-signed(b)-cin if sub else signed(a)+signed(b)+cin
        ov=bool((~(a^bb)&(a^y))&sign)
        assert ov==(not -sign<=t<sign)
for i in range(100000): check(r.randrange(M+1),r.randrange(M+1),r.randrange(2),r.randrange(2))
for i in range(24):
    check((1<<i)-1,1,0,0); check(1<<i,1,1,0)
print('PASS 100048 arithmetic model vectors (not RTL simulation)')
