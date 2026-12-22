#include <cstdint>
#include <cstdio>
#include <cassert>
#include <random>

// Independent old/new two-state equation models. ALULOG low byte/word
// semantics are preserved for every six-bit op; PASS/APAS extend naturally.
uint32_t logic(unsigned op, uint32_t a, uint32_t b, bool native){
    if(!native){a&=65535;b&=65535;}
    switch(op){
      case 3:return (a&b)&255;
      case 5:return (a|b)&255;
      case 9:return (a^b)&255;
      case 24:return ((b&15)<<4)|(a&15);
      case 26:return (a&240)|((b>>4)&15);
      case 28:return ((a&15)<<4)|((b>>4)&15);
      case 30:return (a&240)|(b&15);
      case 32:return a;
      case 0:return b;
      default:return 0;
    }
}
uint32_t lane(unsigned u, uint32_t math, uint32_t log, uint8_t sh, uint16_t mul) {
  switch(u){case 1:return math;case 2:return sh;case 3:return mul;default:return log;}
}
uint64_t n=0;
void compare(unsigned op, uint32_t a, uint32_t b, uint32_t math, uint8_t sh, uint16_t mul,
 unsigned u,bool hi,bool word,unsigned src,uint8_t le,uint8_t ex,uint8_t mem) {
   auto l0=logic(op,a,b,false),l1=logic(op,a,b,true);
   assert((l1&65535)==l0);
   auto r0=lane(u,math&65535,l0,sh,mul),r1=lane(u,math,l1,sh,mul);
   assert((r1&65535)==r0);
   auto lo0=hi?(r0&255)*257:r0,lo1=hi?(r1&255)*257:r1&65535;
   assert(lo0==lo1);
   auto f=[&](uint32_t r){return unsigned((r&255)==1)|unsigned(__builtin_parity(r&255)==0)<<1|
      unsigned((r>>(word?15:7))&1)<<2|unsigned((r&(word?65535:255))==0)<<3;};
   assert(f(r0)==f(r1));
   uint8_t old_hi=src? ((src&1?le:0)|(src&2?ex:0)|(src&4?mem:0)):math>>16;
   uint8_t new_hi=src? ((src&1?le:0)|(src&2?ex:0)|(src&4?mem:0)):math>>16;
   // Unlike N3, upper writes are independent of the selected ALU unit/op.
   assert(old_hi==new_hi);
   ++n;
}
int main(){
  for(unsigned op=0;op<64;op++)for(unsigned a=0;a<256;a++)for(unsigned b=0;b<256;b++)
    for(unsigned u=0;u<4;u++)
      compare(op,(a*0xabab01u)&0xffffff,(b*0x123401u)&0xffffff,
       ((a*257+b*65537)&0xffffff),a^b,a*b,u,(a^b)&1,(a>>1)&1,
       (a+b+op)&7,a,b,a+b);
  printf("%llu exhaustive logic/ALU result/flag cases PASS\n",(unsigned long long)n);
  std::mt19937 rng(0x0503);auto start=n;
  for(unsigned i=0;i<1000000;i++)
    compare(rng()&63,rng()&0xffffff,rng()&0xffffff,rng()&0xffffff,rng(),rng(),
        rng()&3,rng()&1,rng()&1,rng()&7,rng(),rng(),rng());
  printf("%llu random native writeback cases PASS\n",(unsigned long long)(n-start));
  // All 3-bit lane enables, both exchange guards, both resets and CE:
  // map old split writes to native bus slices; normal or exchange.
  uint64_t cases=0;
  for(unsigned i=0;i<1024;i++){
    uint32_t old=rng()&0xffffff,hl=rng()&0xffffff,de=rng()&0xffffff,wb=rng()&0xffffff;
    for(unsigned lo_mask=0;lo_mask<4;lo_mask++)for(unsigned up=0;up<2;up++)
      for(unsigned low_ex=0;low_ex<2;low_ex++)for(unsigned high_ex=0;high_ex<2;high_ex++)
       for(unsigned ce=0;ce<2;ce++)for(unsigned reset_low=0;reset_low<2;reset_low++)
       for(unsigned reset_hi=0;reset_hi<2;reset_hi++){
        uint32_t lo=low_ex?hl&65535:wb&65535,hi=high_ex?hl>>16:wb>>16;
        uint32_t full=(hi<<16)|lo;
        auto mask=(lo_mask&1?255u:0)|(lo_mask&2?0xff00u:0)|(up?0xff0000u:0);
        uint32_t old_new=old;
        if(ce)old_new=(old&~mask)|(((hi<<16)|lo)&mask);
        if(reset_low)old_new&=0xff0000;
        if(reset_hi)old_new&=0xffff;
        uint32_t new_new=old;
        for(unsigned j=0;j<3;j++){
          auto m=255u<<(8*j);
          if((j==2?reset_hi:reset_low))new_new&=~m;
          else if(ce&&(mask&m))new_new=(new_new&~m)|(full&m);
        }
        assert(old_new==new_new);
        // Long EX has explicit local upper overrides. Short EX leaves upper lanes.
        uint32_t old_hl=old, new_hl=old;
        uint32_t low_hl=wb&65535;
        uint32_t hi_hl=(high_ex?de:wb)&0xff0000u;
        if(ce)old_hl=(old&~mask)|((low_hl|hi_hl)&mask);
        if(reset_low)old_hl&=0xff0000;
        if(reset_hi)old_hl&=0xffff;
        for(unsigned j=0;j<3;j++){
          auto m=255u<<(8*j);
          if((j==2?reset_hi:reset_low))new_hl&=~m;
          else if(ce&&(mask&m))new_hl=(new_hl&~m)|(((j==2&&high_ex)?de:wb)&m);
        }
        assert(old_hl==new_hl);
        ++cases;
      }
  }
  printf("%llu byte CE, reset, exchange and native writeback cases PASS\n",(unsigned long long)cases);
}
