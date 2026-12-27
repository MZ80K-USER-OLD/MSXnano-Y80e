v0.5.0n8a — Restore N7c1 flag clock-enable equations

基準: v0.5.0n8（Gowinビルド・RUNNOW.BAT 31本・MSX互換実機検証PASS）
N8をGit Commitまたは比較用に保存してから適用する。

【目的】
N8ではメモリ転送デコードのLUT削減と一部経路の改善を確認したが、
Fレジスタ書戻しCEがCPU最遅経路になり、CPU Fmaxが低下した。
N8aでは変更要因を分離するため、F CEのみN7c1と完全同一の式に戻す。

【変更】
fpga/Y80e_ADL/core_src/datapath.v のみ変更。
ld_flag、ld_m_ff、ld_a_ffをN7c1の式に復元。
N8のflag_update_req、flag_write_reqは削除。
通常F書戻し/ALUフラグ更新、WAIT時保持、主/裏AFバンクは維持。
N8の間接LD predecode、絶対/間接転送の並列化、RD2B/WR2B共用は維持。
命令サイクル、ADLプリフィクス、24bitレジスタ・ALU・PC/SP、
DSP乗算、VDP、SDRAM、ラッパー、非ADL版、SDC、Gowin設定は変更しない。
新規テストCOMは不要。既存RUNNOW.BATの31本を一度実行すればよい。

【適用方法】
1. N8をGit Commitまたは比較用保存。
2. ZIP内のfpga/Y80e_ADL/core_src/datapath.vを同じパスに上書き。
   changes.diffは確認用。上書きとdiff適用は二重に行わない。
3. ADL版をGowinでビルド。Place Option=0、従来Include Path/SDC。
4. MSX-DOS、RUNNOW.BAT全31本、SofaRun、Space Manbowを検証。
5. Timing Reportを含むimpl ZIP取得。
Z80BENCHは通常の機能検証では不要。SDカード更新も不要。
sim/は任意ローカル検証用。Gowinプロジェクトに追加しない。

【比較基準：Place Option=0】
指標                        N7c1           N8
CPU Fmax (MHz)              58.777         54.574
CPU最小Setup (ns)           +1.505         +0.195
CPU F CE最小Setup (ns)       +3.019         +0.195
CPU同一54MHz Setup/Hold違反  0/0            0/0
CPUコアLUT                  3736           3611
CPUコアALU                  63             63
CPUコアRegister             574            573
全体Logic                   14532          14387
全体LUT                     12841          12696
全体CLS                     9078           9005
全体Setup/Hold違反端点       5/50           51/33
N8aはN8のメモリデコードの効果を維持してF CE改善を狙う。
配置配線の変化もあるのでFmax・LUTの改善は保証しない。
全体のタイミング違反も別途追跡する。

【ローカル検証】
N8のRTLから変更対象を逆変換し同一性を確認。
N7c1とN8aの差分はN8のメモリデコード関連のみ。
FPGA変更ファイルは1本、既存テストファイルはバイト一致。
実RTLの式を二値モデルで比較:
N7b1 51232件、N7c1 271360件、N8a 411136件、計733728件PASS。
N8a内訳: opcode/reset/方向/state 394752件、F CE 16384件。
実RTLシミュレーション、Gowinビルド、配置配線、実機は未実施。
Icarus Verilog/vvpが未設置のためシミュレーションは実行していない。
sim/run_native_n8a.shは既存ソース・テスト一式のある環境向け。
changes.diffをN8に試験適用し、同梱datapath.vとの完全一致を確認。

【残り工程】
N8a比較評価 → N9 24bitネイティブ最終統合 →
N10以降 eZ80仕様照合・残機能実装 → 最終互換性/性能/タイミング評価。
VDP/SDRAM最適化はCPUの改良と分離する。
