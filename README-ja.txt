v0.5.0n7 Y80e ADL — Native 24-bit Address ALU
基準: v0.5.0n6（ユーザーによるGowin/実機31本PASS確認済み）

【設計】
オリジナルY80/Y80eの独立した16bit Address ALUを24bitへ拡張。
従来のADD/BADD用とADS(8bit符号付き変位)用の加算器を1本に統合。
入力A/Bは従来の登録済み選択信号で選択し、符号拡張後に加算する。
addr_sum = adda_full + addr_b_operand;
下位16bitのADD/BADD/ADS/APAS/PASSおよびALU8(8bitゼロ拡張)は従来と同じ。
IX/IY + d、LEA/PEAの正確な選択条件では24bit和から上位バンクを取得。
HL/DEブロック処理も正確な加減算・方向選択条件では同じ和を使用する。
それ以外のセレクタ組合せでは従来の上位バンク値を保つ保守的なfallbackを残す。
旧17bit符号付き変位加算器は廃止し、bit8へのcarryを和から得て
64KiB境界判定を行う。上位バイトの既存補正器は一部残る。
通常の24bit ALUMATHは別回路のまま。PC/SPの更新、相対ジャンプのPC側、
絶対アドレス・第三バイト・RMW bank保持・MBASE/16bit MSX空間選択は維持。
Address ALU BのPCポートは24bit化するが、汎用ALUのPC値は従来通り低16bit。
SPの選択/モードと実際のバンク選択は従来の回路を維持する。
新規レジスタ、FSM状態、命令の追加クロック、制約変更なし。
この段階で全アドレス経路が24bit共通化されたわけではない。

【適用】
N6の動作確認済みソースをGit Commitしてから作業すること。
ZIP内の fpga/Y80e_ADL/core_src/ 以下3ファイルを同じ場所へ上書き:
  aluamux.v / alubmux.v / datapath.v
changes.diffはRTL3ファイルと任意tb_com.vの確認用。
コピーとパッチの双方を実行しない。
他のVerilogファイル、include階層、Gowin .gprj/SDC、非ADL版は無変更。
Gowin Include PathはN5i/N6で成功した設定を維持。
Place Option=0で最初に比較。CPUクロックは54MHzのまま。
sim/ は任意で既存ソースと同階層のsim/へコピーする。
既存のRUNNOW.BAT、31本のCOM/ASMは無変更。新規COMは不要。

【ローカル検証】
静的検証: 変更ファイル3本、未変更FPGAファイル・テスト一式一致。
N7ソースハッシュ、include方式、N6 PC carry更新経路確認。
算術モデル(g++): 93,064,000ケースPASS。results_n7.txt参照。
  33,554,432ケース: 符号付き変位の境界、carry8、fallback
  20,955,136ケース: 24bit符号付き変位のバンク跨ぎ、非跨ぎ
  33,554,432ケース: 24bitポインタの±1と旧ブロックバンク
   5,000,000ケース: ADD/BADD/ADS/APAS/PASSとALU8下位結果
これらは二値算術モデルであり、RTLシミュレーション結果ではない。
Icarus Verilog/vvpは今回の環境で利用不可。
任意の sim/run_native_n7.sh はシミュレーション環境で、
実際のAddress ALU A/B低16、結果低16、index/block bankを
旧式の独立した演算モデルと毎CPU CEで比較する。
実機とGowin合成・配置配線・タイミングは未確認。
専用キャリー配線の利用、回路規模/Fmaxの改善はGowinレポートで判定。
上位バンクへの24bit加算伝搬が長くなる可能性があるため、
N6の早期境界判定が有利なら部分的に維持する。

【Gowin/実機検証】
N6比較基準: clock_54m Fmax 53.111MHz、CPUコア内部Setup最小+2.178ns、
PC上位経路+2.982ns、wrapper→read_data CEの余裕+0.201ns。
同一Place OptionでCPU・wrapperを含むSetup/Hold、経路、ALU/CLS/LUTを比較する。
既存の他クロック経路の違反は別管理。
最初にMSX-DOS起動。
ADL09/09S/12/13/13B（特に13Bを3回）: IX/IYと変位。
ADL17/17C: ブロック処理。ADL18/18P/19: LEA/PEA/拡張ロード。
RUNNOW.BAT 全31本、SofaRun、Space Manbow、Z80BENCH (SofaRun経由)。
Timing Report取得。implフォルダのZIPを保存。

【残工程】
N7実機/合成評価 → N7b以降: PC/SPと残存バンク演算の共通化を段階評価
→ N8: ADL prefixを含む命令デコード整理
→ N9: データパス24bitネイティブ化の最終統合
→ eZ80仕様照合、割込み・MADL/ミックスモードの未対応部分
→ 互換性、性能、回路規模の最終評価。
段階番号および実装範囲はN7の結果で変更しうる。
