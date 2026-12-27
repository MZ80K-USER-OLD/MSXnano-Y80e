v0.5.0n9 — Native 24-bit operand selection and page predecode integration

【基準】
N7c1（CPU Fmax 58.777MHz、CPU Setup余裕+1.505ns）を採用。
N8/N8aは実機31本PASSだがFmax=54.574MHz、CPU Setup余裕+0.195ns。
N8aでF CEをN7c1式に戻してもN8と生成binが完全一致したため、
N8/N8aのメモリ転送デコード改変を含めず、N7c1を起点とした。
N8aは比較用としてGit Commitまたは保存しておくこと。

【N9の実装】
1. 一般ALU / Address ALU のA側24bit入力選択を共用（aluamux.v）。
   共有選択 a_common: +1、-1、-2下位16bit、IX、IY、INT、RST。
   Address ALUの-2上位FFと一般ALU固有の入力は別ゲートで合成。
   一般ALU側-2=00FFFE、Address側-2=FFFFFEを従来どおり維持。
2. B側24bit入力選択を共用（alubmux.v）。
   共有選択 b_common: BC/DE/HL/IX/IY/SP、DIN、IO、TMP。
   AFは一般ALUのみ、PCはAB_PCとAB_ADRを別々に保持。
   一般ALU側PCは上位0、Address側PCは24bit。
   AB_SHRは従来どおり一般ALUの下位16bitにのみ適用。
   全ゼロ・複数セレクト時も旧AND-ORの値と一致する。
   旧手続きMUXを明示的なAND-OR連続代入に変更。
   A側TMPの旧感度リスト欠落も連続代入化により解消。
3. DATAPATHのページ分類を登録化（datapath.v）。
   MAIN/ED/DD/FD/CB、DDまたはFD、DDCBまたはFDCBの7分類。
   page_regと全く同じresetb、cpu_ce && ld_page && ld_ctrlで更新。
   リセット時はMAINだけ1、他0、無効なページ値も旧比較と一致。
   新規アーキテクチャレジスタではなく7ビットの派生制御状態。
   CONTROL/MACHINEの既存4bit page_reg、page_reg[0]は保持。
   既存命令レジスタ、ADLプリフィクス、命令シーケンスを変更しない。
   ページ分類をアドレス・スタック・上位書戻し回路で共用する。
   フラグCE式はN7c1から変更しない。

【維持】
24bit ALUMATH/Address ALU本体と高速キャリー推定式、DSP MLT、
Y80eの2クロック進行、PC/SP/汎用レジスタの幅とリセット、
SPS/SPLの分離、MBASE、既存アドレス/バンク/転送の優先順、
CALL/RET/RSTの現行仕様、CPUラッパー、SDRAM、VDP、SDC、
Gowin設定、非ADL版、RUNNOW.BATおよび31本のCOM/全テスト。
命令サイクルの追加なし。実際のFF/LUT/FmaxはGowin結果に依存。
この段階はCPUデータパスの統合であり、未実装eZ80命令や
混在モード・割込み仕様の追加はN10以降とする。

【適用手順】
1. N8aをGit Commitまたは比較用保存。
2. ZIP内の次の3ファイルをそのまま既存の同一パスへ上書き。
   fpga/Y80e_ADL/core_src/aluamux.v
   fpga/Y80e_ADL/core_src/alubmux.v
   fpga/Y80e_ADL/core_src/datapath.v
   現在N8aの作業ツリーに直接上書きできる。N7c1への手動復帰不要。
   changes.diffはN8a→N9、changes_from_n7c1.diffはN7c1→N9。
   上書きとdiff適用を両方行わない。diffは比較確認用。
3. 従来のInclude PathでADL版Gowinビルド（Place Option=0）。
   SDC、クロック、プロジェクト、非ADL版に変更なし。
   sim/は任意のローカル検証用でGowinに追加しない。
4. MSX-DOS、既存RUNNOW.BAT 31本、SofaRun、Space Manbowを実機検証。
   COM個別の重複実行、SDカード更新、Z80BENCHは不要。
5. Timing Reportを含むimpl ZIPを取得。

【ローカル検証結果】
N7b1回帰 51,232件、N7c1回帰 271,360件、
N9 A入力全2^15=32,768セレクト、B入力全2^13=8,192セレクト。
各組み合わせで両ポートの24bit全ビットのOR支持集合を
旧RTLと比較。独立した入力データ全ビットを記号化して確認した。
BのAB_SHR式は旧RTLと同一。
ページ遷移: 全16旧ページ×16次ページ×16制御条件=4,096件。
リセット/CE/ld_page/ld_ctrl、無効エンコードも確認。
新規45,056件、既存と合わせ計367,648件PASS。
DATAPATH全ソース比較:ページ判定参照と同一エッジの派生状態以外
N7c1と同一。旧F CE式/ALU/アドレス出力の式を変更していない。
N8aまたはN7c1から差分を適用して同梱の3 RTLとバイト一致。
全既存COM、RUNNOW.BATはN7c1/N8aとバイト一致。
Icarus Verilog/vvpの実行環境未設置のため実RTLシミュレーション未実施。
Gowinでの合成/配置配線・実機検証は未実施。
任意のsim/run_native_n9.shはIcarus環境で既存31本を実行する。
二値式比較は4状態RTLシミュレーション・実機の代替ではない。

【比較目標】
                              N7c1       N8a
CPU Fmax (MHz)                58.777     54.574
CPU Setup余裕 (ns)            +1.505     +0.195
CPUコアLUT                    3736       3611
CPUコアALU                    63         63
CPUコアRegister               574        573
全体Logic                     14532      14387
全体LUT                       12841      12696
全体CLS                       9078       9005
CPU同一54MHz Setup/Hold違反   0/0        0/0
全体Setup/Hold違反端点        5/50       51/33
N9でCPU Fmax 58MHz以上、54MHz CPU setup/hold違反0を目標とする。
共有記述が合成後に同一回路となる場合もある。また、派生FF・
配置配線変化のため速度向上・LUT削減を保証するものではない。

【残り工程】
N9実機/Timing Report評価 → N10 eZ80命令仕様照合・残機能実装 →
N11 混在ADL/割込み/互換性総合検証 → 最終性能測定/タイミング評価。
CPUとVDP/SDRAM最適化を分離する。
