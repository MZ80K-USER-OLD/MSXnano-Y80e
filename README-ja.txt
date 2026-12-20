Y80e ADL v0.5.0e7 — 24bit ADD/ADC/SBC・絶対アドレスの3バイト転送（実機検証待ち版）

基準: v0.5.0e6 (ADL11 実機PASS報告済み)
旧 core SHA256: 7a316367ea5a130ec6367a2bd2362979e5c9099c73a8a5c0fa0ab124e60b3509
新 core SHA256: b88687012b48adbaa0b012b3f974bbb33c09b3f4367f74e2692bd1c5543ca139

注意: 今回の検証は静的デコード照合、独立数式モデル、独立命令モデル、
Git差分適用とZIP整合性確認のみ。Icarus Verilog/vvpが環境に存在せず、
RTLコンパイル/シミュレーション、Gowin合成/配置配線、実機試験は未実施。
旧版を保存してから試すこと。異常時はv0.5.0e6に戻す。

適用手順
1. v0.5.0e6の実機確認済みプロジェクトをGit commit（未保存の場合）。
2. ZIP内 fpga/Y80e_ADL/y80e_core.v のみ同じ場所に上書きする。
   またはリポジトリルートから git apply --check changes.diff、
   git apply changes.diff（両方の適用方式を同時に実行しない）。
3. 既存のADL版Gowinプロジェクトをビルドする。
   非ADL版、PLL、SDC/MCP、READ_SETUP_CYCLES、GAP、ラッパー、
   SDRAM、MSXスロット制御、アドレス分岐は変更しない。
4. MSX/BIOS、MSX-DOS、SofaRun、Space Manbow の回帰試験を実施。
5. SDカード上の既存COMを使用し、tests/RUNNOW.BATだけ更新する。
   ADL01〜ADL11（ADL08B、ADL09S含む）に加えて、
   ADL11A、ADL12、ADL11F、ADL18Mを順に実行する。
   各START、PASS、DOS復帰を確認。ADL13以降やADL18Pは今回対象外。
   以前に配布したCOMとバイト単位で同一。新COMのSDコピーは不要。
   ADL12は私有RAMの01:FFFF〜02:0001などを破壊的に使う。
6. Timing Report、Resource Reportを含むimplフォルダをZIP化する。
   v0.5.0e6のCPU Fmax 55.567MHz、54MHz制約に対し
   setup slack +0.522ns、CPU setup/hold違反0を基準として比較する。
   今回のFmax・CLSは未測定で、54MHzのタイミングを保証しない。

今回の実装内容
A. ADD HL,BC/DE/HL、ADD IX,BC/DE/IX、ADD IY,BC/DE/IY
   ADC/SBC HL,BC/DE/HL。合計15形式。SP/SPLは後のスタック段階。
   既存の16bit ALUMATHのcarry16（SBC時はborrow）を利用。
   上位8bit結果はcarry=0/1の候補を先に計算し、下位結果のcarry/
   borrowで選択する。下位/上位書き戻しはIF1Bの同じCEで行う。
   新たな実行ステートなし。下位ALUと上位ALUを並列化する意図で
   carry-select方式とした。合成結果による性能の確認が必要。
   ADD: C=bit23 carry、H=bit11 carry、N=0、S/Z/PVは保持。
   ADC/SBC: C=24bit carry/borrow、S/Z/PVを24bit結果で計算。
   H/Nは既存ALU制御に従う。短形式の上位バイトは従来通り保持。
   仕様参照: Zilog eZ80 CPU User Manual UM0077, ADC HL,rr等
   https://www.zilog.com/docs/UM0077.pdf

B. BC/DE/HL/IX/IY の LD rr,(nn) / LD (nn),rr
   MAIN 22/2A、DD/FD 22/2A、ED 43/4B、53/5B、63/6Bの12形式。
   既存の即値拡張用OF2A/OF2B繰返しで24bitアドレスを取得。
   ADR2で最初のbyte、RD1B/WR1Bで2byte目を発行。
   一度だけRD2A/RD2BまたはWR2A/WR2Bを再使用して3byte目を発行。
   abs_rr_third 1bitを追加。3byte目読出しでdin1を保持し、
   対象レジスタ上位byteに取り込む。書込みでは同上位byteをdoutに出す。
   下位16bitは従来通り書き戻す。長データ時は64KB境界を越えて
   バンク繰上げ、24bit空間の最後ではmodulo 24bit wrap。
   通常Z80/ADLの短/長形式が対象。混合幅プレフィクスでは、
   この絶対アクセスのアドレス生成はSIL/LISも考慮したが、
   全混合幅命令・全プレフィクスの動作検証は別段階。
   元のMSX互換16bitアクセス経路は維持。

C. MLT BC/DE/HL
   既存の乗算RTLは変更しない。下位8bit×8bit->下位16bit、
   上位8bitとフラグは保持する設計。
   v0.5.0e6 Gowin合成レポートでCPU DATAPATH内MULT9X9 1個を確認済み。
   DSP内部の入力/出力/パイプラインレジスタなし。
   v0.5.0e7で同じマッピングになるかは再合成時に確認する。
   ADL18Mは既存テスト。sim/tb_com.vに上位byte/flags保持の
   追加アサーションを用意した（RTL実行未実施）。

静的/モデル検証（実RTLではない）
- 15算術形式の既存デコード、ALU入力、書き戻し、flag enables照合PASS。
- 12絶対転送形式の既存ステート、アドレスALU、バス・データ制御照合PASS。
- MLT 3形式の既存デコード照合PASS。
- 4096 page/opのガードモデルで15算術・12絶対形式を確認。
- 上位byte carry-select式 262144ケースPASS。
- 24bit算術のC/S/Z/PV式 201296ケースPASS。
- 絶対アドレス+0/+1/+2式 983040ケースPASS。
- 旧INC/DEC 数式 67108864ケースPASS。
- 独立命令モデル ADL11/INCWIDTH/ADL11A/ADL12/ADL11F/ADL18M PASS。
- sim/run_static.sh で再現可能。sim/results_static.txtに実行結果。
- sim/run.sh と sim/run_wrapper.sh は既存COM16本を対象に更新。
  Icarus Verilog/vvpを使用するRTL実行スクリプト（今回は未実行）。
  run_wrapper.shはMSXnanoリポジトリルートを引数で指定。
- sim/run_incdec.sh は従来の上位バイト境界試験（未実行）。

次段階
ADL13/ADL13B/ADL14等のメモリALU・ビット操作・レジスタ転送。
その後、スタック群・フロー制御・LEA・ブロック・混在モード・割込みへ。
本パッチを実機検証してから次のまとまりに進む。
