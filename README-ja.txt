Y80e Native24 v0.5.0n2 — 24bit連続加減算ALU
基準: v0.5.0n1（Gowin、MSX-DOS、RUNNOW.BAT 31本、SofaRun、
Space Manbow、Timing Report取得の実機確認済み）。
n1のGowin実測: Place Option=0、CPU Fmax 54.561MHz、
CPU Setup余裕+0.191ns、CPU Setup/Hold違反0、CPU LUT3499/ALU102/FF554、
FPGA全体Logic14315、CLS9013/10368、BSRAM42/46、DSP1.75/24。
現行クリティカルパスは命令レジスタ→裏FのCE、配線13.202ns。
フラグCEデコードの変更はADL幅プリフィックスの処理と合わせるため後工程へ。
本パッチは実機検証済みn1からの差分。e12d/e13aに直接適用しない。

【N2変更】合成対象は fpga/Y80e_ADL/y80e_core.v のみ。
- datapath の ALUMATH を16bitから24bitに置換。N1の24bit AMUX/BMUXを
  そのまま接続。N0のALU-B方式（通常の加算式＋結果XORのキャリー検出）を採用。
  加算式は26bit（上下の補助ビットを含む）を一つだけ記述し、Cinを
  LSBのダミービットから注入。SUB/SBCではB反転とCin反転、Cout反転で
  Z80のborrow意味を維持。Gowinの専用高速キャリー推論を期待する設計で、
  実際の配置配線は次のGowinレポートで確認する。
- 4/8/12/16bitのcarry/borrowを結果ビット、A、B'からXORで復元。
  24bit carry/borrowは最終carryから直接生成。8/16bit C/H/PV/DAA
  およびALUMATHの旧オーバーフロー式と同じ二状態論理を維持。
  ADLのS/Z/PV/Cは24bit結果・carryから供給。既存Hフラグ規則は
  今回は変えない（仕様照合は別工程）。
- INC/DEC、ADD/ADC/SBC、ブロック転送のレジスタ更新で共通24bit結果を使用。
  従来の16bit nibble加減算器＋上位8bit carry-selectは廃止。
  DATA_BUSは16bitのまま。上位書き戻しのCE/選択はn1と完全同一。
- ブロック転送のメモリアドレス生成用の早期境界判定は維持。
  A=±1/B=BC/DE/HLに限定した上位アドレスの±1補助加算器を残す。
  これは独立のアドレス生成経路であり、通常レジスタ演算用の分割ALUではない。
  PC、SPS/SPL、一般アドレス演算はN5に整理する（今回は変更なし）。
- MLT乗算器、論理ALU、シフタ、CONTROL、プリフィックス制御、
  MACHINE、全順序回路、外部インタフェース、CPU CE/実行サイクル、
  SDRAM、制約SDC/MCP、非ADL版は変更しない。
  追加ステート・追加FFなし（RTL構造上）。Gowinの資源数やFmaxは未測定。

【適用手順】
1. n1をCOMMIT済みにする（y80e-native24ブランチ）。
2. ZIP内のchanges.diffをプロジェクトルートに置いて次を実行。
   git apply --check changes.diff
   git apply changes.diff
   または同梱のfpga/Y80e_ADL/y80e_core.vを同位置へ上書き（両方行わない）。
   旧core SHA256: 19f925b721e1f0dc8f0bb44f028bc28de7f5076938b22b67d4b24397da4ad41b
   新core SHA256: 028256852b3a8bcbe530fe160622231a5921f5008ef0cb7de9247803aed4d255
3. ADL版をGowinビルド。Place Option=0（n1との同条件比較）、
   既存SDC/MCP維持。まず54MHzのSetup/Hold違反0を目標。
4. MSX-DOS起動、RUNNOW.BAT 31本全PASS、SofaRun/Space Manbowプレイ。
   ADL11/11A/11F/12/17/17C/21R等は演算・境界の回帰確認に重要。
   COM/BAT/ASMはn1とバイト同一なのでSDカードの差し替え不要。
5. impl ZIPを提供する。ALUMATHのALU/LUT、CPU Fmax、CPU最長経路、
   専用高速キャリー利用状況を確認する。
   必要ならその後Place Option=2で比較する。

【検証】
- パッチ適用と結果同一、31本COMおよびテストソース同一を確認。
- N1と比較し、変更したモジュールはdatapathとalu_mathのみ。
  順序回路、CONTROL、幅プリフィックス、AMUX/BMUXなどは変更なし。
- 旧ALUMATH式との比較: 全64制御値×全8bit入力ペア×入力carry
  8,388,608ケース、境界/フラグ541,696ケース、ランダム1,000,000ケースPASS。
- 全24bit値×INC/DEC: 33,554,432ケースで24bit結果と
  独立ブロックアドレス上位の旧境界式との一致を確認。
- 既存run_static.shはN2の構造に対応するアサーションだけ更新。
  命令デコード確認・モデル検証を継続。ログはsim/results_static.txt。
- 旧ALUMATHを参照モデルとして、実RTLで比較する
  sim/tb_alu_math_n2.v（262,144境界＋100,000ランダム）を用意。
  sim/run_native_n2.shでALUMATH比較、既存31本のRTLシミュレーションを実行可能。
  実行にはIcarus Verilog/vvpが必要。この環境にはないため、RTLコンパイル、
  RTLシミュレーション、Gowin合成/実機確認は未実施。
  C++/Pythonの数式モデルPASSを実際のRTL実行PASSと見なさない。

【残工程】
N0 完了。N1 実機合格。N2 今回（Gowin・実機待ち）。
N3 24bit DATA_BUS・書き戻し統合。
N4 命令デコードとADL幅プリフィックス処理の統合最適化
   （フラグCE、プリデコード、混在CALL/RET/RST、ADL20S/20C）。
N5 PC・アドレス・SPS/SPL整理（常時24bit演算＋互換モード）。
N6 面積/タイミング最適化・BASIC性能測定。
e14相当 ADL IM1/IM2/NMI（ADL22I/V/N）。
e15相当 MADL割込み（ADL23A/Z）。最終全命令仕様照合・38本予定テスト。
既存の先行作成済みADL20S/20C、ADL22I/V/N、ADL23A/Zは対象実装後に実行。
キャッシュはADL安定化後の別工程。
