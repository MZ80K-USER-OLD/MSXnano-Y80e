Y80e ADL v0.5.0e5 — 8bitレジスタ間接転送の24bitアドレス拡張

対象: v0.5.0e4 (ADL01〜ADL09S実機PASS版)
旧 core SHA256: 759e36a44f428a5213cea5d2f684b242d98dd93fcf18c7b5c2c51139d5008401
新 core SHA256: 35d91f9a65aab4ffb1908afdcde4b2110cf1488731c87c789929c74b6b28f499

適用手順:
1. v0.5.0e4 の実機確認済みプロジェクトを Git commit しておく。
2. このZIP内の fpga/Y80e_ADL/y80e_core.v だけを同じ位置に上書きする。
   またはリポジトリルートから git apply --check changes.diff, git apply changes.diff。
   上書きと差分適用の両方は行わない。
3. 既存ADL版 Gowin プロジェクトをビルド。SDC/PLL/STEP/GAP/READ_SETUP、
   ラッパー、アドレスデコーダ、SDRAM、非ADLプロジェクトは変更不要。
4. MSX/BIOS、MSX-DOS、SofaRun、Space Manbowの従来動作を確認。
5. SDカードに先行配布した ADL10.COM を実行し、START・PASS・DOS復帰を確認。
   既存 all-staged-tests の ADL10.COM はこのZIPのCOMと完全に同じ。
   RUNNOW.BAT は以前の10本に ADL10 を追加したもの。必要なら更新する。
   ADL11以降はまだ実機で実行しない（フリーズの可能性あり）。
6. Timing Report、Resource Reportを含むimplフォルダZIPで評価する。

実装範囲:
- LD r,(HL), LD (HL),r, LD (HL),n
- LD r,(IX+d)/(IY+d), LD (IX+d)/(IY+d),r, LD (IX+d)/(IY+d),n
- r = A,B,C,D,E,H,L, nは8bit, dは符号付き8bit。
- LD r,(rr) と LD (rr),r はADR2。LD (HL),n はOF1B、
  LD (IX/IY+d),n はOF2Bのみバンク選択を有効にする。
- HALT (76h) とレジスタ間LDは除外。DD/FDのH,Lは既存デコードを維持。
- data_long のときのみ24bitアドレス。短形式はMBASE+16bitを使用。
- IX/IYの符号付き変位の加算はe4と同じ16bitアドレスALU、carryと
  displacement signによる上位byte補正を共有。レジスタ/ステート追加なし。
- 既存のMBASE一致判定とMSX/私有RAM分岐はそのまま。
- 既存のMCP制約は変更しない。

ローカル検証:
Icarus Verilogによる実RTLテスト。Gowin実機試験ではない。
CPU単体: ADL01〜ADL07, ADL08B, ADL09, ADL09S, ADL10 全11本PASS。
既存10本はv050e4とCEサイクル数が一致。ADL10は3308 CEサイクル。
CPU+既存ラッパー+既存アドレスデコーダ+簡易メモリ: 同11本PASS。
ADL10で外部RAM read39/write60、外部FFFFアクセス33回、MSX MREQ誤発行なし。
追加シミュレーション専用LD8WIDTH: CPU単体/ラッパー両方PASS。
  MBASE=00、上位レジスタ02の状況で、HL/IX/IYそれぞれについて
  ADL中.S、Z80中.L、普通のZ80で、Bの読出し/Cの書込み/n即値書込み、
  両メモリ空間のalias非破壊を検証（IX+d=+3/IY+d=-3）。
  この追加COMはsim内にあり、SDカードへの追加は不要。
v050e4の未変更RTLでは同じADL10がHL_B_READでFAILすることを確認。

sim/run.sh: Icarus VerilogとvvpがPATHにある環境で単体テスト再現。
sim/run_wrapper.sh /path/to/MSXnano: 既存ラッパーを含む回帰試験再現。
sim/results_*.txt: 今回の実行ログ。

制限:
ADL11 (24bit INC/DEC)、ADL11A (24bit ADD/ADC/SBC)、メモリALU/CB、
24bit stack/control/interrupt等は今回の範囲外。
Fmax/CLS/実機の動作はGowinビルド後に確認。
今回CPUの制御ステートは増やしていないが、デコード経路のタイミングは
実装後レポートがないため、58MHz維持やSetup/Hold余裕は保証しない。
