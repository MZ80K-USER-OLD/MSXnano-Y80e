v0.3.3 SETUP高速化（v0.3.2への差分）
対象: Tang Nano 20K / MSXNano normal
適用: fpga/Y80e/y80e_msx_wrapper.v のみ上書き。top.v は v0.3.2 のまま。
メモリ読み出しのみ setup_age>=8 で CE を待たず開始。カウンタの非ブロッキング代入により update_addr アサートから実際のストローブ開始まで9周期（約166.7ns）。
108MHz demux は IDLE から LATCH に入りカウンタ9で FINISH1 に移行。通常のクロック関係では約10周期以内で完了する設計。実測・STAによる保証ではない。
早期開始時は最初の clk_enable を従来の SETUP 用とみなし、通常の ACCESS 終了には使わない。明示的な SDRAM_READ_READY と WAIT_n による終了は維持。
書き込み、I/O、割り込み応答、GAP、SDRAMリフレッシュは変更なし。
注意: 外部スロット、Flash、BSRAM の読み出し開始位相も変わる。互換性は未検証。Gowinビルド、RTLシミュレーション、実機検証は未実施。
検証: BIOS/MSX-DOS/SofaRun/スペースマンボウ、外部カートリッジ、Flash、連続読み出し、タイミングレポート。異常時はv0.3.2のwrapperへ戻す。
