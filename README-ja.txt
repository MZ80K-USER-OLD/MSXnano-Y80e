Y80e ADL / MSXnano v0.5.0n5
PC上位バンク演算・3バイト目のアドレス加算共用

【基準版 N4b：コミット済み／実機合格】
Gowin Place Option=0、CPU 54MHz、既存SDC/MCP。
CPU Fmax 57.364MHz、最悪setup +1.086ns、54MHz内setup/hold 0/0。
CPU LUT3521、FF574、ALU85。全体Logic14268、CLS8975、BSRAM42、DSP1.75。
全体setup/hold違反51/41。CPU外の違反は今回対象外。
CPU最悪経路：opcode_pair[8] -> alternate HL upper CE。
MSX-DOS起動、ADL09/09S/12/13、ADL13B 3回、
RUNNOW.BAT 31本、SofaRun、Space Manbow、Z80BENCH動作確認済み。
index_addr_upper/opcode_prefix/opcode_pair/state_nxt/tran_sel警告なし。

【N5変更】
1. PC[23:16]の+1/-1をpc_inc_bank/pc_dec_bankで共用。
   通常のPC増分、3バイト即値取得時、JR/DJNZ相対変位、
   ブロック命令のPC-2復帰経路の上位バンク算術をまとめる。
   16bit/24bitの逐次PC+1は共通の下位16bit +1を使用。
   上位バンクは下位16bitのFFFF検出（並列の早期境界判定）。
   通常のPC書き戻しは既存pc_inc_carryとstate判定を保持。
   JR/DJNZの符号・境界条件、PC書き戻しとアドレス発行の優先順位は保持。
2. 24bitレジスタメモリ転送およびEX (SP),rrの3バイト目の
   下位アドレス+2加算器を1個に共用 (addr_plus2_base/addr_plus2)。
   既存のabs_rr_loop優先、上位バンクの判定と順序は維持。
3. SPS(16bit)とSPL(24bit)は独立したアーキテクチャレジスタ。
   N5では両者の統合は行わない。既存e9a SPLの早期carry/borrow
   境界判定と独立した書き戻しは維持する。
   共通ALUMATH、ALUOUT、IX/IY変位、flags/CE、プリフィックス、
   ステート遷移、命令サイクル、SDRAM、ラッパー、SDC、
   MCP、Gowinプロジェクト、非ADL版は変更しない。
   PCとALUMATHの同時動作を妨げる演算器共用は行わない。
   追加レジスタ・追加命令サイクルなし。
   Gowin専用ALUセルへの推論、回路面積とFmax改善は未測定。
   +2の入力MUXやPCの上位候補MUXによりタイミングが変化し得る。

【適用】
N4bのコミット済みソースに戻せることを確認。
ZIP内 fpga/Y80e_ADL/y80e_core.v だけを同じ相対パスへ上書き。
独自編集は退避。diffを使う場合はchanges.diffをgit apply --check
の後に適用する（上書きとdiff適用は併用不要）。
N4b SHA256 968491578490242c0faad14af0888078bd42a7a67c96842e835b53ee914dfeb9
N5  SHA256 44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7

【Gowin / 実機】
Place Option=0、CPU 54MHz、SDC/MCPは従来通り。
合成ログにindex_addr_upper/opcode_prefix/opcode_pair/state_nxt/
tran_sel、pc_inc_bank/pc_dec_bank/pc_inc_low/pc_seq_bank/
pc_rel_adjusted/block_pc_bank/addr_plus2関連の未宣言・幅・未駆動警告なし。
Python3利用可能なら:
  python sim/check_gowin_n5.py <implフォルダまたはZIP>
従来のindex_adjustedのALU/キャリーとプリデコードFFの検査も実施。
名前の最適化などでREVIEWとなる場合はネットリストを確認。
N4bの正常bitstreamとSDカードのバックアップは取り置く。
MSX-DOS起動、ADL15/15X、ADL16J/16R/16C/16F、
ADL17/17C、ADL21R、ADL13B 3回連続確認。
RUNNOW.BAT 31本全PASSとDOSプロンプト復帰。
SofaRun/Space Manbowプレイ、Z80BENCH正常動作（SofaRun経由）。
FAIL/Wrong disk for file/フリーズ時は中断しN4bに戻す。
Timing Reportとimpl ZIPを取得。CPUの54MHz setup/holdと
CPU Fmax・Logic/CLS・ALU/キャリーチェーンをN4bと比較する。
新しいCOMなし。31本はN4bと同一。既存SDカードを利用。

【今回のホスト検証】
sim/n5_transform.py: 8箇所の差分、逆変換でN4b SHA256一致。
sim/check_native_n5.cpp: 24bit PC全16,777,216値、
相対変位は全65536x256低アドレス/変位＋全上位バンク境界
20,955,136件、+2アドレス選択262,144件の2値数式モデルPASS。
sim/run_static.sh: 上記と各復元基準版の静的/数式/参照CPU検査。
sim/results_n5_static.txt に結果を保存。
sim/run_native_n5.sh: 既存COM 31本のRTLシミュレーションと
実RTL内部のPC/バンク/+2検証モニタ、N4bまでの実RTL回帰。
今回環境にはIcarus Verilog/vvpが無いため未実行。
Gowin合成/配置配線およびN5実機も未実施。

【残工程】
N0〜N4b: 実機合格・コミット済み
N5: 今回、PC・SP・アドレス演算整理、合成/実機/タイミング確認待ち
N6: 面積/Fmax/実行速度の最適化
e14: ADL割込み IM1/IM2/NMI
e15: MADL/ミックスモード仕上げ、総合回帰
