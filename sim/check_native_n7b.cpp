// Binary arithmetic and mux equivalence, not RTL simulation.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
static uint8_t old_bank(unsigned base, unsigned sum, bool dec, bool wrap, bool native) {
    unsigned adjusted = (base + (dec ? 255 : 1)) & 255;
    return native ? sum : wrap ? adjusted : base;
}
static void check(bool b) { if (!b) { std::puts("FAIL"); std::exit(1); } }
int main() {
    uint64_t count=0, merge_count=0;
    // Exhaust the selected candidate: 256 bases, 256 sums, both directions,
    // both carry/boundary choices, both old native choices and both classes.
    // The unselected inputs are independently varied and cannot affect output.
    for(unsigned base=0; base<256; ++base)
      for(unsigned sum=0; sum<256; ++sum)
        for(unsigned dec=0; dec<2; ++dec)
          for(unsigned wrap=0; wrap<2; ++wrap)
            for(unsigned native=0; native<2; ++native)
              for(unsigned block=0; block<2; ++block) {
                unsigned other=(base^sum^0x5a)&255;
                unsigned ib=block?other:base, bb=block?base:other;
                bool id=block?!dec:dec, bd=block?dec:!dec;
                bool iw=block?!wrap:wrap, bw=block?wrap:!wrap;
                bool in=block?!native:native, bn=block?native:!native;
                uint8_t index_old=old_bank(ib,sum,id,iw,in);
                uint8_t block_old=old_bank(bb,sum,bd,bw,bn);
                unsigned b=block?bb:ib;
                bool d=block?bd:id,w=block?bw:iw,n=block?bn:in;
                uint8_t shared=n?sum:w?(b+(d?255:1))&255:b;
                check(shared==(block?block_old:index_old));
                ++count;
                // Existing priority masks guarantee an active block take
                // belongs to block24, and index takes to the opposite class.
                // Test absent bank selection, either index consumer, both
                // index consumers (overapproximation), or block consumer.
                for(unsigned mask=0;mask<4;++mask) {
                  bool take_block=block&&(mask&1);
                  bool take_index_1=!block&&(mask&1);
                  bool take_index_2=!block&&(mask&2);
                  uint8_t old=(take_block?block_old:0)|
                       ((take_index_1||take_index_2)?index_old:0);
                  uint8_t now=(take_block||take_index_1||take_index_2)?shared:0;
                  check(old==now);
                  ++merge_count;
                }
              }
    std::printf("PASS: selected fallback/native bank equivalence: %llu cases\n",(unsigned long long)count);
    std::printf("PASS: merged bank masks vs two N7 results: %llu cases\n",(unsigned long long)merge_count);
}
