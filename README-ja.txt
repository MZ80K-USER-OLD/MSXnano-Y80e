v0.5.0n12c3 — MADL RST frame completion (TRAP deferred)

【基準】N12c1（実機認証済み、RUN12C1.BAT 57本PASS）。
N12c2 TRAPパッチは保留。適用しない。N12c2を適用済みならN12c1に
戻してから適用（datapath.vとy80_top.vを両方復元）。

【修正】
1. MADL=1の無接頭RSTでも、従来のmixed_rst経路を選ぶ。
   通常のRSTの宛先幅はADLに従い、RST前後のADLは変化しない。
   ADL=0: SPSにPC[15:0]、SPLに02h。
   ADL=1: SPLにPC[23:0]、SPLに03h。
   明示的なRST.S/Lは従来の接頭辞・退避処理を維持。
2. mixed CALL/RSTのWR1B反復と通常3バイトWR1B反復を排他にする。
   N12c3で新しくmixed化されたRST、およびmixed IM0 CALL/RSTの
   二重反復を防ぐ。通常CALL、MADL=0の通常RST、通常PUSH/POPは変更なし。

Zilog eZ80 CPU User Manual UM007715-0415 p29-30 (RST), p34
(Mixed-Memory Mode Applications), p39-40 (IM0), p75 (RST summary)。
https://www.zilog.com/docs/UM0077.pdf
TRAP、未定義命令、割込ベクタ形式、既存割込・命令デコード表は変更なし。
通常ALU、Address ALU、約2クロック単位の基本実行、クロック、MCP/SDC、
ラッパー、SDRAM、VDP、非ADL版、Gowinビルド設定は変更なし。
MADL RSTで必要となる追加スタック書込みのみ増える。

【適用】
N12c1をGit Commitまたは保存してから次の1ファイルを相対パス通りに上書き。
  fpga/Y80e_ADL/core_src/datapath.v
changes.diffは差分確認用。適用不要。
Gowin ADL版、既存Include Path、Place Option=0でビルド。
SDにtests/ADL34R.COMとtests/RUN12C3.BATを追加。
前57本は既存のものを使用（全バイナリ一致確認済み）。
RUN12C3.BATだけを一度実行し、58本の全PASSとDOSプロンプト復帰を確認。
ADL34Rは8種類のRST×無接頭/LIL×MADL=0/1の32ケースを検査。
PC/退避バイト順/モードバイト/SPL境界/正しいベクタ/RET・RET.Lでの復帰。
FAIL CASE=01..20は16進のケース番号。ASMのcase名を参照。
CASE=F1..F4はMBASE・private bank分離・ベクタ設定の前置検査。

【安全上の備考】
ADL34RはMBASEを01に設定、bank00がMSX空間から分離されていることを
COM予約バイトで確認後にのみ、private bank00の00..3Fを退避して8ベクタを
一時設置。終了時に元バイト、SPL、MADL=0、MB=0、ADL=0へ復元。
MSX BIOSベクタへ意図的に書き込まない。短い宛先のRSTは実機テスト対象外
（MSXベクタを変更しないため）。CPU単体シミュレーション用テストに含む。
未知のRTL不具合時の予期せぬメモリ書込み・停止は完全には排除できない。
SDのバックアップを推奨。最初のFAIL表示を記録。フリーズ時はリセットし
N12c1のビットストリームへの復帰で切り分ける。

【ローカル検証】
実際のRTLの述語比較81,929組、mixedフレームモデル2,520組、
8 RST+CALLのCONTROL表、COM独立組立・全32ケース、58本重複なしPASS。
独立命令モデルで正常32ケース、モードバイト欠落・PC不正・誤ベクタ・
バンクaliasの注入に対するFAIL検出と復元を確認。実RTL動作ではない。
旧N12/N12b/N12c1の機能静的回帰はPASS（過去の版固有の完全一致検査のみ
現在の版に適用できないため除外。N12c1対N12c3の全RTL比較はPASS）。
Icarus Verilog/vvpがないため、HDLコンパイル、RTLシミュレーション、
Gowin合成・配置配線、実機を未実施。sim/は任意検証用でGowinへは追加不要。
run_native_n12c3.shは全ソース・従来57 COM・RUN12C1.BATがある
プロジェクトで実行する。CPU単体ベンチ96ケースは未実行。

【残り工程】
N12c3: 実機58本・CPUタイミング評価。必要に応じてmixed RST修正。
N13: CPU回路規模・Fmaxの改善。N12c1 CPU Fmax=54.414MHz、余裕+0.141ns。
N14: BASIC/Z80BENCH性能測定、互換性総合検証。
v0.5.0: 正式版。TRAPは未実装・保留として仕様に明記。
