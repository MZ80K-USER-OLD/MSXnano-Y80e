v0.5.0n10 — Native ADL TST (HL) / conventional block I/O addressing

【基準】
v0.5.0n9: Git Commit済み。Gowinビルド、MSX-DOS、RUNNOW 31本、
SofaRun、Space Manbow実機検証成功。
CPU Fmax 57.542MHz、CPU54MHz Setup余裕+1.140ns、CPU Setup/Hold違反0/0。
CPU LUT 3606、FF 581、ALU 63。全体Logic 14302、LUT 12611、CLS 8986。

【実装】
既存のY80e命令制御表は維持。変更RTLは datapath.v だけ。
1. ED 34 TST A,(HL): 既存ADR2のHLアドレス上位選択に追加。
   8bit AND/フラグ演算とA非書込の制御は既存のまま。
   data_longに応じて24bit/16bitメモリを選択する。
2. ED A2/A3/AA/AB/B2/B3/BA/BB (INI/OUTI/IND/OUTD/INIR/OTIR/INDR/OTDR)。
   ED 82/83/8A/8B/92/93/9A/9B (INIM/OTIM/INDM/OTDM/INIMR/OTIMR/INDMR/OTDMR)。
   命令取込と同じCEでop_io_blockを登録する。ADL=1、EDページ、
   幅プリフェクスなしの場合のみ有効。
   既存のHL 16bit書き戻し・24bit ALUMATH上位laneを共用し、
   HLがFFFF/0000をまたぐ場合もHLUを更新。
   B/Cは8bit操作、BCU/DEUは維持。メモリ側HLのbankを既存Address
   ALU/メモリブロックbank選択へ合流。I/Oアドレスは従来の16bit
   EXTINT出力を維持。繰り返し終了/再開のPC上位選択も共用する。
   制御表、追加シーケンス/実行クロック、ALU、MUX方式、SDC、CPU
   ラッパー、SDRAM、VDP、クロック、非ADL版に変更なし。
   追加FFは派生命令デコード1bit（合成後の実数は要確認）。
3. 未実装/未検証: ブロックI/Oの幅プリフェクス付き形式、RX系4命令、
   2系8命令、Zilogと旧Y80eのフラグ細部の差異、割込みでの再開、
   完全なeZ80互換性。N10ではこれらを完了とはしない。
   参考: Zilog eZ80 CPU User Manual UM007715-0415, TST/INI/INIM/OTIM。

【適用】
N9のコミットから ZIP の fpga/Y80e_ADL/core_src/datapath.v を
同じ場所に上書き。changes.diff は比較用で適用不要。
Include Path、プロジェクト設定、Place Option=0、SDCはN9のまま。
sim/ は任意のローカル検証でGowinプロジェクトへ登録しない。

SDカードへ tests/ADL24T.COM、tests/ADL24I.COM、tests/RUNNOW.BAT
（更新した33本用）をコピーする。既存の31本は変更なし。
RUNNOW.BATを1回実行し、全33本のPASS・DOSプロンプト復帰を確認。
各COMを別々に重複実行する必要なし。
ADL24T: TSTのZ/S/C、A不変、長短幅、MSX/非MSX alias。
ADL24I: native ADLの入出力16命令、HLの64KiB境界、B/C/BCU保持。
A8のPPI読み出しとA0のPSGレジスタ選択のみ（A1データ書込みなし）。
移動ポート出力繰り返しは安全のためB=1で実行。出力データ自体の
外部観測、移動ポート出力の複数回連続動作は実機テスト対象外。
前半で予約COM領域へのalias安全確認をし、失敗なら境界試験に
進まない。既存テストと同じくprivate RAM bank 01-03 が必要。
テスト中は割込み禁止、最後にDOSへ復帰する。
実行が止まる場合はリセットしN9へ戻して比較する。

【ローカル検証済み】
実際のcontrol.vのケース表を読み、ED 34のアドレス/AND/フラグ
制御と16ブロックI/Oのメモリ起動/HL書戻し/反復PC経路を確認。
opcode/page/ADL/prefix 16,384組、HL算術199,680組、
repeat PC算術2,048組のモデル確認PASS。
既存N7b1 51,232組、N7c1 271,360組の静的回帰チェックPASS。
N9の45,056組の検証は基準N9で再実行したもので、N10全体の等価証明
ではない。既存31 COM/ASMはbyte一致、33本重複なし。
新規2本のCOMとDB/DW ASMを個別に再構築して全byte一致を確認。
Icarus Verilog/vvpなしのためRTLコンパイル/シミュレーション、
Gowinの合成/配置配線/タイミング、ハードウェア実機は未実施。
同梱sim/run_native_n10.shはIcarus環境で試行する任意スクリプト。
新規監視コード自体も未コンパイル。静的検証は実機PASSの代替でない。

【比較目標】
既存54MHzクロックに対してCPU Setup/Hold違反0/0維持。
基準 CPU Fmax 57.542MHz、Setup余裕 +1.140ns。
CPU LUT/FF/ALU、全体Logic/CLS、クリティカルパスを比較。
N10は命令機能追加でありFmax改善を保証しない。
Z80BENCHは最終性能測定時に実施。

【残り工程】
N10実機評価 → N10a 残ED I/O命令・幅prefix/flag整合性・残命令仕様確認 →
N11 mixed ADL CALL/RET/割込み（MADL、IM1/IM2、NMI）と段階テスト →
N12 総合命令互換・境界/互換回帰・最終性能/面積/タイミング評価。
N10a以降の進行は結果を確認して調整。VDP/SDRAMは別工程。
