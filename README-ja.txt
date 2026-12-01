MSXnano Y80e v0.3.2 — SDRAM read ACCESS acceleration
対象: Tang Nano 20K / MSXNanoTang20K_normal.gprj
基準: v0.3.1 wrapper + v0.2.2 top.v + v0.2 memory/core
適用: fpga/ 以下の2ファイルを既存のv0.3.1ツリーへ上書き。
変更: Mapper/MegaRAMの読み出しで、現行要求・done・登録済みdata_ready・WAIT_nを確認した場合のみ54MHzでACCESS終了。通常のclk_enable経路は維持。I/O、割り込み、書き込み、その他メモリは従来経路。G80Aへのポート追加なし。
SDRAMの完了通知とcpu_dinの登録段は変更なし。GAP 4周期、SETUP 8カウント、REFRESH_CYCLES=400を維持。
注意: 実機・Gowin・RTLシミュレーション未検証。周辺回路の読み出しストローブ幅への影響、連続アクセス、データ整合性、タイミングを確認すること。速度改善は未測定。
ロールバック: v0.3.1 wrapperとv0.2.2 top.vを両方復元。
