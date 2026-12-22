Y80e Native24 v0.5.0n3d — IX/IY上位アドレス信号の宣言順序修正

【基準と原因】
正常版N3b: ユーザー実機RUNNOW.BAT 31本全PASS、ADL13B 3回連続PASS、
MSX-DOS / SofaRun / Space Manbow動作、Place Option=0、Git Commit済み。
N3c: ADL09 IX_ZERO_READ、ADL09S IX_L_READ、ADL12 IX_LD、
ADL13 IX_ADD、ADL13B IX_RLC、フリーズ。N3aと同じ症状。
N3/N3cのGowin synthesis logで以下を確認した。
  Undeclared symbol 'index_addr_upper', assumed default net type 'wire'
  WARN (EX3638): 'index_addr_upper' is already implicitly declared
  WARN (EX1998): Net 'index_addr_upper[7]' does not have a driver
N3/Place Option=2でも同じ警告が出ていた。
N3bに存在したindex_adjusted_1_s〜7_sのALUがN3/N3cではすべて消失。
addr_disp_sum_15_sのCOUTはN3bで8個のプリミティブ入力に使用され、
N3/N3cでは接続先0。IX/IY変位演算の上位バイトが合成で失われた
ことを裏付ける。タイミング調整ではこの接続問題は解消しない。
Gowinが先行ポート接続を暗黙ネットとして処理してしまったことが
非常に強い原因候補。修正版実機PASSはまだ未確認。

N3b / N3c Place Option=0:
 CPU Fmax 56.813 / 54.985MHz、54MHz CPU最悪setup +0.917 / +0.332ns
 IX CE最悪setup +2.071 / +0.332ns、CPU Setup/Hold違反0/0（双方）
 CPU LUT 3467 / 3291、ALU 85 / 78、FF 554 / 554
 全体 Logic14237 / 13990、CLS8999 / 8980
 全体STA違反 Setup7 / 51、Hold37 / 34
N3cの面積低下を正常な最適化と判断しない。

【N3dの変更】
N3cのALUOUT 24bit化は維持。下記の1信号だけを修正。
  wire [7:0] index_addr_upper;
をdatapath信号宣言部に移し、ALUOUTのポート
  .lea_upper(index_addr_upper)
より前に明示宣言する。元の演算位置では
  assign index_addr_upper = (addr_disp_sum[16] ^ addb_in[7]) ?
                            index_adjusted : index_upper;
とする。数式・ビット幅・演算器・フラグ・書き込みCE・アドレス
選択・状態遷移は変更しない。ALULOGは16bit、ALUMATHは24bit。
ラッパー、SDRAM、PC/SP、非ADL版、54MHz、SDC/MCP変更なし。
既存の別信号の暗黙宣言警告には今回は触らない。

【適用】ZIP展開後、次のファイルだけ同じ位置に上書きコピー。
  fpga/Y80e_ADL/y80e_core.v
N3cまたはN3bソースのどちらからでも完全なN3dファイルになる。
差分方式を選ぶ場合のみ N3c: changes.diff / N3b: from_n3b.diff
をgit apply --check確認後、適用すること。コピーとdiff併用不要。
独自編集は事前退避すること。
N3b SHA256 7a653479cdf4bff577440c5bd315504f47b089d46ee08ea068ad0fb6e4cf6d3c
N3c SHA256 52995fbdfe8be57b9091741ee736c6cd3dcdb2d48783614a49dc52f53f35d58a
N3d SHA256 71160cdc72fad5f492610c26c796d566cc1636295077fb6004cfab32028762af

【Gowin合成チェック】実機書き込みより先に確認。
Place Option=0、54MHz、既存SDC/MCP。
合成ログでindex_addr_upperのUndeclared / EX3638 / EX1998警告が
消えたことを必ず確認する。
Python 3を使用できる場合:
  python sim/check_gowin_index.py <implフォルダまたはimpl.zip>
チェックは過去のN3bでPASS、過去のN3/N3 Option2/N3cでFAILする
ことを確認済み（sim/results_gowin_index.txt）。
名前変更によって自動判定できないときはREVIEWとなる。この場合も
疑わしいビットストリームを書き込まずimplを送付して確認する。
ALU数だけでは等価性を保証できない。全タイミングと実機検証は別途必要。

【実機検証】
N3bの実機PASS済みbitstreamを保存し、SDバックアップ済み環境を使用。
合成チェック合格後、MSX-DOS起動→ADL09/09S/12/13→ADL13Bを
3回連続PASSかつDOS復帰→RUNNOW.BAT全31本PASS→SofaRun/Space Manbow。
FAILまたはWrong disk for file/フリーズで中断。
N3d impl ZIPを提供し、N3bと比較する。
新COMはなし。31本のテストCOM/BAT/ASMはN3b/N3cと完全同一。

【こちらでの検証】
check_native_n3d.pyで宣言/assignを元に戻しN3c全文SHA256一致、
check_native_n3c.pyでポート展開してN3b全文SHA256一致を確認。
既存静的・数式・参照CPUモデル検査は復元したN3bソースで再実施。
sim/results_static.txt、sim/results_n3d_diff.txtを参照。
sim/run_native_n2.sh、sim/run_native_n3c.shはIcarus Verilog実RTL比較用。
こちらの環境ではiverilog/vvpが利用できず、RTLシミュレーション、
N3dのGowin合成/配置配線・実機検証は未実施。
今回の不具合は以前のソース式比較だけでは発見できなかったため、
合成警告チェックを以後の必須工程に追加する。

【残工程】
N0/N1/N2/N3b完了・Git Commit済み。N3d修正検証待ち。
N4: 命令デコーダ・ADLプリフィックス・フラグ/レジスタCE短縮。
    混在制御移行（ADL20S/20C）。
N5: PC、アドレス、SPS/SPL整理。
N6: 面積・タイミング・実行速度最適化。
e14: ADL IM1/IM2/NMI（ADL22I/V/N）。
e15: MADL割込み（ADL23A/Z）、38本総合検証。
