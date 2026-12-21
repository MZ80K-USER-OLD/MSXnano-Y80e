Y80e N0 — Tang Nano 20K ALU比較（合成・配置配線専用）

A_split: 16bit + 上位8bit carry select の代表モデル。e12d RTLそのものではない。
B_inferred: 24bit連続加算式。中間carryはsum XOR operandから復元。
C_primitive: Gowin ALU_MODE=0, I3=1, CIN/COUTを24段接続。
  e12dの合成済み.vgに同じmode/端子の加算セルがあることを確認した。
  プリミティブの動作はGowinの公式シミュレーションライブラリで要確認。

3案とも加算/減算を共通の補数加算で実装。cinは加算時carry、減算時borrow。
c[4:0]はC24,C16,C12,C8,C4（生carry、減算時は反転するとborrow）。
z,vは24/16/8bitのゼロ、符号付きoverflow。符号はyの23/15/7bit。
INC/DECはb=1, cin=0で実現。CPU固有のフラグ更新、H、DAA等は対象外。

手順:
1. A_split/A_split.gprj, B_inferred/B_inferred.gprj,
   C_primitive/C_primitive.gprj を順にGowin IDEで開く。
2. Device GW2AR-LV18QN88C8/I7、GowinSyn、Top=top、Place=0、Route=0、
   Timing Driven=True、IO register co-location無効、Retiming=noneを確認。
   3案とも同じ設定。SDCは100MHz(10ns)、MCPなし。実機27MHzとは別の評価制約。
3. Run All。各implフォルダを個別にZIP化して返送。
   特に .vg、syn.rpt.html、rpt.txt、.tr、timing_paths、process_config.json。
4. Fmaxだけでなくa_reg/b_reg/sub_reg/cin_reg -> result_regの経路を比較。
   シリアルI/O経路が最悪パスの場合、ALU経路の値を別に取得する。
   inspect_alu.py <合成.vg> でALU数、論理CIN/COUTチェーンを確認可能。
   物理専用配線の使用はTiming ReportとFloorPlannerで別途確認。
5. 必要なら全案でPlace=2でも再ビルド。設定は混在させない。

注意: このプロジェクトはMSX用ではなく、FPGAへの書き込み不要。
ピンは既存MSXnano CSTのclk(4),s1(88),s2(87),led0(20)を流用。
I/Oは合成でALUが消えないための観測用。リセットなし。実機動作試験用ではない。

検証: python check_model.py は100048算術モデルベクトルPASS。
RTLテストベンチtb.v同梱（合成対象外）。例: iverilog -g2012 -s tb -o test A_split/alu24.v tb.v
vvp test。Bも同様。CはGowin公式ALUシミュレーションモデルを追加すること。
この環境にはRTLシミュレータ/Gowinがないため、RTLシミュレーション・合成・配置配線未実施。
A/B/Cの面積・タイミングは未測定。単体結果をCPU全体に直接外挿しない。
