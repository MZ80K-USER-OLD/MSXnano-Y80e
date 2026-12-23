Y80e ADL / MSXnano v0.5.0n4b
命令プリフィックス・状態制御の段階的プリデコード

【基準版：N4a】
実機：MSX-DOS、ADL09/09S/12/13、ADL13B 3回、
RUNNOW.BAT 31本、SofaRun、Space Manbow、Z80BENCH PASS。
Gowin Place Option=0、54MHz、既存SDC/MCP
CPU Fmax 56.459MHz、最悪setup +0.807ns、54MHz内setup/hold 0/0。
CPU LUT3430、FF570、ALU85。全体Logic14184、CLS9000。
全体Setup/Hold違反19/32。CPU以外の違反は今回対象外。
最悪経路：inst_reg[0] -> page_sel判定 -> MACHINE ->
tran_sel -> EXTINT/mem_addr_out[18] CE。
配線13.258ns、セル4.187ns、C2Q 0.232ns、論理レベル10。
index_addr_upper/ opcode_pair警告なし、index_adjusted ALU7個。
N4aをGit Commitしてから上書きすること。

【N4b変更】
旧N4aで登録済みのADL幅op_widthと16bit opcode_pairを維持。
CB/DD/ED/FDの4bit one-hot (opcode_prefix)をinst_regと同じ
cpu_ce && ld_instのエッジで登録。resetは0000（opcode00と整合）。
opcode_prefix[0] CB、[1] DD、[2] ED、[3] FD。
これは生バイトの分類であり、実際のプリフィックス解釈は
従来のstate_regとpage_regで限定する。
DEC1: 既存の幅プリフィックス処理を維持、CB/DD/ED/FDの
ページ選択にopcode_prefixを使う。
DEC2: DD/FDページでCBを認識しDDCB/FDCBページへ進む。
変位フェッチ、最終命令フェッチ、INTA/DMA1の動作は変更なし。
既存ステートのまま、ld_wait / state_nxt / tran_selの3ブロックで
opcode_pairとopcode_prefixを共用。861ラベル（351種類）を変換。
完全指定された2bitペアはone-hot条件へ、部分指定はraw opcode。
4つのプリフィックスと一致する完全指定opcodeは1bit条件へ。
page mask、case順序、フラグ/DMA/IRQ/ADL/WAIT条件は維持。
同時にstate_nxt/tran_selを使用前に明示宣言し、2ブロックの
int_req感度リスト漏れを補う（Gowinの従来合成では既に補完）。
ALUMATH、ALUOUT、レジスタ書き戻し、IX/IY変位、PC/SP演算、
ラッパー、SDRAM、SDC/MCP、非ADL版は変更なし。
追加FF最大4個。命令実行サイクル追加なし。
LUT/CLSとFmax改善は実際のGowin配置配線で測定する。

【適用】
ZIP内 fpga/Y80e_ADL/y80e_core.v だけをN4aへ上書きコピー。
独自編集は退避。diff方式の場合changes.diffをgit apply --check
してから適用。上書きとdiff併用は不要。
N4a SHA256 846d48b96f17605dbc95a66926bb41b3e6b62b08872739b0c527a7a2102f03dc
N4b SHA256 968491578490242c0faad14af0888078bd42a7a67c96842e835b53ee914dfeb9

【Gowin / 実機】
Place Option=0、CPU 54MHz、既存SDC/MCPで比較。
合成ログ：index_addr_upper、opcode_pair、opcode_prefix、
state_nxt、tran_sel関連の暗黙宣言・幅不一致・未駆動警告なしを確認。
Python 3を使用できる場合:
  python sim/check_gowin_n4b.py <implフォルダまたはimpl.zip>
N4aで発生していたstate_nxt/tran_sel警告も検査。
index_adjusted ALU7個とキャリー接続、opcode_pair FF16個と
opcode_prefix FF4個の名前付きセルを確認する。
合成最適化による名前変化でREVIEWなら実機書込みを保留して確認。
N4a正常bitstreamとSDバックアップを保存。
MSX-DOS起動→ADL09/09S/12/13→ADL13B 3回連続PASS・DOS復帰
→RUNNOW.BAT全31本PASS→SofaRun/Space Manbow→Z80BENCH。
FAIL/Wrong disk for file/フリーズで中断。
Timing Reportとimpl ZIPを取得する。
新COMなし。31本のCOM/BAT/ASMはN4aとバイト単位で一致。

【こちらでの検証】
sim/n4b_transform.py：前後変換でN4a全文SHA256一致。
新旧caseラベルの1,199,616件の全ビット条件照合PASS。
DEC1/DEC2ページ選択とld_page、4096ページ/opcode組合せPASS。
sim/run_static.sh：N4a以前の静的・数式検査と参照CPUの検査再実施。
旧版の検査は復元した各基準ソースに対するものであり、
N4bそのもののRTLシミュレーションではない。
sim/run_native_n4b.sh：N4aとの実RTL制御比較、4,194,304ベクトル
（全32ステート・全16ページ・全256opcode・32フラグ組合せ）と
既存の実RTL回帰用。今回の環境にIcarus Verilog/vvpが無いため未実行。
Gowin合成・配置配線・N4b実機検証も未実施。

【残工程】
N4a：実機合格、コミット確認待ち
N4b：今回、合成・実機・タイミング確認待ち
N5 PC・SP・アドレス演算整理
N6 面積/Fmax/実行速度最適化
e14 ADL割込み IM1/IM2/NMI
e15 MADL・ミックスモード仕上げ、総合回帰
