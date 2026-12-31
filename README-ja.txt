v0.5.0n13a — Registered opcode-class predecode (N12c3 base)

【基準】N12c3（2026-12-31 実機 RUN12C3.BAT 58本PASS）。
N12c2 TRAPは保留。N12c3からのみ適用する。

【目的】54MHz CPUのクリティカル経路の論理段数、ファンアウト、配線負荷の改善。
N12c3の同じクロックのTiming Report: Fmax 55.590MHz、最小setup slack +0.530ns。
CPUコア内のopcode_pair[2]からa_de24_reg[19,21] CEまでの最小slack +0.541ns。
上位DE CE、メモリアドレス CE等に共通するデコード経路を対象にする。
ネットリストのn7207_s18はopcode_pair[2] AND (opcode_pair[4] OR opcode_pair[6])。
これは生のopcode下位3ビット010と等価。繰り返しIOのB2/BA/C2/CA判定にも用いられる。

【変更】2ビットのopcode_classを追加。
[0] 生opcode[2:0]==010
[1] 生opcodeがB2/BA/C2/CA
inst_regと同一のfetch/IM0取り込み、CPU CE、resetで同期。opcode=00で両方0。
page_reg、ADL、prefix_validは保持対象にしない。従来通り実行時に判定。
CONTROLの既存casexのうち31表のみ変更。194個のラベルで下位ビット判定を
共通化、11組の4-way B2/BA/C2/CA同一動作ラベルを1個に統合。
変更対象の分岐式と出力動作、優先順、デフォルト、state遷移は保持。
論理段数・配線短縮は狙いであり、Gowinの結果を保証しない。
FFはRTL上2ビット追加（最終配置のFF数・LUT数は合成次第）。

通常ALUとAddress ALUは変更なし。命令サイクル、CPUクロック、CE、MCP/SDC、
ラッパー、SDRAM、VDP、非ADL版、TRAPの保留方針は変更なし。
新規テストCOMなし。SDカード変更不要。

【適用】
1. N12c3をGit Commitまたは比較用保存。
2. 以下3ファイルを、同じ相対パスに上書きする。
   fpga/Y80e_ADL/core_src/control.v
   fpga/Y80e_ADL/core_src/datapath.v
   fpga/Y80e_ADL/core_src/y80_top.v
   3ファイルは同時に更新する。旧版と混在させない。
   changes.diffの適用やGowinプロジェクトの変更は不要。
3. Gowin ADL版、既存Include Path、Place Option=0で再ビルド。
4. MSXロゴ、MSX-DOS、RUN12C3.BAT 58本すべてPASS・DOS復帰、
   SofaRun・Space Manbow実行を確認。単独COMの二重実行不要。
5. implフォルダを取得。特に.rpt.txt、.tr、_syn.rpt.html、.vg。
   Fmax、setup/hold slack、Logic/CLS/LUT/FFをN12c3と比較。
   失敗時は最初のFAILを記録しN12c3へ復帰して比較。

【ローカル検証】
check_native_n13a.py <N12c3のルート> <N13aのルート>
実際のcontrol.vの全172個のcaseを比較。
31表の195分岐、710,400 opcode/page/分岐条件比較で完全一致。
全256オペコードの新フラグの真理値、reset値、同一取り込み条件、
control全分岐の動作、その他RTL、3ファイル接続を確認。
RUN12C3.BAT、58 COMは不変。差分の適用と上書きファイル一致確認。
静的検査であり、HDLコンパイル、実RTLシミュレーション、Gowin合成、
配置配線、実機動作はこの環境では未実施。
simは任意の検査用。Gowinプロジェクトへの追加不要。

【次の工程】
N13a: 合成・実機58本とタイミング比較（今回）
N13b: 24bit上位レジスタCEの共通化・削減
N13c: state_nxt / tran_sel経路の共通化
N13d: Address ALU入力選択の整理（通常ALUと分離を維持）
N13e: ラッパーの読出しデータ経路改善（CPU側だけで不十分な場合）
N14: Z80BENCH/BASIC性能測定・互換性総合検証
v0.5.0: 正式版（TRAPは未実装・保留と明記）
N13b以降は実測により不要なものを省略・順序調整する。
