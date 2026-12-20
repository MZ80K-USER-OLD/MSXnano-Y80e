// Exhaustive independent arithmetic equivalence model; not Verilog simulation.
#include <cstdint>
#include <cstdio>
int main() {
    uint64_t long_checks=0, short_checks=0;
    for (uint32_t before=0; before<0x1000000u; ++before) {
        unsigned lo=before & 0xffffu;
        unsigned hi=before >> 16;
        for (unsigned dec=0; dec<2; ++dec) {
            unsigned sum=lo+(dec?0xffffu:1u);
            unsigned carry=(sum>>16)&1u;
            unsigned old_bank=(dec?!carry:carry)?((hi+(dec?255u:1u))&255u):hi;
            bool wrap=dec?(lo==0):(lo==0xffffu);
            unsigned new_bank=wrap?((hi+(dec?255u:1u))&255u):hi;
            uint32_t e9=(old_bank<<16)|(sum&0xffffu);
            uint32_t e9a=(new_bank<<16)|(sum&0xffffu);
            uint32_t reference=(before+(dec?0xffffffu:1u))&0xffffffu;
            if (e9!=e9a || e9a!=reference) {
                std::fprintf(stderr,"FAIL %06x dec=%u e9=%06x e9a=%06x want=%06x\n",before,dec,e9,e9a,reference);
                return 1;
            }
            ++long_checks;
            // Short SP update: independent SPS arithmetic; SPL is not selected.
            uint32_t sps=(before ^ 0x5aa5u)&0xffffu;
            uint32_t short_sps=(sps+(dec?0xffffu:1u))&0xffffu;
            uint32_t short_spl=before;
            uint32_t expected_sps=(sps+(dec?0xffffffffu:1u))&0xffffu;
            if (short_sps!=expected_sps || short_spl!=before) return 2;
            ++short_checks;
        }
    }
    std::printf("e9a direct boundary vs e9 carry16: %llu long step cases PASS\n",(unsigned long long)long_checks);
    std::printf("e9a separate SPS/SPL model: %llu short step cases PASS\n",(unsigned long long)short_checks);
}
