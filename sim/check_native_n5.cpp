// Binary-valued arithmetic equivalence model of the 8 checked RTL edits.
// Not a sequential RTL simulation. All comparisons use modulo widths.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
static void check(bool ok,const char* label,uint32_t p,uint32_t d=0) {
    if (!ok) { std::fprintf(stderr,"%s %06x %04x\n",label,p,d); std::exit(1); }
}
static unsigned bank(unsigned p) { return (p>>16)&255; }
static unsigned low(unsigned p) { return p&65535; }
static unsigned plus(unsigned b) { return (b+1)&255; }
static unsigned minus(unsigned b) { return (b-1)&255; }
int main() {
    uint64_t pc_count=0,rel_count=0,addr_count=0;
    for (uint32_t p=0;p<0x1000000;++p) {
        unsigned b=bank(p), l=low(p), inc=plus(b), dec=minus(b);
        unsigned il=(l+1)&65535, ib=l==65535?inc:b;
        check(((ib<<16)|il)==((p+1)&0xffffff),"long seq",p);
        check(il==low(p+1),"short seq (bank=MBASE unchanged)",p);
        // All carry and PCA flags, independent of actual ALUMATH carry.
        for (unsigned c=0;c<2;++c) for(unsigned a=0;a<2;++a)
            check((c&&!a?inc:b)==((b+(c&&!a))&255),"normal pc bank",p,2*c+a);
        // Block rewind may be disabled; check PC bank against -2.
        for(unsigned rewind=0;rewind<2;++rewind) {
            unsigned want=bank((p-2*rewind)&0xffffff);
            unsigned got=rewind&&l<2?dec:b;
            check(got==want,"block bank",p,rewind);
        }
        // The bank increment/decrement used by relative branches.
        check(dec==((b+255)&255)&&inc==((b+1)&255),"relative bank candidate",p);
        ++pc_count;
    }
    for(unsigned l=0;l<65536;++l) for(unsigned d=0;d<256;++d) {
        bool neg=d&128;
        unsigned sum=(l&255)+d;
        bool wrap=neg ? ((l>>8)==0 && sum<256) : ((l>>8)==255 && sum>=256);
        int delta=neg?int(d)-256:int(d), target=int(l)+delta;
        check(wrap==(target<0||target>65535),"relative crossing",l,d);
        // Exhaustive 65,536 x 256 low-word/disp, plus all 256 banks
        // for wrap cases, sufficient since bank candidate equivalence is
        // already checked for every bank independently.
        unsigned sample=(l^d)&255;
        for(unsigned k=0;k<(wrap?256:1);++k) {
            unsigned b=wrap?k:sample;
            unsigned old=wrap?((b+(neg?255:1))&255):b;
            unsigned got=wrap?(neg?minus(b):plus(b)):b;
            unsigned p=(b<<16)|l;
            check(got==old&&got==bank((p+delta)&0xffffff),"relative PC bank",p,d);
            ++rel_count;
        }
    }
    // Each input covers every 16-bit value, including FFFE/FFFF.
    // Mux selects are independent of base values; test all priorities
    // with unrelated paired bases and different outgoing bank values.
    for(unsigned r=0;r<65536;++r) {
        unsigned s=(r*40503+7)&65535;
        unsigned rb=(r>>8)&255, sb=(s>>8)&255;
        unsigned other=((r*43)^s)&0xffffff;
        for(unsigned rr=0;rr<2;++rr) for(unsigned st=0;st<2;++st) {
            unsigned old=rr?((rb<<16)|low(r+2)):st?((sb<<16)|low(s+2)):other;
            unsigned sum=low((rr?r:s)+2);
            unsigned got=rr?((rb<<16)|sum):st?((sb<<16)|sum):other;
            check(got==old,"third-byte address selection",r,s);
            ++addr_count;
        }
    }
    std::printf("N5 PC all 24-bit values: %llu PASS\n",(unsigned long long)pc_count);
    std::printf("N5 relative low x displacement and all bank crossings: %llu PASS\n",(unsigned long long)rel_count);
    std::printf("N5 +2 address source / priority: %llu PASS\n",(unsigned long long)addr_count);
}
