Y80e Native24 v0.5.0n3b — N2の演算回路を保持した24bitレジスタ書き戻しバス

【安定基準】
2026-12-22 N2 (mpl_050n2_ADL.zipの保存済み .fs) を実機で再検証。
ADL09 / ADL09S / ADL12 / ADL13 / ADL13B すべてPASS、
RUNNOW.BAT 31本すべてPASS。N2はコミット済み。
N2 Place Option=0、CPU Fmax56.813MHz、54MHz Setup余裕+0.917ns、
CPU Setup/Hold違反0/0、CPU LUT3467/ALU85/FF554、全体CLS8999。
N3/N3aは不採用とする。
N3a FAIL: ADL09 IX_ZERO_READ、ADL09S IX_L_READ、ADL12 IX_LD、
ADL13 IX_ADD、ADL13B IX_RLC。N3 Option0/2でIX_RLC失敗。
N2とN3で実機結果が異なることは確認できたが、具体的な論理不具合か
配置配線・合成の影響かは未確定。

【N3bの目的】
N2を基準に24bitレジスタ書き戻しインターフェースだけを先行統合する。
ALULOG/ALUOUTの変更と切り分けるため、N3aからの継続ではない。
N2の各回路の論理を変えず、3本の連結ワイヤを追加する。

wire [23:0] data_bus24 = {upper_write_data, data_bus};
wire [23:0] de_write_data24 = {upper_de_data, de_reg_in};
wire [23:0] hl_write_data24 = {upper_hl_data, data_bus};

BC/IX/IYはdata_bus24、DE/HLは既存EX用局所選択後の24bitバスを使用。
表裏BC/DE/HLおよびIX/IYの24個のバイト書き込みを対応スライスに接続。
従来の上位・下位byte CEとreset/clear/WAIT条件はそのまま。

合成対象変更は fpga/Y80e_ADL/y80e_core.v のdatapathだけ。
ALULOG, ALUOUT, ALUMATH, AMUX/BMUX, CONTROL, MACHINE, EXTINTは
N2とバイト同一。IX/IY変位演算、デコード、ADL長さ選択、ラッパー、
SDRAM、非ADL版、54MHz、SDC/MCPも変更しない。
追加のMUX/FF/演算器/ステート/クロックサイクルなし。
この工程は接続の整理と不具合切り分けが目的で、LUT削減やFmax向上は
期待値として保証しない。Gowinの合成配置配線結果も未確認。

【適用】従来どおりZIP展開してファイルを上書きコピーする。
  fpga/Y80e_ADL/y80e_core.v
のみをプロジェクトの同じ位置へ上書き。
N3aをソースに残していても、同梱の完全なN3bファイルをコピーすれば
N2基準のN3bになる。独自編集がある場合は先に退避すること。
diffを使用する場合のみ、出発点に応じ次の一つを選ぶ。
  N2: changes.diff / N3: from_n3.diff / N3a: from_n3a.diff
  git apply --check 対象.diff
  git apply 対象.diff
コピーとdiffの両方を行う必要なし。既存非ADLプロジェクトには何もしない。
N2 SHA256: 028256852b3a8bcbe530fe160622231a5921f5008ef0cb7de9247803aed4d255
N3b SHA256: 7a653479cdf4bff577440c5bd315504f47b089d46ee08ea068ad0fb6e4cf6d3c

【実機】N2実測がPlace Option=0のため、今回はまず0、54MHz、既存SDC/MCP
でGowinビルド（他の設定なし）。N2既存ビットストリームは保存。
MSX-DOS起動後、SDバックアップ済み環境で
  ADL09 / ADL09S / ADL12 / ADL13 / ADL13B
各PASSを確認。ADL13Bは3回程度連続PASSとDOS復帰を確認。
次にRUNNOW.BAT 31本すべてPASS、SofaRun/Space Manbow起動・プレイ。
FAILまたはWrong disk for fileが出たら中断し正確な項目名を記録。
impl ZIPでCPU Fmax/Setup/Hold、IX CE/アドレス、LUT/ALU/CLSを比較。
既存31 COMと全ソース/BATはN2とバイト同じ。新COM・SD差し替えなし。

【こちらでの検証】
- 3本の出発点別diffの適用チェック、適用後coreと同梱coreの完全一致。
- 24個の書き戻し接続を展開し、3本の連結ワイヤを除去すると
  N2の全RTLファイルのSHA256およびバイト列が完全一致することを
  sim/check_native_n3b.py で確認。
- 従来の静的検査と数式モデル、参照CPUモデル試験を実施。
  sim/results_static.txt、sim/results_n2_diff.txt参照。
- Icarus Verilog/vvpが現環境にないためRTL動作シミュレーション未実施。
  sim/run_native_n2.shはN3b上でも使える既存RTLテスト。
  sim/tb_com.vはワイヤ同一性チェックおよび任意+ixtraceを追加。
  Gowinビルド・実機検証・物理タイミングはユーザー確認待ち。
  静的・数式モデルのPASSはRTL・実機PASSを意味しない。

【残工程】
N0〜N2完了（N2再検証31本PASS）。
N3b: 24bitレジスタ書き戻しインターフェースのみ統合、実機待ち。
N3c: ALU出力側の統合を個別に試し、各段階で実機確認。
N4: 命令デコード・ADLプリフィックス・フラグ/レジスタCE短縮。
    混在制御移行（ADL20S/20C）。
N5: PC、アドレス、SPS/SPLを整理。
N6: 面積・タイミング・実行速度最適化。
e14相当: ADL IM1/IM2/NMI (ADL22I/V/N)。
e15相当: MADL割込み (ADL23A/Z)、38本総合検証。
