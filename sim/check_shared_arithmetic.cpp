#include <cstdint>
#include <cstdio>
#include <cassert>
int main() {
    // Every 24-bit register value, both directions. Reconstruct the
    // unchanged low ALU result and select the common high candidates.
    for (uint32_t v=0;v<0x1000000u;++v) {
        uint32_t lo=v&65535, hi=v>>16;
        for (unsigned dec=0;dec<2;++dec) {
            uint32_t raw=lo+(dec?65535:1);
            unsigned carry=raw>>16, wrap=dec?lo==0:lo==65535;
            unsigned c0=hi+(dec?255:0), c1=c0+1;
            unsigned new_hi=(carry?c1:c0)&255;
            unsigned block_hi=((wrap^dec)?c1:c0)&255;
            unsigned old_hi=(hi+((carry^dec)?(dec?255:1):0))&255;
            uint32_t ref=(v+(dec?0xffffff:1))&0xffffff;
            assert(new_hi==old_hi && block_hi==old_hi);
            assert(((new_hi<<16)|(raw&65535))==ref);
        }
    }
    puts("33554432 full 24-bit INC/DEC and block step cases PASS");
}
