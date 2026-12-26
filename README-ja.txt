v0.5.0n5i Y80e ADL 元Y80e方式の直接include版
2026-12-26

【方針】
N5で実機合格し、N5sで元Y80eのファイル名に復帰したADL RTLを
バッチ結合なしの直接include方式へ移行する。N5sの結合方式の代替。
元のhierarchy.vをそのまま使い、y80e_core.vは4行の入口だけにする。
回路動作、クロック、階層名、SDC/MCPは一切変更していない。

【適用】
N5またはN5sの動作済みソース・bitstreamをGit等で保存。
ZIP内 fpga/Y80e_ADL/ 以下を既存プロジェクトの同じパスへコピー。
N5sを適用済みなら build_core.bat / build_core.py / check_core.bat
を削除または退避。もう実行しない。
他の既存ファイル・独自修正は上書き前に退避。
Gowin合成のInclude Pathに fpga/Y80e_ADL/core_src を一度追加。
実フォルダを選択し、既存パスを残す。
GowinのFile Listには今まで通り y80e_core.v のみ。
core_src/のファイルは個別登録しない。
詳細は fpga/Y80e_ADL/README_core-ja.txt。
今回は現行.gprjやprocess_config.jsonを上書きしないよう、
Include PathのみIDE内で設定する方針とした。
以後は分割ファイルを直接修正→Gowinで通常ビルド。
Pythonや結合バッチは不要。テスト用スクリプトだけは任意。

【ファイル構成】
core_srcにはオリジナルと同じ14個の.v（旧テストベンチを除く）。
version.v 72行、defines.v 477行、hierarchy.v 25行、
control.v 5221行、datapath.v 1397行、alu_math.v 68行、
alu_log.v 69行、alu_shft.v 72行、aluamux.v 113行、alubmux.v 108行、
aluout.v 113行、extint.v 165行、machine.v 58行、y80_top.v 240行。
y80e_core.v は4行の入口（include 2本）。
全14ファイル:8198行。
元のRTLデザイン13分割はN5sと同一。hierarchy.vも元Y80eと一致。
31本のCOM、BAT、ASMはN5から変更なし。

【確認】
実際のinclude入口とhierarchy.vを読み取り、13ソースの順序と
元N5の396447バイト/ SHA256一致を確認した（入口コメント等を除く）。
44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7
これは組込み元RTLの正確な一致の検証。
Gowinのpreprocessorやゲートレベルの同一性の実測ではない。
sim/check_native_n5i.py:任意の静的な整合検証（ファイル生成不要）。
sim/run_static.sh:旧版のハッシュ検証に必要なときのみ一時ディレクトリに
展開する。合成用の入口ファイルは変更しない。
sim/run*.sh:実RTLシミュレーションはinclude path指定で直接読み込む。
今回の環境にIcarus Verilog/vvpおよびGowinなし。RTLシミュレーション、
Gowinビルド・配置配線・実機検証は未実施。

【実機】
N5は全31本PASS / Fmax56.055MHz / Setup +0.679ns / FF574 /
ALU78 / CPU LUT3697 / Logic14458 / CLS9045 / CPU setup/hold違反なし。
N5iの回路機能は同一だが読み込み経路が変わるため、Gowinの
自動命名や最適化・配置配線で数値が変わる可能性を残す。
Place Option=0で合成に成功→CPU54MHzのsetup/hold確認。
RUNNOW.BAT 31本・MSX-DOS、SofaRun、Space Manbow、Z80BENCH。
新規COMなし。従来SDカードを使用。
Timing Reportとimpl ZIPを取得。
合格の場合「N5i すべてPASS」と入力してください。

【残工程】
N5i移行確認→N6 CPU回路・Fmax最適化→e14 ADL割込み→
e15 MADL・ミックスモード仕上げ。
