v0.5.0n7c1 — Restore PC/SP bank MUX, retain parallel stack decode

基準: v0.5.0n7c (実機31 ADLテスト全PASS、Z80BENCH正常動作)
比較用の安定基準版: v0.5.0n7b2a。

【目的】
N7cではCPU Fmax 57.669→55.184MHz、CPU最小Setup +1.178→+0.397ns
となった。ただしメモリアドレス下位16bitのSetup余裕は
+1.178→+1.994ns、I/Oアドレスも+1.256→+1.994nsに改善した。
上位8bitアドレスだけは+2.294→+0.397nsに低下した。
N7c1では並列スタックデコードをそのまま残し、PC/SP上位バンクの
AND-OR選択だけを実機確認済みN7b2aの優先MUX式に戻す。
合成・配置配線差があるためFmax改善は保証できない。

【変更内容】
対象はfpga/Y80e_ADL/core_src/datapath.vのみ。
- pc_rel_bank: N7b2aの式をそのまま復元。
- stack_addr_bank: N7b2aの式をそのまま復元。
- N7cで追加した二つのバンク選択用ワンホット制御は削除。
- stack_loop並列デコード、MAIN/DD/FDページ判定、各命令種別、
  状態判定はN7cそのまま。PEA/EX/ネイティブ制御の条件も維持。
- PC/SPの境界検出、8bitバンク加減算、24bit Address ALU、
  16bit共有+2加算器、レジスタ書込み、CPU CE/WAIT、
  命令のサイクル数、アドレス最終AND-OR、ALUOUT、DSP、
  SDC、Gowin設定、VDP、SDRAM、非ADL版、テスト全ファイルは変更なし。
- 新規COM/新規レジスタなし。
N7b2aと比較したRTL差分は、N7cのスタックデコード1箇所だけ。

【適用手順】
1. N7cを比較実験用としてCommitまたは別途保存（N7b2aのCommitは保持）。
2. ZIP内fpga/Y80e_ADL/core_src/datapath.vを同一パスへ上書き。
   changes.diffはN7cからの差分確認用。上書きとdiff適用を重複しない。
3. Gowin ADL版をビルド（Place Option=0、SDC・Include Pathは従来）。
4. 既存SDカードでMSX-DOS起動、RUNNOW.BATの31本すべてPASS、
   SofaRun・Space Manbow・Z80BENCH (SofaRun経由)を確認。
   BATに含まれるCOMを個別に重複実行する必要はない。
5. Timing Report/impl ZIPを取得。合成後のFmax/Setup/回路規模を評価。

【ローカル検証】
N7b2aのバンク選択箇所2つと完全一致することをバイト比較で確認。
N7c1とN7b2aの差分が並列スタックデコード1箇所だけと確認。
変更後の式を取り出して二値評価:
スタック命令/状態/ページ/追加サイクル262144件、
PC相対バンク1024件、SPバンク8192件、合計271360件PASS。
既存PC/Address ALU/バンク/アドレス選択51232件PASS。
合計322592件PASS。
FPGAファイルはdatapath.vのみ変更。テスト全ファイルはバイト一致。
zipのchanges.diffをN7cの元ファイルに試験適用し、同一結果を確認。
Icarus Verilog/vvp未設置のためRTLシミュレーションは行っていない。
sim/run_native_n7c1.shは任意のIcarus Verilog環境用。Gowinへ追加しない。
二値式比較は実機・合成・RTLシミュレーションの代替ではない。

【比較基準: Place Option=0】
                              N7b2a     N7c
CPU Fmax (MHz)               57.669   55.184
CPU Setup余裕 (ns)            1.178    0.397
下位16bit addr Setup (ns)     1.178    1.994
上位8bit addr Setup (ns)      2.294    0.397
CPUコアLUT                     3505     3551
CPUコアALU                       63       63
CPUコアRegister                 574      574
全体Logic                     14205    14258
全体LUT                       12514    12567
全体CLS                        8984     9043
CPU同一54MHz Setup/Hold違反      0/0      0/0
全体Setup/Hold違反端点         4/23    51/54

【残り工程】
N7c1評価 → N8 命令/状態デコード・フラグCE高速化 →
N9 24bitネイティブ最終統合 → N10以降 eZ80仕様監査・残機能実装 →
最終互換性/性能/タイミング評価。
N7c1で有意な改善がなければ、N7b2aを基準にN8へ進む。
