v0.5.0n7b2a — Restore original ALUOUT case-based selection
基準: v0.5.0n7b2（全31 COM PASS、Place Option=0、Gowin実機確認済み）
上書き前にN7b2をGit Commitして保存する（Commit報告は未確認）。

【目的と変更】
オリジナルY80/Y80eのALUOUTはunit_selをcasexで選択する。
N7b2の明示AND-OR方式ではALUOUT LUTが174→265と増加した。
そのためALUOUTだけを実機確認済みN7b1とバイト単位で完全一致する
内容へ戻し、N7b2のDATAPATHをそのまま残す単独比較実験を行う。
変更RTLはfpga/Y80e_ADL/core_src/aluout.vの1本のみ。
低16bitの論理/加減算/シフト/MLT選択、carry/half-carryを従来casexに戻す。
24bit上位レーンの独立選択（算術、LEA、EX、メモリ）を維持する。
ALUOUTファイル全体はN7b1と一致。N7b2のDATAPATH（転送先
ワンホット直接選択/メモリ書き込みデータAND-OR）と完全一致。
そのほか、マイクロシーケンス、PC/SP、24bit演算器、DSP乗算器、
ADL幅プリフィクス、CE/WAIT、CPU実行クロック、ラッパー、VDP、
SDRAM、SDC、Gowin設定、非ADL版、COM/ASM/RUNNOW.BATは無変更。
新規レジスタ、新規COMなし。

【適用手順】
1. N7b2をGit Commit。
2. ZIP中fpga/Y80e_ADL/core_src/aluout.vだけを同一パスへ上書き。
   changes.diffは確認用。上書きとdiff適用の両方を行わない。
3. ADL版をGowinでビルド。Place Option=0、Include Path/SDCは従来設定。
4. 既存SDカードで実機確認、Timing Report/impl ZIP取得。
simは任意の検証用で、Gowinプロジェクトに追加しない。

【ローカル検証】
変更前後のFPGAソースを比較し、ALUOUTのみ変更を確認。
ALUOUT SHA256: 878a64db049fcf80cd2244f38b413ea8083ffad5de3016ca30bf33c05dde1414
DATAPATH SHA256: f15c3c07d0f70212555632966ff26e7b69f49fe8c569277600fbfb895cd05e4b
ALUOUTはN7b1、DATAPATHはN7b2と同一。テスト全ファイルも同一。
N7b1のPC/Address ALU/バンク/アドレス選択式51232件と、
N7b2の転送ガード/転送先/メモリ書込要求/書込データ選択式66752件の
二値比較を再実行し、合計117984件PASS。
ALUOUTは元のファイルへ完全復元したことをSHA256とバイト比較で確認。
Icarus Verilog/vvp未設置のためRTLシミュレーション未実施。
sim/run_native_n7b2a.shは既存31本COMと旧式比較モニターで実行する任意の検証。
二値比較および復元確認は合成や実機検証の代替にはならない。

【比較基準（Place Option=0）】
                      N7b1          N7b2
CPU Fmax             57.455MHz     56.069MHz
CPU最小Setup          +1.114ns      +0.683ns
CPUコアLUT             3667           3583
ALUOUT LUT              174            265
CPUコアALU               63             63
CPUコアRegister          574            574
全体Logic              14329          14347
全体LUT                12638          12656
全体CLS                 9011           8999
CPU同一54MHzのSetup/Hold違反0。
N7b2最遅: page_reg[2]→EXTINT→MACHINE→フラグ制御→a_ff_reg[2]/CE。
N7b2の全体Setup/Hold違反端点9/54（別クロック経路）。
ALUOUTのLUTが元の規模へ戻るか、Fmax/CLS/CPUコアLUTが改善するか
比較する。合成と配置配線の最適化で全体の数値は変化しうるため
単純に91 LUT削減される保証はない。

【実機検証】
既存31テスト。特にALU・MLT・CB・IX/IYと、
RUNNOW.BAT全31本PASS、ADL13Bの3回連続、DOS復帰、
SofaRun、Space Manbow、Z80BENCH（SofaRun経由）を確認する。
Timing Report/impl ZIP取得。

【残工程】
N7b2a評価 → N7c PC/SPアドレス更新/境界補正回路の整理
→ N8 命令/状態デコード・フラグCEの高速化
→ N9 24bitネイティブ最終統合 → N10以降 eZ80仕様照合・残機能実装
→ 互換性/性能/全体タイミング最終検証。
VDP/SDRAM最適化はCPU実験と分離する。
