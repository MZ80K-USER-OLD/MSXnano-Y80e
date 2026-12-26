#!/usr/bin/env python3
"""N7 source integrity check; no RTL concatenation or simulation."""
from pathlib import Path
import hashlib
import re
root=Path(__file__).resolve().parents[1]
expected = {
    'fpga/Y80e_ADL/core_src/alu_log.v': '86202980c90f3d55fef79fa27b7b60760be6cbb3e361c60d6a85385e8304f811',
    'fpga/Y80e_ADL/core_src/alu_math.v': '8f7627391c366bbd24768bc3813d7f1290a0aeb03dcd33d3794c0e1e33be80b5',
    'fpga/Y80e_ADL/core_src/alu_shft.v': '4e725afdd6311fccbe8734310aa1c1c33b7e968b9efbdb63a4e97256d57d45e6',
    'fpga/Y80e_ADL/core_src/aluamux.v': 'ccdf2ada9602c31cbb3d992ca79a8768e5077c976ca0ca0af3843e94310a65b0',
    'fpga/Y80e_ADL/core_src/alubmux.v': '653284bcc41bae3f6fece457af25127dabe180c6edf0ebd279ff7be75d9ed433',
    'fpga/Y80e_ADL/core_src/aluout.v': '878a64db049fcf80cd2244f38b413ea8083ffad5de3016ca30bf33c05dde1414',
    'fpga/Y80e_ADL/core_src/control.v': '4497b1236aea908e42d182c2f2b8d452854cdb4398d58a877eb55976ac4a12bc',
    'fpga/Y80e_ADL/core_src/datapath.v': '08789589c46b3f299c80ff076650ddae9e161ef51d0cb41f919811adb2df6efb',
    'fpga/Y80e_ADL/core_src/defines.v': '249bbabad7e75781813fb2814696a190e0572123e73fca9ada5e975bb1310c63',
    'fpga/Y80e_ADL/core_src/extint.v': '05f3639c101f7215298cbb2848b99da8bbc1cd3ef804f585d887b0f4b6ab2902',
    'fpga/Y80e_ADL/core_src/hierarchy.v': '3910c0e5834c12e5d24a3c850c4e9c9930a6f5d4e772fa5d805acd38e5789dab',
    'fpga/Y80e_ADL/core_src/machine.v': 'c65641388023ac59571a6be94359e467592d8d58dd88462070d6cd6f9810f8af',
    'fpga/Y80e_ADL/core_src/version.v': '8529b6f907caefe5d75c71d35e9603c955761b74f055692fc936baf07c389dea',
    'fpga/Y80e_ADL/core_src/y80_top.v': 'ed7b9a54faeeed213ed162d05ae355f917b65e9ca0c3a91c40871a698b558857',
    'fpga/Y80e_ADL/y80e_core.v': '1509b70845a6e83d11262b9cbed06c92af65a356ab0f346a573212af276cb92a',
}
for name, digest in expected.items():
    actual=hashlib.sha256((root/name).read_bytes()).hexdigest()
    assert actual==digest, (name, actual, digest)
cpu=root/'fpga/Y80e_ADL'
entry=(cpu/'y80e_core.v').read_text()
assert re.findall(r'^\s*`include\s+"([^"]+)"',entry,re.M)==['version.v','hierarchy.v']
dp=(cpu/'core_src/datapath.v').read_text()
assert 'assign addr_sum = adda_full + addr_b_operand;' in dp
assert 'addr_disp_sum' not in dp
assert 'wire pc_low_wrap_inc = &pc_reg[15:0];' in dp
assert 'index_native_addr ? addr_sum[23:16]' in dp
assert 'block_native_addr ? addr_sum[23:16]' in dp
print('PASS: exact N7 split RTL source hashes, native address adder and retained N6 PC carry')
print('NOTE: static source check only; run the optional RTL monitor separately.')
