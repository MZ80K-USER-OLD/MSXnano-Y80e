Y80e ADL / MSXnano v0.5.0n4a
N3dコミット済み版ベース：命令プリデコード先行実装
2026-12-23

【基準版の実機結果（ユーザー報告）】
N3d：Gowin Place Option=0、MSX-DOS、ADL09/09S/12/13、
ADL13B 3回連続、RUNNOW.BAT 全31本、SofaRun、Space Manbow PASS。
Z80BENCHはSofaRun経由で正常起動。測定値は未提供。
N3d CPU Fmax 54.217MHz、最悪setup +0.074ns、CPU setup/hold 0/0。
最悪経路 inst_reg[0] -> m_de24_reg[20] CE、配線13.850ns。
N3dのCPU LUT3530、ALU84、FF554、全体Logic14281、CLS8972。
システム全体のSTAはsetup50/hold32違反が残る。

【今回の変更】
命令フェッチで2bit×4組のone-hotプリデコード（計16bit）を
inst_regと同じposedge/ cpu_ce && ld_instで登録する。
resetでは命令00と一致する16'h1111、CE停止/ld_inst=0では保持。
命令ページ・ADL・幅・条件フラグ・状態は早期固定しない。
4bitのpage_regは従来のまま実行時に使用。
wr_addrと各フラグ制御の32個のcasex表、計1199ラベルを置換。
2bitが完全指定された部分のみone-hot指定、部分指定は従来raw。
upper_step_wr / rr_math_kind / upper_step_validでも共用。
既存のop_width、SIS/LIS/SIL/LIL、ページ遷移、ADLモード切替は不変。
ALUMATH、ALUOUT、IX/IY変位、レジスタデータ、PC/SP、ラッパー、
SDRAM、SDC/MCP、非ADLプロジェクトは変更なし。
実行サイクル追加なし。追加FF最大16個、Logic/Fmax改善は要測定。
N4bで残りの命令デコード・ADLプリフィックス経路の最適化を検討。

【適用】
ZIP内の fpga/Y80e_ADL/y80e_core.v だけをコミット済みN3dへ上書き。
独自変更は事前に退避すること。diff方式の場合はchanges.diffを
git apply --checkして適用。上書きとdiffの併用は不要。
N3d SHA256 71160cdc72fad5f492610c26c796d566cc1636295077fb6004cfab32028762af
N4a SHA256 846d48b96f17605dbc95a66926bb41b3e6b62b08872739b0c527a7a2102f03dc

【合成・実機】
Place Option=0、CPU 54MHz、既存SDC/MCPで比較。
合成ログでindex_addr_upperのUndeclared/EX3638/EX1998警告、
opcode_pair関連の暗黙宣言、信号幅、未駆動警告がないことを確認。
Python 3: python sim/check_gowin_index.py <implフォルダまたはimpl.zip>
N3dのALUOUT階層へのキャリー接続に対応済み。N3b/N3d PASS、
問題のN3c FAILを確認した（sim/results_gowin_index.txt）。
名前変化によるREVIEW時はネットリスト確認まで実機書込みを保留。
N3d正常bitstream、SDバックアップを残す。
MSX-DOS→ADL09/09S/12/13→ADL13B 3回連続PASS＋DOS復帰→
RUNNOW.BAT全31本PASS→SofaRun/Space Manbow。
FAIL、Wrong disk for file、フリーズで中断。
Z80BENCHはSofaRunから同一設定で起動し測定（任意）。
CPU Speed、Mem8bit、Mem16bitをNTSC/PALと速度設定とともに記録。
Timing Reportとimpl ZIPを提供。新COMなし、SDカード変更不要。

【こちらでの検証】
sim/check_native_n4a.py：変換前N3d全文SHA256を復元し比較。
346種×16ページ×256opcode=1,417,216件の条件照合と
ADL追加qualifierの全256opcode比較。
sim/run_static.sh：旧版の静的・数式・参照CPUモデル検査を再実施。
結果はsim/results_static.txt。テストCOM/BAT/ASMはN3dと同一。
sim/run_native_n4a.sh：実RTL control比較・既存HDL回帰用。
Icarus Verilog/vvpが利用できないため実RTLシミュレーションは
未実施。Gowin合成/配置配線とN4a実機検証も未実施。

【残工程】
N0〜N3d 完了・Git Commit済み
N4a プリデコード（今回、実機/タイミング検証待ち）
N4b 命令デコード全体・ADLプリフィックス最適化、混在制御整理
N5  PC・アドレス・SPS/SPL演算整理
N6  面積・Fmax・実行速度最適化
e14 ADL割込み IM1/IM2/NMI
e15 MADL・ミックスモード仕上げ、総合回帰
