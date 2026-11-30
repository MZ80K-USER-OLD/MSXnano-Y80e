MSXnano Y80e 16bit v0.2 (SDRAM experimental)
元の msxnano-vdp.zip または v0.1 normal版へ上書き。
Gowin: fpga/MSXNano_normal/MSXNanoTang20K_normal.gprj
変更: fpga/src/memory.v, fpga/top.v。v0.1のY80e RTLとnormal gprj、SDC修正も同梱。
INDEPENDENT_CPU=1: 108MHz 400クロックでrefresh要求、従来のrefreshスロットで発行。
CPUアクセスは54MHzから108MHzへトグル要求、実際のCPUスロット終端でack、54MHzへ同期。
初期化完了(RstSeq>=24)まで要求を保留。cpu_dinの登録後にWAIT解除。
G80A選択時は旧refresh/固定アクセス方式。DQ読み出しは両モードでIO_sdram_dqへ変更。
注意: 400は暫定値。搭載SDRAMのtREFI/tRFC等の仕様、VDP位相、CDC、合成、実機は未検証。
HDLシミュレータなし。静的差分確認のみ。黒画面解消は保証しない。
GAO候補: mem1.refresh_count, mem1.SdrSta, mem1.ff_sdr_seq, mem1.request_toggle,
mem1.ack_toggle, mem1.slot_cpu, mem1.RamDbi, mapper_req, mapper_done,
megaram_req, megaram_done, cpu_memory_wait_n, cpu_din, bus_addr, bus_rd_n, bus_wr_n.
