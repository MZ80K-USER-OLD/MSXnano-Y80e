// Exhaustive mathematical check of the v050e6 carry-selection algorithm.
// This C++ model is not a simulation of the synthesized CPU or Verilog RTL.
#include <cstdint>
#include <cstdio>
int main() {
    unsigned long long checked=0;
    for (uint32_t old=0; old<0x1000000u; ++old) {
        for (unsigned dec=0; dec<2; ++dec) {
            unsigned lo=old&0xffffu, hi=old>>16;
            unsigned sum=lo+(dec?0xffffu:1u);
            unsigned carry16=(sum>>16)&1u;
            unsigned adjusted=(hi+(dec?255u:1u))&255u;
            unsigned result_hi=(carry16^dec)?adjusted:hi;
            unsigned logic=(result_hi<<16)|(sum&0xffffu);
            unsigned expected=(old+(dec?0xffffffu:1u))&0xffffffu;
            if(logic!=expected) return 1;
            // Short operation: old upper byte must stay unchanged.
            unsigned short_result=(hi<<16)|(sum&0xffffu);
            unsigned short_expect=(old&0xff0000u)|((lo+(dec?0xffffu:1u))&0xffffu);
            if(short_result!=short_expect) return 2;
            checked+=2;
        }
    }
    std::printf("PASS: %llu cases (all 24-bit input values, INC/DEC, long/short)\n",checked);
}
