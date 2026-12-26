v0.5.0n7b1 — CPU Address/PC one-hot AND-OR selection
基準: 実機全31本PASS、MSX-DOS・SofaRun・Space Manbow・Z80BENCH動作確認済みのN7b。
上書き前にN7bをGit Commitして保存すること（Commit済みの報告は未確認）。

【CPU限定の変更】
元のY80のデータ選択と同様に、排他的な1bit選択信号で入力バスをAND、
並列ORで合成する。優先順位はバスの各bitではなく選択信号で処理する。
対象は次の4か所。
1. PC上位バイト書き込み: ブロック再開、CALL/RST、RET、JP (rr)、JR、
   通常ADLの桁上がり、PC上位保持、MBASEの8種類。
   既存の5優先要求を排他的にし、通常更新の3種類を選択する。
2. 24bit Address ALU出力: 24bit加算結果、Aパス、Bパス。
3. アドレス上位バンク: ネイティブ和、境界補正値、元バンク。
4. メモリアドレス出力: 3バイト転送、EX (SP)の+2、POP追加サイクル、
   通常アクセス。異なる選択でも同じ入力となる上位バンク/+2を共用。

元の要求が重複しても既存優先順位を維持する。全要求なしの場合も旧既定値。
PCの直接JP確定・3バイト即値読込中の分岐、PC/SPの更新CE、算術器、
64KiB境界補正、ADLプリフィックスや命令デコード、ALUOUT、
マイクロシーケンス、CPUのクロック数、WAIT/CE、VDP、SDRAM、ラッパー、
SDC/マルチサイクル制約、非ADL版、プロジェクト設定は変更なし。
新規レジスタなし。新規テストCOMなし。
変更FPGAファイルは datapath.v のみ。分割Verilog/include方式のまま。

【適用】
1. N7bをGit Commitで保存する。
2. ZIP中 fpga/Y80e_ADL/core_src/datapath.v を同じパスへ上書きする。
   changes.diffは確認用。上書き後に差分を重ねて適用しない。
3. Gowin IDEでADL版をビルド。Place Option=0、既存の設定/Include Pathを維持。
4. 以下の実機検証とTiming Report/impl取得。
   sim/は任意の検証用。Gowinプロジェクトに登録しない。

【ローカル検証】
実際の変更後RTLの選択式を抽出し、二値論理モデルで優先選択と比較。
PC上位 32768、Address ALU 2048、上位バンク 32、アドレス出力 16384、
合計51232件PASS。全選択信号組合せ、全データのビットパターンを検証。
各データbitに同じAND-OR論理が適用されることを利用。
FPGA側の他ファイルと既存テストファイルはすべてバイト一致。
全新規wireが先に宣言されていることを確認。
N7b以前の算術/境界検証には変更なし。
Icarus Verilog/vvpが作業環境にないためRTLシミュレーション未実施。
sim/run_native_n7b1.sh は別環境で既存31本のCOMを実行し、
新規4か所のRTL出力と旧条件式を比較する監視を追加。
静的二値検証は4状態シミュレーション、合成、配置配線、実機を代替しない。

【評価基準：Place Option 0】
                      N7          N7b
Fmax(clock_54m)       57.688 MHz   55.229 MHz
CPU最小Setup          +1.184 ns    +0.412 ns
CPUコアLUT            3560         3868
CPUコアALU              70           63
CPUコアRegister        574          574
全体Logic            14408        14532
全体LUT              12709        12841
全体ALU               1417         1409
全体CLS               9014         8977
N7bのCPU 54MHz同一クロックSetup/Hold違反なし。
N7b最遅経路はページレジスタから上位HLレジスタCE。
今回はアドレスデータ経路を優先して変更し、CEデコードは変更しない。
GowinがAND-OR表現を元と同じLUT回路へ最適化する可能性もある。
改善有無はFmax、LUT/CLS、PC上位・アドレス出力・最遅経路の遅延で比較。
全体の別クロック経路タイミングも再確認。54MHzを変更しない。

【実機検証】
N7b Git Commit、N7b1ファイル上書き、Gowinビルド、新規合成警告なし、
MSX-DOS起動、ADL09/09S/12/13/13B(3回)、
ADL16J/16R/16C/16F/17/17C/18/18P/19/21R、
RUNNOW.BAT全31本PASS、SofaRun、Space Manbow、Z80BENCH(SofaRun経由)、
Timing Report/impl ZIP取得。新規COMは不要。

【残工程】
N7b1 CPUアドレスAND-OR評価 → N7b2 必要ならALUOUT/書き戻しMUXと
上位HL CE経路の改善 → N7c PC/SPアドレス演算や境界補正の再整理
→ N8 命令デコード/書き戻し制御の最適化 → N9 24bitネイティブ最終統合
→ N10以降 eZ80仕様照合、割込み/MADL/ミックスモード残機能
→ 最終互換性、性能、FPGA全体タイミング確認。
VDP/SDRAMのMUX変更はこのCPU実験では行わず、別工程として保留。
