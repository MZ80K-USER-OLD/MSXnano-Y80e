#include <cassert>
#include <cstdint>
#include <cstdio>
#include <array>
#include <random>

// Independent two-state arithmetic model. Old N1 nibble subtracts use
// borrow bits; N2 derives boundary taps from the inferred sum bits.
uint64_t count=0;
void check(uint32_t a, uint32_t b, unsigned op, unsigned c, unsigned word, unsigned daa, unsigned dc) {
    bool sub=op==16||op==17||op==32||op==33;
    bool use_c=op==8||op==9||op==32||op==33;
    unsigned borrow_in=use_c?c:0;
    uint32_t b_ext=op==4 ? ((b&128)?(b&255)|0xffff00u:b&255):b;
    uint32_t bx=b_ext^(sub?0xffffffu:0);
    unsigned cin=borrow_in^sub;
    uint32_t sum_ext=(a*2+1)+(bx*2+cin);
    uint32_t result=(sum_ext>>1)&0xffffff;
    auto tap=[&](unsigned k){return ((result^a^bx)>>k&1u)^unsigned(sub);};
    unsigned c24=(sum_ext>>25)^unsigned(sub);
    // N1 legacy nibble algorithm, including signed-byte extension.
    unsigned carry=borrow_in, old=0;
    std::array<unsigned,5> carr{};
    for(unsigned i=0;i<4;i++){
        unsigned av=a>>(i*4)&15, bv=b_ext>>(i*4)&15;
        unsigned v=(sub?av-bv-carry:av+bv+carry)&31;
        old|=(v&15)<<(i*4);
        carry=v>>4;
        carr[i+1]=carry;
    }
    assert((result&65535)==old);
    for(unsigned i=1;i<=4;i++)assert(tap(i*4)==carr[i]);
    assert((word?tap(16):daa?dc:tap(8))==(word?carr[4]:daa?dc:carr[2]));
    assert((word?tap(12):tap(4))==(word?carr[3]:carr[1]));
    // Legacy overflow case table vs XOR form.
    unsigned bit=(op==8||op==0||op==16||op==32)?15:7;
    bool pos=op==8||op==0||op==9||op==1||op==3;
    bool neg=op==32||op==16||op==33||op==17;
    bool sa=a>>bit&1,sb=b>>bit&1,sr=old>>bit&1;
    bool old_over=pos?((!sr&&sa&&sb)||(sr&&!sa&&!sb)):neg?((!sr&&sa&&!sb)||(sr&&!sa&&sb)):false;
    bool new_over=pos?(!(sa^sb)&&(sa^sr)):neg?((sa^sb)&&(sa^sr)):false;
    assert(old_over==new_over);
    // Independent full-width unsigned sum/subtract, incl sign-extended d.
    int64_t ref=sub?int64_t(a)-b_ext-borrow_in:int64_t(a)+b_ext+borrow_in;
    assert(result==(uint32_t(ref)&0xffffff));
    assert(c24==unsigned(sub?ref<0:ref>0xffffff));
    if(op==0||op==8||op==32){
        // Compare old e12d upper carry-select with N2 for ADD/ADC/SBC.
        unsigned c0=(a>>16)+((b>>16)^(sub?255:0));
        unsigned raw=c0+(carr[4]^unsigned(sub));
        assert((raw&255)==(result>>16));
        assert(((raw>>8)^unsigned(sub))==c24);
        assert(!(result)==(!(old|(raw&255)<<16)));
        bool a23=a>>23,b23=b>>23,r23=result>>23;
        bool old24=((a23^b23)==sub)&&(a23^bool((raw>>7)&1));
        bool new24=((a23^b23)==sub)&&(a23^r23);
        assert(old24==new24);
    }
    ++count;
}
int main(){
    // All 8-bit operand pairs, all 64 math-control bit patterns, both
    // input carries. Vary upper lanes and other control bits too.
    for(unsigned op=0;op<64;op++)
      for(unsigned a=0;a<256;a++)for(unsigned b=0;b<256;b++)
       for(unsigned c=0;c<2;c++)
        check((a*0xabab01u)&0xffffff,(b*0x123401u)&0xffffff,op,c,(a^b)&1,(a>>1)&1,(b>>1)&1);
    printf("%llu exhaustive byte/control cases PASS\n",(unsigned long long)count);
    std::array<uint32_t,23> bd={0,1,7,8,15,16,127,128,255,256,0x7ff,0x800,0xfff,0x1000,0x7fff,0x8000,0xfffe,0xffff,0x10000,0x7fffff,0x800000,0xfffffe,0xffffff};
    uint64_t start=count;
    for(auto a:bd)for(auto b:bd)for(unsigned op=0;op<64;op++)
     for(unsigned c=0;c<2;c++)for(unsigned f=0;f<8;f++)
      check(a,b,op,c,f&1,(f>>1)&1,(f>>2)&1);
    printf("%llu directed boundary/flag cases PASS\n",(unsigned long long)(count-start));
    std::mt19937 rng(0x0502); start=count;
    for(unsigned i=0;i<1000000;i++)check(rng()&0xffffff,rng()&0xffffff,rng()&63,rng()&1,rng()&1,rng()&1,rng()&1);
    printf("%llu random native arithmetic cases PASS\n",(unsigned long long)(count-start));
    // Full 24-bit sweep: regular register INC/DEC and independent early block
    // address bank on the exact microcode-produced A=+1/-1, B=rr operands.
    for(uint32_t v=0;v<=0xffffff;v++)for(unsigned dec=0;dec<2;dec++){
        uint32_t a=dec?0xffffff:1;
        uint32_t sum=((a*2+1)+(v*2))>>1;
        uint32_t result=sum&0xffffff;
        assert(result==((v+a)&0xffffff));
        unsigned wrap=dec?(v&65535)==0:(v&65535)==65535;
        unsigned bank=((v>>16)+(wrap?(dec?255:1):0))&255;
        assert(bank==(result>>16));
        unsigned c0=(v>>16)+(dec?255:0);
        unsigned legacy_bank=(c0+(wrap^dec))&255;
        assert(bank==legacy_bank);
    }
    puts("33554432 full native INC/DEC + block-address boundary cases PASS");
}
