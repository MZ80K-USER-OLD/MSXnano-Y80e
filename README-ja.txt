v0.5.0n12 — 3ファイル整合セット (EX3990対策)
fpga/Y80e_ADL/core_src/以下の3ファイルを一括上書きしてください。
datapath.v: N12 (既配布のJP修正と同一)
extint.v, y80_top.v: N11eと同一 (I/O比較実験のポートは含まない)
N11e1/e2のポートio_addr_reg_inが残った状態を解消します。
命令機能・SDC・Gowin設定・COMは変更しません。RUN12.BATで検証してください。
静的な名付きポート照合を実施済み。Gowinビルド・実機は未確認。
