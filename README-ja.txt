v0.3.8.1 RESET構成ラッチ同期FF化
対象: v0.3.7.1 (top.v は v0.3.2 パッチ以降変更なしという開発履歴に基づく)
変更: ENABLE_CONFIG 内の always_latch を clk_27m 同期FFに変更。bus_reset_n=0 または reset1_n=0 の間だけ構成を取り込む。既存の起動第1段階まで取り込み期間を延長し、PLLロック後のクロックで取り込む機会を確保する。
SDC、CPU、SDRAM、VDPは変更しない。
注意: Git側の top.v に独自変更があれば上書きせず changes.diff を確認して適用する。
検証: 元ファイルとの差分とZIP整合性のみ確認。Gowin合成、STA、実機、短いRESETパルスや解除時のメタステーブル対策は未検証。
確認: TA1132、ex_bus_reset_n のクロック認識、DLN消滅、Setup/Hold、電源投入、手動RESET、Mapper/SD設定変更後RESET、MSX-DOS、SofaRun。
