# v0.3.1 GAP高速化試験版
対象: Tang Nano 20K / v0.3.0 実機動作確認版
適用: fpga/Y80e/y80e_msx_wrapper.v を上書きし、既存の MSXNanoTang20K_normal.gprj でビルド。
変更: メモリアクセス後の GAP を54MHzの4周期（約74ns）に短縮。次のSTEPはその次のクロック。I/O・割り込み応答は従来のclk_enable待ちを維持。SETUP、ACCESS、SDRAM、リフレッシュ、top.vは変更なし。
根拠: mapper_req は54MHz登録信号、memory.v のsdram_seq=4は両要求解除を待つ。4周期はこれらの解除を見込んだ暫定値で、全周辺回路の保証値ではない。
検証: ソース差分とZIP整合性のみ。Gowin、RTLシミュレーション、実機未検証。MSX/MSX-DOS/SofaRun/スペースマンボウ、連続メモリ読み書き、長時間動作を確認。異常時はv0.3.0のwrapperに戻す。
