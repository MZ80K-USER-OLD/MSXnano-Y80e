// N7 arithmetic equivalence model: no RTL simulation.
// The new Address ALU uses 24-bit modulo arithmetic, with signed
// extension before its single sum; the legacy output low word is retained.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
static const uint32_t MASK=0xffffff;
static void chk(bool ok,const char* msg,uint32_t a,uint32_t b){
    if(!ok){std::fprintf(stderr,"FAIL %s A=%06x B=%06x\n",msg,a,b);std::exit(1);}
}
static uint32_t sx8(uint32_t b){return (b&128)?(0xffff00u|(b&255)):(b&255);}
static uint32_t sum24(uint32_t a,uint32_t b,bool ads){return (a+(ads?sx8(b):b))&MASK;}
static bool c8(uint32_t a,uint32_t b,bool ads){
    uint32_t bsel=ads?sx8(b):b;
    return ((sum24(a,b,ads)^a^bsel)>>8)&1;
}
int main(){
    uint64_t disp_count=0, bank_count=0, block_count=0, random_count=0;
    for(uint32_t lo=0;lo<65536;++lo){
        for(uint32_t d=0;d<256;++d){
            uint32_t ext=sx8(d)&65535;
            uint32_t old17=lo+ext;
            // N6 disp carry XOR sign, expressed independently of N7.
            bool wrap=((old17>>16)&1)^bool(d&128);
            for(unsigned ads=0;ads<2;++ads){
                // In ordinary ADD the high byte can have an arbitrary value.
                uint32_t b=(0xa5u<<8)|d;
                bool carry=c8(lo,b,ads);
                chk(carry==(((lo&255)+d)>255),"carry8 tap",lo,b);
                bool new_wrap=(d&128)?((lo>>8)==0&&!carry):((lo>>8)==255&&carry);
                chk(new_wrap==wrap,"N6 bank boundary vs N7 fallback",lo,d);
                ++disp_count;
            }
            // Check all upper bytes when a bank crossing occurs and one
            // representative byte otherwise. Non-crossings preserve any bank.
            unsigned nb=wrap?256:1;
            for(unsigned k=0;k<nb;++k){
                unsigned bank=wrap?k:((lo^d)&255);
                unsigned a=(bank<<16)|lo;
                unsigned oldbank=(bank+(wrap?((d&128)?255:1):0))&255;
                unsigned want=(oldbank<<16)|(old17&65535);
                chk(sum24(a,d,true)==want,"signed 24bit sum",a,d);
                ++bank_count;
            }
        }
    }
    // All 2^24 BC/DE/HL-style pointer values, both INC and DEC.
    // Selected native block cases have exact A=+1/-1 matching direction.
    for(uint32_t p=0;p<=MASK;++p){
        for(unsigned dec=0;dec<2;++dec){
            uint32_t step=dec?MASK:1;
            bool wrap=dec?((p&65535)==0):((p&65535)==65535);
            uint32_t oldbank=((p>>16)+(wrap?(dec?255:1):0))&255;
            chk((sum24(step,p,false)>>16)==oldbank,"block upper",step,p);
            ++block_count;
        }
    }
    // Check all five output behaviors including PASS/AS pass and AD_ALU8
    // as well as arbitrary 24bit operand values, not just pointer steps.
    uint32_t rng=0x7a80eU;
    auto next=[&](){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng&MASK;};
    for(unsigned k=0;k<1000000;++k){
        uint32_t a=next(),b=next();
        uint32_t al=a&65535, bl=b&65535;
        for(unsigned op=0;op<5;++op){
            // ADD, BADD, ADS, APAS, default/PASS
            uint32_t oldlo=op<2?((al+bl)&65535):op==2?((al+(sx8(bl)&65535))&65535):op==3?al:bl;
            uint32_t full=op<3?sum24(a,b,op==2):op==3?a:b;
            chk((full&65535)==oldlo,"legacy low word",a,b);
            chk((full&255)==(oldlo&255),"legacy ALU8",a,b);
            ++random_count;
        }
    }
    std::printf("PASS: signed displacement / carry8 / fallback %llu cases\n",(unsigned long long)disp_count);
    std::printf("PASS: native signed sum and bank crossing %llu cases\n",(unsigned long long)bank_count);
    std::printf("PASS: all 24-bit pointer +/-1 and old block bank %llu cases\n",(unsigned long long)block_count);
    std::printf("PASS: ADD/BADD/ADS/APAS/PASS and ALU8 low result %llu cases\n",(unsigned long long)random_count);
}
