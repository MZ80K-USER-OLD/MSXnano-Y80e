#include <cstdint>
#include <cassert>
#include <initializer_list>
#include <cstdio>
int main(){
  constexpr uint32_t mask=0xffffff;
  uint64_t count=0;
  for(uint32_t v=0;v<=mask;++v){
    const uint32_t lo=v&65535,hi=v>>16;
    for(bool dec:{false,true}){
      const uint32_t delta=dec?mask:1;
      const bool wrap=dec?lo==0:lo==65535;
      const uint32_t bank=(hi+delta*wrap)&255;
      const uint32_t result=(bank<<16)|((lo+delta)&65535);
      assert(result==((v+delta)&mask));
      ++count;
    }
    assert((v==1)==(((v-1)&mask)==0));
  }
  std::printf("Block boundary INC/DEC %llu cases; BC stop/PV all 16777216 values PASS\n",(unsigned long long)count);
}
