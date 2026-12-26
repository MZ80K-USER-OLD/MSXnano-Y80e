#!/usr/bin/env python3
"""N7b static integrity and instruction-class disjointness check."""
from pathlib import Path
import hashlib, re, itertools
root=Path(__file__).resolve().parents[1]
expected={
    'fpga/Y80e_ADL/core_src/alu_log.v': '86202980c90f3d55fef79fa27b7b60760be6cbb3e361c60d6a85385e8304f811',
    'fpga/Y80e_ADL/core_src/alu_math.v': '8f7627391c366bbd24768bc3813d7f1290a0aeb03dcd33d3794c0e1e33be80b5',
    'fpga/Y80e_ADL/core_src/alu_shft.v': '4e725afdd6311fccbe8734310aa1c1c33b7e968b9efbdb63a4e97256d57d45e6',
    'fpga/Y80e_ADL/core_src/aluamux.v': 'ccdf2ada9602c31cbb3d992ca79a8768e5077c976ca0ca0af3843e94310a65b0',
    'fpga/Y80e_ADL/core_src/alubmux.v': '653284bcc41bae3f6fece457af25127dabe180c6edf0ebd279ff7be75d9ed433',
    'fpga/Y80e_ADL/core_src/aluout.v': '878a64db049fcf80cd2244f38b413ea8083ffad5de3016ca30bf33c05dde1414',
    'fpga/Y80e_ADL/core_src/control.v': '4497b1236aea908e42d182c2f2b8d452854cdb4398d58a877eb55976ac4a12bc',
    'fpga/Y80e_ADL/core_src/datapath.v': 'e69c285a14928617d98fc735d8d666d66b4813fb4b13cc41f89ff2cee1fd0961',
    'fpga/Y80e_ADL/core_src/defines.v': '249bbabad7e75781813fb2814696a190e0572123e73fca9ada5e975bb1310c63',
    'fpga/Y80e_ADL/core_src/extint.v': '05f3639c101f7215298cbb2848b99da8bbc1cd3ef804f585d887b0f4b6ab2902',
    'fpga/Y80e_ADL/core_src/hierarchy.v': '3910c0e5834c12e5d24a3c850c4e9c9930a6f5d4e772fa5d805acd38e5789dab',
    'fpga/Y80e_ADL/core_src/machine.v': 'c65641388023ac59571a6be94359e467592d8d58dd88462070d6cd6f9810f8af',
    'fpga/Y80e_ADL/core_src/version.v': '8529b6f907caefe5d75c71d35e9603c955761b74f055692fc936baf07c389dea',
    'fpga/Y80e_ADL/core_src/y80_top.v': 'ed7b9a54faeeed213ed162d05ae355f917b65e9ca0c3a91c40871a698b558857',
    'fpga/Y80e_ADL/y80e_core.v': '1509b70845a6e83d11262b9cbed06c92af65a356ab0f346a573212af276cb92a',
}
for name,digest in expected.items():
    assert hashlib.sha256((root/name).read_bytes()).hexdigest()==digest, name
cpu=root/'fpga/Y80e_ADL'
dp=(cpu/'core_src/datapath.v').read_text()
for old in ('block_addr_step','block_step_bank','index_adjusted','index_addr_upper'):
    assert old not in dp, old
assert dp.count("addr_bank_base + (addr_bank_dec ? 8'hff : 8'h01)")==1
assert 'assign addr_sum = adda_full + addr_b_operand;' in dp
assert 'wire pc_low_wrap_inc = &pc_reg[15:0];' in dp
assert re.findall(r'^\s*`include\s+"([^"]+)"',(cpu/'y80e_core.v').read_text(),re.M)==['version.v','hierarchy.v']
# Verify registered opcode predicates, reset and same-edge update.
for fragment in (
    "op_lea <= ((data_in & 8'hce) == 8'h02 || data_in == 8'h54 || data_in == 8'h55);",
    "op_pea <= (data_in == 8'h65 || data_in == 8'h66);",
    "op_block <= ((data_in & 8'he6) == 8'ha0);",
    'wire block24 = native_ctrl && page_reg == `ED_PAGE && op_block;',
    'wire lea24 = native_ctrl && page_reg == `ED_PAGE && op_lea;',
    'wire pea24 = native_ctrl && page_reg == `ED_PAGE && op_pea;',
    'wire upper_src_lea = lea24;',
    'wire ind_rr_index = page_reg == `DD_PAGE || page_reg == `FD_PAGE;',
    'wire index_page = (page_reg == `DD_PAGE || page_reg == `FD_PAGE);',
    'wire index_cb_page = (page_reg == `DDCB_PG || page_reg == `FDCB_PG);',
    'wire block_addr24 = block24 && addsel_reg[`AD_ALU] &&',
    'assign bank_take[bank_i] = bank_req[bank_i] && !(|bank_req[14:bank_i+1]);',
):
    assert fragment in dp, fragment
inst_block=dp.split('/* instruction and page registers',1)[1].split('/* alu control pipeline registers',1)[0]
assert 'end else if (cpu_ce && ld_inst) begin' in inst_block
for op in ('op_lea','op_pea','op_block'):
    assert len(re.findall(r'\b'+op+r'\s*<=',dp))==2
    assert op+" <= 1'b0;" in inst_block
    assert len(re.findall(r'\b'+op+r'\s*<=',inst_block))==2
defines=(cpu/'core_src/defines.v').read_text()
pages={k: int(v,2) for k,v in re.findall(r"`define\s+(ED_PAGE|DD_PAGE|FD_PAGE|DDCB_PG|FDCB_PG)\s+4'b([01]{4})",defines)}
assert len(pages)==5 and len(set(pages.values()))==5
idx_pages=set(pages.values())-{pages['ED_PAGE']}
# Overapproximate all state, WAIT, native/data-long and transaction guards
# by independent enable bits. Class mutual exclusion must hold even then.
cases=0
for page,op,native,data_long,enable_index,enable_ind,enable_block in itertools.product(range(16),range(256),*([range(2)]*5)):
    block=bool(native and page==pages['ED_PAGE'] and (op&0xe6)==0xa0)
    lea=bool(native and page==pages['ED_PAGE'] and ((op&0xce)==2 or op in (0x54,0x55)))
    pea=bool(native and page==pages['ED_PAGE'] and op in (0x65,0x66))
    indexed=bool(data_long and page in idx_pages and enable_index)
    ind_rr_index=bool(native and page in (pages['DD_PAGE'],pages['FD_PAGE']) and enable_ind)
    take_block=block and enable_block
    assert not (block and (indexed or ind_rr_index or lea or pea))
    assert not take_block or block
    cases+=1
print('PASS: N7b exact split RTL hashes, native 24-bit adder unchanged, one fallback adder')
print(f'PASS: instruction class exclusion for all page/opcode/mode/guard combinations: {cases:,} cases')
print('NOTE: binary static check, not RTL simulation or timing proof.')
