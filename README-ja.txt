v0.5.0n13c — Register effective ADL widths and flatten stack-width selection

【基準・目的】
N13b（RUN12C3.BAT 58本全PASS、MSX実機動作確認済み）から適用。
N13bをGit Commitまたは比較用保存しておくこと。
N13a: CPU Fmax 55.108MHz、Setup +0.372ns、Logic 14900、CLS 9099、CPU core LUT 4227。
N13b: CPU Fmax 54.249MHz、Setup +0.085ns、Logic 14702 (71%)、
CLS 9150 (89%)、CPU core LUT 3939。CPU同一クロック内Setup/Hold違反なし。
最悪経路はADL FF → 実効幅判定 → SPS/SPL選択 → Address ALU →
上位アドレス選択 → EXTINTのmem_addr_out[19]のCE。
データ遅延18.399ns（セル6.867ns、配線11.300ns、tC2Q 0.232nsを含む）。
N13cはこの経路の先頭の幅判定MUXとスタック選択の直列依存を削る。

【変更内容】
1. data_long/imm_longをprefix_valid ? prefix_width : adl_modeの
   組み合わせ出力から、同一エッジで更新する実効幅FFへ変更する。
   prefix_data_long/prefix_imm_longの2個のFFを置換するので
   RTL上の状態ビット数の増加なし。外部ポート幅・順序不変。
   プリフェクス認識時に命令バイト[3]/[4]をロードし、
   プリフェクス解除時にはそのエッジで更新されるADL値をロード。
   プリフェクスが無効でADLモード変更時は両者をADL新値に同期。
   プリフェクス保持中は幅も保持する。リセットは両方0。
   CPU CE停止・ld_ctrl停止の旧動作を保持する。
   JP/CALL/RET/MADL割り込み/IM0の既存ADL優先順位は不変。
   prefix_valid/prefix_pending/MADLの遷移は旧RTLのまま。
2. SPS/SPL選択（stack_use_long）のネストMUXを並列論理項へ変換。
   mixed pushの優先、CALLのimm_long、RSTのdata_long、
   mix_push_phase[1]、RETのモードバイト／PCU段階を保持する。
   mixed_pushとmixed_retが重なっても従来と等価。
3. 通常ALU/Address ALU分離、24bit加算、キャリー回路、レジスタ
   データ書き戻し、状態遷移、バスシーケンス、クロック、SDC、
   MCP制約、非ADL版、VDP、SDRAM、ラッパーは変更しない。
   追加クロック、WAIT、パイプラインなし。TRAP実装は保留。
   合成での実FF/LUT/CLSやFmax改善はGowinで要確認。

【上書き手順】
N13bから fpga/Y80e_ADL/core_src/datapath.v のみ上書き。
changes.diffは確認用なので適用不要。
Gowin ADL版、従来Include Path、Place Option=0。
SDカードのCOM/BATは更新不要。RUN12C3.BATを1回実行。
58本全PASS・DOSプロンプト復帰、MSXロゴ、MSX-DOS、
SofaRun、Space Manbowを確認する。Z80BENCHは性能測定時のみ。
Implのタイミング・リソース・ネットリストレポート取得。
不具合時は最初のFAILと症状を記録、N13bに戻す。

【検証】
python sim/check_native_n13c.py <N13b-root> <N13c-root>
旧/新RTLの式・ガードに対応させた独立Boolean遷移モデル：
- ADL更新優先順位 4096組合せ
- 実効幅更新 327680組合せ、32状態を5種類に分類
- SPS/SPL選択 512組合せ（push/ret重複も含む）
- リセット、CE/ld_ctrl停止、プリフェクス・ADL同時更新
- 他の全RTL、既存COM/BAT同一、RUN12C3.BAT 58本
全項目PASS。これはRTLコンパイル/シミュレーションではない。
GowinとVerilogシミュレータがないため合成、配置配線、実機は未実施。
過去版のsim/check_native_n11d1.py等の構文固定アサートは旧構造を
対象にしておりN13cの新構造確認には本スクリプトを使用する。

【残工程（結果により調整）】
N13c: 実効幅・スタック選択（今回）
N13d: レジスタ書き戻しCEの整理（前計画から繰り延べ）
N13e: 状態遷移・バス／Address ALU入力選択の最終整理
N14: BASIC・Z80BENCH性能測定、互換性・資源・タイミング総合検証
v0.5.0: 正式版、TRAP保留明記
