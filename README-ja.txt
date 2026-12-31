v0.5.0n13d — Register page-qualified stack/control-transfer decode

【基準】
N13cから適用（Git Commit済み、Gowin Place Option=0、RUN12C3.BAT 58本全PASS、
MSX-DOS・SofaRun・Space Manbow実機動作確認済み）。
TRAP命令は保留。

【タイミング改善の対象】
N13c実測: CPU Fmax 54.410MHz、Setup +0.140ns、CPU同一クロック内Setup/Hold違反なし。
Logic 14637/20736 (71%)、CLS 9045/10368 (88%)、
LUT 12946、ALU 1409、FF 6540、CPUコアLUT 3890。
最悪経路:
  DATAPATH/page_is_main_s0/Q
    → n7115_s5 (MAIN RET / ED RETI・RETN判定)
    → n7117_s9 (混合RET幅選択)
    → BMUX (SPS/SPL)
    → addr_b_operand → addr_sum[8] → 上位bank選択
    → EXTINT/mem_addr_out_17_s0/CE
計18.344ns、15段（論理6.708ns、配線11.404ns、FF tC2Q 0.232ns）。
N13dはこの先頭のページ/命令の組み合わせ判定をFF側に移す。
N13cのADL幅判定FF、SPS/SPL並列選択、24bit加算器はそのまま。

【変更】
旧raw命令判定FF op_call、op_rst、op_ret、op_iretの4bitを
ページを含む4bitに置換する（RTL状態ビット数は不変）。
  op_call_main = MAINページ && CALL/CALL ccクラス
  op_rst_main  = MAINページ && RSTクラス
  op_ret_any   = (MAINページ && RET/RET cc) ||
                 (EDページ && RETI/RETNの従来クラス)
  op_iret_ed   = EDページ && RETI/RETNの従来クラス
LD_INSTとLD_PAGEの更新エッジは独立する。IM0注入も両方の更新条件に
含め、新しい命令・ページそれぞれの有効値を同一エッジで反映する。
  stack_inst_load = ld_inst || im0_inject
  stack_page_load = (ld_page || im0_inject) && ld_ctrl
CPU CEが止まれば保持、命令/ページともに更新しなければ保持。
従来のページのみの更新、命令のみの更新、同時更新、リセットをすべて保持。
ADL/MADL/prefix_valid/data_long/imm_long、混合stack phaseは
既存の実行時論理で扱う。プリフェクス中の割込み禁止仕様は変更しない。
SPS/SPLの選択式・Address ALU・通常ALUは変更しない。
MAINのstack push/pop/extraのページ条件を内側で処理して重複条件を除去。
独立した書き戻しCE全体の再編はタイミング評価のためN13d1に分離。
命令サイクル・WAIT・割込み/モード遷移・レジスタ書き戻しの動作、
CPUクロック、SDC/MCP、非ADL版、VDP、SDRAM、ラッパーは変更なし。
4FFの論理的な置換であり、Gowinによる実FF/LUT/CLS/Fmax効果は要測定。
Gowin/Verilogコンパイラがないためコンパイル/RTLシミュレーションは未実施。

【上書き手順】
N13cの fpga/Y80e_ADL/core_src/datapath.v だけを上書き。
changes.diffは確認用、別途適用不要。
Include Pathは従来のまま、Place Option=0でGowinビルド。
SDカードの新規COM/BATは不要。RUN12C3.BATを1回実行して58本全PASS
およびDOS復帰、MSXロゴ、MSX-DOS、SofaRun、Space Manbowを確認。
Z80BENCHは性能測定時のみ。
合成/配置配線レポート（impl）を取得して、Fmax、Setup/Hold、
Logic/CLS、CPU LUT、クリティカルパスを比較。
不具合時は最初のFAILを記録しN13cビットストリームへ戻す。

【静的検証】
python sim/check_native_n13d.py <N13c-root> <N13d-root>
旧/新RTLの実式を抽出して比較し、制御レジスタの更新式・CEを照合。
- 生オペコード判定256通り
- byte/page組合せ4096通り（4bitページ全値を許す）
- ページ/命令更新の遷移204800組合せ（CE, ld_ctrl, IM0の任意値）
- native/mixedスタック要求81920組合せ（モード、状態要求任意値）
- SPS/SPL式、3rd-byteループ、割り込み・アドレス・上位レジスタCEの
  消費側等価性
- その他FPGAファイル15本・tests150本不変、RUN12C3.BAT 58命令不変
すべてPASS。これは2値のソース式による静的検証であり、HDLコンパイル、
RTLシミュレーション、Gowin合成/配置配線、実機検証に代わるものではない。
旧版のsimスクリプトには以前の名前/式に固定された検査があるため、
今回の等価性はN13d用スクリプトで確認する。

【残工程（測定結果により調整）】
N13d: ページ込み制御転送プリデコード・stack選択改善（今回）
N13d1: レジスタ書き戻しCE/フラグCEの整理（タイミングに応じて）
N13e: Address ALU・bank fallback・アドレス/バス制御の最終整理
N14: BASIC・Z80BENCH性能測定、総合互換性・資源・タイミング検証
v0.5.0: 正式版、TRAP実装保留を明記
