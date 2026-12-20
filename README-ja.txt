Y80e ADL v0.5.0e9a — SPL上位byteのcarry-to-CEタイミング改善（実機検証待ち版）

基準: v0.5.0e9（ユーザーがGit COMMIT済み、ADLテスト21本・MSX回帰実機PASS）
旧core SHA256: bc89b720b8dacc8fa5e717e08e72bec7a2b932dd1a8deeeb48b117da1a8e5d26
新core SHA256: 7dfee6e6023e400420c23aaa8cb6fd129a7efd3a1cbd35e534203fb975213940

目的
e9のGowin Timing Reportでは54MHzに対してFmax 51.838MHz、WNS -0.772ns、
同一54MHzドメインSetup違反8件、Hold違反0件、Setup TNS -5.041ns。
8件すべてがinst_reg[7]からALUMATH等を経由してSPL上位byteのCEへ達する経路。
既存DATAPATH Q->DのMCPをCEに広げず、問題のRTL依存関係を切り離す。

変更内容
- SPL上位byteのINC/DEC用データ選択式2か所のみ変更（注釈を除く）。
- 上位byteの+1/-1は従来通り並列計算したspl_inc_bank/spl_dec_bankを利用する。
- carry16 / !carry16を使用していた選択を、既存のstack address用
  spl_low_wrap_inc (全bit=1、FFFFh) / spl_low_wrap_dec (全bit=0、0000h)
  に置き換える。
- ALUMATHによる下位16bitの演算、書き戻し、cpu_ce/data_long/ld_spの
  ゲート条件、alua_regでの加減算判定、上位即値/直接/絶対転送の優先順位は不変。
  INC/DEC SP、PUSH/POPのスタックステップに適用。
- 既存BC/DE/HL/IX/IYのcarry-select、PCキャリー、ADD/ADC/SBCのcarry16、
  EX (SP),rr、MLT、その他命令の処理は変更しない。
- FF/状態/バスサイクル追加なし。新たな比較器もRTL上は追加せず共用。
- ADL版以外、PLL、ラッパー、SDRAM、READ_SETUP_CYCLES=5、GAP=4、
  CPU 54MHz、SDC/MCPは変更なし。
- 合成によって局所的な比較結果がCEに変換される可能性はあるが、
  SPL更新の判定から16bit ALUMATHのキャリー伝搬依存を除去した。
  合成後の配線、Fmax/CLS、違反の消滅はGowin実測が必要。
  RTL構造の変更だけで54MHzの収束を保証しない。

適用と実機確認
1. COMMIT済みe9を基準にZIP内fpga/Y80e_ADL/y80e_core.vのみ上書き。
   またはリポジトリルートで git apply --check changes.diff の後
   git apply changes.diff（両方同時には行わない）。
2. ADL版Gowinプロジェクトを通常と同じ条件でビルド。
3. MSX-DOS、SofaRun、Space Manbowを確認。
4. 前回のSDカードのRUNNOW.BATとCOMをそのまま実行。
   ADL01系～ADL15X（ADL18Mを含む既対応21本）、START/PASS/DOS復帰。
   RUNNOW.BAT・COM・ASMはe9と完全に同じ。SDへの新規コピー不要。
   未対応ADL16以降のテストは実行しない（ADL18Mを除く）。
5. Timing Report、Resource Reportを含むimplフォルダをZIP化。
   合格目標: 54MHz制約でCPU Fmax >=54MHz、CPU setup/hold違反0。
   e8の58.533MHz、e9の51.838MHzと比較する。
   e9基準: CLS 8920/10368、CPU core LUT 2997 FF 532、
   BSRAM 42/46、CPU MULT9X9 1個。
   全FPGAの違反はe9でsetup 8件/hold 34件。CPU外のholdは別途評価対象。

検証
- 修正2か所と注釈を元に戻したソースがe9のSHA256と一致。
  それ以外のRTL変更なし。
- 24bit全入力値×INC/DEC: 33,554,432ケースでe9 carry16方式と
  e9a FFFFh/0000h判定、24bit modulo演算の結果が一致。
- 33,554,432ケースの独立SPS/SPL短幅モデルPASS。
- e9までのデコード・独立算術・アドレス・スタックモデルを再実行PASS。
- ADL15.COM、ADL15X.COMを含む独立COM命令モデルPASS。
- 実RTLシミュレーション用tb_com.vにSP更新ごとの比較を追加。
  sim/run_static.sh、sim/results_static.txtで静的・数式モデルを再現できる。
- Git差分適用、既配布21本COM/ASM、RUNNOW.BATの同一性、ZIP整合性確認済み。
- 注意: Icarus Verilog/vvpが利用できず実RTLコンパイル/シミュレーション、
  Gowin合成/配置配線、実機試験は未実施。上記PASSは静的/独立モデルの結果。
  異常時はCOMMIT済みe9に戻す。

次段階
e9aのCPUタイミングと実機回帰結果を確認後、24bit制御転送に進む。
