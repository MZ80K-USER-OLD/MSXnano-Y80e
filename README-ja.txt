v0.5.0n10b — Saved first-fetch PC for block repeat restart

【基準】
N10a: Gowinビルド、MSX-DOS、RUNNOW.BAT 35本すべてPASS、
SofaRun、Space Manbow 実機確認済み（ユーザー報告）。
54MHzドメイン Fmax 54.024 MHz、Setup余裕 +0.008 ns、Setup/Hold違反 0/0。
最悪経路はstate_reg[10]→AMUX adda_full[0]→addr_sum→ALUOUT→HL[20]。
経路18.475 nsうち配線12.233 ns (約66%)。
CPU LUT3549、FF583、ALU63。全体 Logic14231、CLS8974、BSRAM42。
その他クロックドメインのタイミング問題はこの変更の対象外。
N10aをコミットまたは比較用保存してから適用する。

【目的と変更】
反復ブロック命令が割込み/DMAにより中断したとき、再開先を算術的に
PC-2またはPC-3として求める代わりに、最初のフェッチ時のアドレスを保存する。
1. restart_pc[23:0]を追加。CPU CE有効、IF1B受入時のmem_addr_outを保存。
   現PCはIF1Aですでに先行更新され得るため、実際のフェッチアドレスを使う。
   幅プリフェクスの場合、最初の幅プリフェクスを保存し、次のIF1Bは
   prefix_pendingで除外。ED/DD/FD/CBの後続バイトはIF2B/IF3B。
2. PCAで「反復命令かつ終了条件未成立」を1ビットに登録。
   PCOのPC書戻しと次のフェッチアドレスを同じ保存値に切り替える。
   正常完了時は従来通り次命令へ進む。
3. AMUXの動的-2/-3選択を撤去。従来の定数-2は静的値に戻す。
   既存シーケンサ/ALU制御表は変更せず、巻き戻し時はALU出力を選択しない。
   PC上位バイトの巻き戻し専用減算判定も不要になる。
4. Z80短モード、ADL、幅プリフェクス付きの再開先を同一方式で扱う。
   保存値は実フェッチアドレスなのでMBASEおよび64KiB境界を含む。
   これは再開PCの生成変更であり、MADL割込みスタック/復帰の新規実装ではない。

RTL追加FFは24+1ビット。合成時の実際の資源数・配線・Fmaxは要測定。
追加ステートなし、CE周期やラッパー待ちサイクル変更なし。
Address ALU、通常のPC進行・相対ジャンプは従来構成を維持。
CPU以外のRTL、非ADL版、Gowin設定、SDC、Include Pathは変更なし。

【適用】N10aから以下3ファイルを上書き:
  fpga/Y80e_ADL/core_src/datapath.v
  fpga/Y80e_ADL/core_src/aluamux.v
  fpga/Y80e_ADL/core_src/y80_top.v
changes.diffは比較用で適用不要。sim/は任意のローカル検証のみ。
Gowinプロジェクトへ追加不要。比較はPlace Option=0を維持。

【実機確認】
新規COMなし。既存SDカードのRUNNOW.BAT (35本) を1回実行。
全PASSとDOSプロンプト復帰を確認し、SofaRunおよびSpace Manbowを確認。
Timing Reportを取得（54MHz Setup/Hold、CPU Fmax、最悪経路、LUT/FF/CLS）。
既存35本は従来回帰であり、反復中断そのものの実機検証を完了するものではない。
異常時はN10aのビットストリームに戻し、最初のFAILとシーンを記録。

【静的検証】
既存N7b1/N7c1の静的モデル、28ブロックI/Oの制御表/幅/境界モデル PASS。
20種類の反復命令、幅プリフェクス4種類、EDフェッチとPCA/PCO制御表確認。
CE/WAIT 192組、16/24bitアドレス境界・正常完了/中断 536576組のモデル PASS。
既存testsディレクトリはN10aと全ファイルbyte一致。
Icarus Verilog/vvpがないため、RTLコンパイル、RTLシミュレーション、
Gowinビルドおよび実機は未実施。
sim/run_native_n10b.shはIcarus環境向けの試験用スクリプト（未実行）。
tb_restart_pc.vにはLDIR中のDMA要求＋WAIT注入、Z80/ADL、幅プリフェクス、
ADL 64KiB境界を含む4ケースを用意。未コンパイル・未実行。
DMAは巻き戻し経路を直接検証するためのコアレベル試験案。
実機割込みモード遷移や割込みスタック復帰はN11で検証する。

【残り工程】
N10b: 保存PC方式の実機35本回帰、タイミング評価、必要なら修正。
N11: MADL混在CALL/RET、INT/NMI、IM1/IM2、反復中断・再開の実機テスト。
N12: eZ80命令表の網羅性監査、互換・境界テスト、面積・Fmax・Z80BENCH。
その後キャッシュ/先読みとVDP/SDRAM最適化は別工程。
