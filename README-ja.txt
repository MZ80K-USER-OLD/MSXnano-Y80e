v0.5.0n13b — Y80-style address state decode and bank priority reduction
基準: N13a (RUN12C3.BAT 58本全PASS、Place Option=0)。
N13aをGit Commitまたは比較用保存してから適用する。
N12c3はFmax/Logic比較基準として残す。N12c3へ直接適用しない。
TRAP実装は保留。

【参考にしたオリジナルY80】
ユーザー提供 Software_Microprocessor Design Using Verilog HDL の
verilog/datapath.v 486,495,656-673行付近、verilog/defines.v 46-49,398,431行。
Y80はADD_PC/HL/SP/ALUのワンホット選択をaddsel_regに保持し、
個々の16bitアドレスをゲートしてORで合成する。状態もpseudo-one-hot。
元のY80e (y80e-master.zip, rtl/datapath.v 500,509,683-689行)はALU8
選択を追加して同じ構造を維持する。

【N13b】
1. N13a datapathのアドレス生成・スタック/メモリ/IM2 追加バイト
   ループに関係する24式、37か所の状態比較を、既存のstate_regの
   10個の状態ビット参照に変更。32bit全体の一致判定は不要。
   例 sADR2 = state_reg[10]（正常状態域）。
   MACHINEはリセット0、その他1と単一状態ビットを持つ値のみを
   書き込む。CONTROLの92代入、トップのオーバーライド、MACHINEの
   CE/WAIT停止・リセットを検証。新しい状態FFは追加しない。
2. 上位8bit bank_reqの16要求について、状態集合に重なりのない
   35個の論理的優先依存関係を除外（120→85）。元Y80風の並列
   AND-ORを維持し、共存し得る条件だけ旧版と同じ優先順位を残す。
   状態制約のない要求（block_pc_target, block_addr24, PCなど）は
   全状態で成立し得ると扱い、保守的に優先を保持する。
   MBASE、PC、SP、IM2、間接・絶対・インデックス、ブロック命令、
   64KiB境界、上位データ候補、launch overrideの値と選択は変更なし。
   異なる状態のビットが同時に1となる等の不正な状態は等価性対象外。
   リセットおよび正常実行で到達する全32状態を対象とする。
   通常ALU/Address ALUの分離を変更しない。
   新しいFF、パイプライン、命令サイクル、WAIT、CPU CE追加なし。

【対象タイミング】
N13a: 54MHzドメイン Fmax 55.108MHz、Setup余裕+0.372ns。
state_reg[21]→DATAPATH→EXTINT mem_addr_out[23] Dが最悪。
論理段13、セル5.686ns、配線12.193ns、FF tC2Q 0.232ns。
N12c3: Fmax 55.590MHz、Setup +0.530ns、Logic 14759、CLS 9066。
N13a: Logic 14900、CLS 9099、LUT 13209、CPUコア合成LUT 4227。
本変更は回路段数・配線削減を狙うが、Gowin合成/P&R効果は未測定。

【上書き手順】
N13aから fpga/Y80e_ADL/core_src/datapath.v の1ファイルのみ上書き。
control.v、y80_top.vはN13aのまま。changes.diffは確認用、適用不要。
Gowin ADL版、従来Include Path、Place Option=0で再ビルド。
SDの変更不要。RUN12C3.BATを一度実行し、58本全PASS・DOS復帰を確認。
MSXロゴ、MSX-DOS、SofaRun、Space Manbowも確認。
Implフォルダの.tr、.rpt.txt、.vg、syn_rsc.xmlまたはsyn.rpt.htmlを取得。
Fmax、Setup/Hold、Logic/CLS、CPU LUT、アドレスクリティカルパスを比較。
不具合時は最初のFAILを記録しN13aビットストリームへ戻す。

【静的検証】
python sim/check_native_n13b.py <N13a-root> <N13b-root>
32正常状態/320ビット判定、24式の37箇所を等価変換。
実際のRTLの状態依存を保守的に抽出し、非状態入力を任意値として許す。
全4,672通りの法定状態・成立可能な要求組合せでbank_take完全一致。
他のデータ選択、全RTL（datapath.v以外）、従来COM/BATすべて不変。
ADL34R独立命令モデルの確認は行ったが実RTLではない。
Icarus Verilog等がないためHDLコンパイル、RTLシミュレーション、
Gowin合成・配置配線、実機検証は未実施。sim/はGowinへ追加不要。

【残工程】
N13b: アドレス選択回路（今回）
N13c: レジスタ書き戻しCEの共通化
N13d: 状態遷移・バス制御整理
N13e: Address ALU入力選択/ラッパー最適化（必要に応じて）
N14: BASIC・Z80BENCH性能測定、互換性総合検証
v0.5.0: 正式版（TRAPは保留）
N13bの測定次第でN13aプリデコードの採否・工程順序を調整する。
