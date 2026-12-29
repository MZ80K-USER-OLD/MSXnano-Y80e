v0.5.0n11b3 — Fix remaining parallel_case overlap (ED 34 / TST (HL))
===================================================================
基準: N11b2 RTL修正版（ADL25D/M全11ケースとRUN11B 37本、
ADL27V/B、MSX-DOS・SofaRun・Space Manbow実機PASS、CPU Fmax 56.306MHz）。
N11cのMADL割込みに着手する前に、デコードの残存競合を独立修正する。

【監査結果】
control.vの全172 case文中、parallel_case注記付き153表を対象にした。
状態はdefines.vの32状態、命令は256種、page_regは0～15、
opcode_pair/opcode_prefixはinst_regと同時に取得する実RTLの相関を再現。
計486,016ケース（各表の入力数の合計）を検査。
N11b: 競合24組（定義済みED page=8では3種 A4/AC/34）。
N11b2: 競合8組（実ED pageでは1種 ED34）。
N11b3: 競合0。擬似one-hot状態・プリデコードが正常な全モデル入力での結果。
同じcase項目内で同じ出力に割当てるパターンの重複は競合に数えない。
全32bitの任意入力（異常な複数one-hotやX/Z）を網羅したものではなく、
実RTLの状態到達性や動的タイミングも未証明。注記なしのcaseは優先順位を
維持するため今回の修正対象外。control.v以外の回路は監査範囲外。

【原因・修正】
DEC2のstate_nxtがED34(TST (HL))でsADR2とsIF1Bを同時に指定。
オリジナルY80e rtl/control.v（2013年アーカイブ）にも同じ重複あり:
494行目の12'b1xxx00110100 -> sADR2
606行目の12'b1xxx00xxx100 -> sIF1B
N11b2では同じ条件がプリデコード化されていた。
N11b3では後者のTST r条件1個を、ED34だけ除いた互いに排他的な3項に分割。
ED04/0C/14/1C/24/2C/3CはIF1B、ED34はADR2を維持。
正常なVerilogの先頭一致結果はページ16×命令256の4096/4096で変更なし。
命令実行のALU・アドレス計算・レジスタ・状態数・CE・MCP・SDC等は変更しない。
違反したparallel_case指示を合成が適用すると異なる状態を同時に選択する
可能性があるが、N11b2はADL24Tを含む37本がPASSしているため、今回は
観測済みの実機故障ではなく潜在的不具合の防止である。

【適用】
N11b2をGit Commit（または比較保存）後、
fpga/Y80e_ADL/core_src/control.v だけを上書き。
changes.diffは参照用。diffと上書きを二重適用しない。
他のRTL、Gowinプロジェクト、制約、非ADL版、COM/BATは変更しない。
GowinのPlace Optionは前回N11b2（比較用同条件）を維持。
sim/はPC上の静的監査用、Gowinに登録不要。
check_parallel_decode.py はPython 3で起動（リポジトリのsimから）。
旧版比較は引数にその版のcore_srcを指定して --report-only を追加できる。
check_native_n11b3.py は変更対象DEC2表の4096入力とTST7種を検査。

【実機】
追加COM/BATなし。既配布SDカードで実行可能。
MSX-DOSでADL24Tを先に単独実行（TST (HL) 4条件）。
成功後RUN11B.BATの37本を一括実行。
RUN11BにはADL24TとADL25Iも含む。通常は個別再実行不要。
ADL27V、ADL27Bは割込み回帰のため別々に実行。
SofaRunとSpace Manbow、Timing Report取得。
FAIL・フリーズ・DOS復帰失敗ならそこで停止し、表示内容を記録し再起動。
Z80BENCHは今回不要。
ローカル静的検査ログはsim/VALIDATION.txt。
RTLコンパイル/シミュレーション、Gowin合成・タイミング、実機は未実施。

【次工程】
N11b3: Gowin/実機/タイミング確認・Commit。
N11c: MADL=1の割込みフレーム、RETI.L/RETN.L、モード復帰。
N11d: 混在CALL/RET/RST、SPS/SPL切替・復帰。
N11e: IM0、NMI/IM1/IM2全モード・境界監査。
N12: 命令網羅・互換性・性能・面積・Fmaxの総合評価。
正式版: 対応範囲と未検証項目を明記。

補足: 古いN10専用チェックはN10aで変更済みのopcode maskの完全一致を
要求するため、N11b2/N11b3双方で同じ箇所で停止した。N10b以降の
現行回帰チェッカーおよびTST専用検査はPASS。ログに両方を記録した。
