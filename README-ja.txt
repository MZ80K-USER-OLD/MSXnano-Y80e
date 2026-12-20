Y80e ADL v0.5.0e8 — メモリALU・CBビット操作・24bit EX（実機検証待ち版）

基準: v0.5.0e7（Git COMMIT済み、ADL01〜ADL11、ADL11A/ADL12/ADL11F/ADL18M 実機PASS）
旧core SHA256: b88687012b48adbaa0b012b3f974bbb33c09b3f4367f74e2692bd1c5543ca139
新core SHA256: 7f3076a8fd547b3716370d12efaad24aec1b5847bbe451a61eecae226ea5d87a

注意: 本版は静的RTLデコード照合、独立数式/命令モデルとパッチ適用確認のみ。
Icarus Verilog/vvpが本環境にないためRTLコンパイル/シミュレーション、
Gowin合成/配置配線、実機試験は未実施。異常時はe7へ戻す。

適用・実機検証手順
1. 保存済みのv0.5.0e7を基準に、ZIPのfpga/Y80e_ADL/y80e_core.vだけを上書き。
   またはリポジトリルートで git apply --check changes.diff
   に続いて git apply changes.diff（2方式を同時に行わない）。
2. ADL版Gowinプロジェクトをビルド。
   非ADL版、CPUラッパー、SD-RAM、MBASEによるアドレス分岐、PLL、
   CPU 54MHz、READ_SETUP_CYCLES/GAP、SDC/MCPは変更しない。
3. MSX-DOS、SofaRun、Space Manbowの既存動作を確認。
4. SDカードのRUNNOW.BATだけをtests/RUNNOW.BATで更新する。
   以前配布済みのCOMはすべて同一バイト列なので新しいCOMのコピーは不要。
   合計19本を実行する。今回追加はADL13、ADL13B、ADL14。
   START/PASS/DOS復帰を確認。ADL15以降の未対応テストは実行しない
   （既に検証済みのADL18Mを除く）。テストは私有RAMを破壊的に使用。
5. Timing Report、Resource Reportを含むimplのZIPを提出。
   e7基準: CPU Fmax 59.646MHz、Setup余裕+1.753ns、
   CPU同一クロックsetup/hold違反0、CLS 8898/10368、BSRAM 42/46、
   CPU MULT9X9 1個。e7の全FPGAではクロック間setup 51件・hold 38件を報告。
   e8のFmax、CLS、FPGA全体のタイミング収束は未確認。

実装範囲
A. 8bitオペランドのALU/INC/DECと24bitアドレス
   ADD/ADC/SUB/SBC/AND/XOR/OR/CP A,(HL)/(IX+d)/(IY+d)
   および INC/DEC (HL)/(IX+d)/(IY+d) の30形式。
   ALU本体/フラグ制御と実行ステートは変更しない。
   HL上位byteまたは既存の符号付き変位アドレス加算結果でバンクを選択。

B. CBメモリ操作
   CB (HL)、DD CB d op、FD CB d opのメモリ形式（opcode下位3bit=110）。
   回転/シフト、BIT、RES、SET。各32形式（既存SLLのopcodeを含む）。
   DD/FD CBは最終opcodeがラッチされるIF3Bでread addressを発行するため、
   このときinst_regの下位3bitによる制限は行わない。
   BITはread-only、その他の修正操作は同一アドレスへwriteback。
   RRD/RLD (ED67/ED6F) も同じ経路を適用したが、今回の既存COMには
   RRD/RLDの専用実機テストがない。未文書化DDCBレジスタ転送形式は対象外。
   CB DEC2の旧メモリ形式/レジスタ形式の重複を排他的な条件に整理。
   256個のCB opcodeで旧priority casexの結果と同じであることを確認。

   下位16bitの既存アドレス保持を変更せず、RMWのRD2Bにおいては
   EXTINT.mem_addr_out[23:16]をDATAPATHに帰還してread時の上位byteを再利用。
   RD2AではTRAN_RSTVALであり外部アドレスレジスタは更新されない。
   新しいアドレス保持FF、追加のCPUステート、追加バスサイクルは設けない。
   data_long=0では新規アドレス選択は無効。PCフェッチも従来通り。

C. EX DE,HL / EXX
   EX DE,HLの下位word書込みと同一CE・wait_st条件で上位byteを交換。
   主/裏の選択中バンクだけを交換。短形式では従来どおり上位byte保持。
   既存EXXのalt_bnk_regは上下位で共通のため新規FF不要、制御変更なし。
   DSP乗算器/MLTのRTLは変更しない。

検証状況
- 30 ALU/INC/DEC形式、96 CBメモリ形式、RRD/RLD 2形式の既存デコード、
  transaction、アドレス出力、TMP、データ出力条件を静的照合 PASS。
- CB DEC2全256 opcodeがメモリ/レジスタ間で排他的 PASS。
- RMWガード80形式（4096 page/opを列挙、BIT除外）PASS。
- 12800符号付きdisplacement境界/保持モデルと20000 DE/HL幅モデル PASS。
- e7算術/絶対メモリ転送の既存静的・数式検証を再実行 PASS。
- ADL13.COM、ADL13B.COM、ADL14.COMの独立命令モデル PASS。
  既存COMは変更していない。実RTL/実機PASSではない。
- sim/run_static.shで再現可能。sim/results_static.txtに実行ログ。
- sim/run.sh、sim/run_wrapper.shは19本を実行する既存シミュレーション用。
  sim/tb_com.vにRMW read/write同一アドレス、符号付きindexアドレス、
  EX DE,HL全24bitとflags保持のチェックを追加（RTL実行は未確認）。
- Git差分適用、配布済みCOMとのバイト一致、ZIP整合性を確認。

次段階
ADL15/ADL15X: SPS/SPL、PUSH/POP、LD SP,HL/IX/IY、EX (SP),rr、
絶対SP転送をまとめる。スタック関連を安定させた後CALL/RET/RSTに進む。
