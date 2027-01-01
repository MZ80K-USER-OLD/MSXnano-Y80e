v0.5.0n14 — Y80-style one-hot transaction and direct memory address CE
基準: v0.5.0n13d1 (Place Option=0, MSX-DOS, RUN12C3.BAT 58本全PASS,
SofaRun / Space Manbow 実機動作済み)。
N13d1をGit Commitまたは比較用保存してから適用する。

【目的】
元Y80/Y80eのワンホット制御・AND-OR選択をADL拡張部にも応用し、
N13d1のクリティカルパス（opcode_pair[14] → 制御回路 → tran_sel
→ EXTINT mem_addr_out[22] CE）を短縮する。54MHzの余裕確保が目的。
N13d1実測: Fmax 55.480MHz、Setup Slack +0.494ns、論理遅延
5.557ns、配線遅延12.200ns、Logic 14,882/20,736 (72%)、
CLS 9,086/10,368 (88%)、ALU 1,409、FF 6,540。
CPU同一54MHz領域ではSetup/Hold違反なし。異クロック領域間の
既存違反は別問題であり、今回その制約を変更しない。

【変更点】
1. y80_top.v
   ADL追加処理の多段tran_sel優先MUXを並列AND-ORに整理。
   既存の6bitワンホット転送種別を維持。
   旧版の優先順位:
   IM0 > IM2 push start/vector loop > IM2 push end >
   IM2 vector end/mixed RET restart (TRAN_RSTVAL) >
   JP追加 > LD/stack repeat > 通常CONTROL。
   同時成立しても旧版と同じ結果になる排他take信号を生成。
   TRAN_IF/TRAN_IDL/TRAN_MEMの強制選択と通常tran_sel_rawをOR。
   STOP(TRAN_RSTVAL)はraw/低優先要求を止める。上位要求は優先。
   メモリアドレスのload信号ld_mem_addrを、tran_selの再デコード
   を経由せず直接算出:
     higher_address || (!stop && (lower_address || raw_address))
   higher_address: IM0、IM2 push start/vector loop、IM2 push end。
   lower_address: JP追加、abs_rr_loop、stack_loop。
   raw_address: 通常転送種別IAK/IDL/IF/MEM/STK。
   IDLを含め従来のアドレス更新を全て維持する。
2. extint.v
   ld_mem_addr入力追加。y80_top.vとセットで上書きする必要あり。
   mem_addr_out[23:0]更新を独立したalwaysに分離。
   非同期リセット、cpu_ce、output_inh、保持、アドレスデータは
   従来通り。ld_mem_addrは常に非ゼロtran_selを意味するため、
   mem_addr_outについてのみ外側の |tran_sel 判定を除去。
   io_addr_out、メモリ/I/Oストローブ、T1、割込み応答、
   DMA、HALT、RETI、WAITの他のロジックは変更しない。

新しいFF、状態、パイプライン、CPUクロック、命令サイクルは追加なし。
datapath.v、control.v、machine.v、通常ALU/Address ALU分離、
ADL/MADL/プリフェクス、PC/SP、MBASE、I/Oアドレス計算、ラッパー、
SDRAM、VDP、非ADL版、Gowinプロジェクト/Include Path/SDC/MCPは変更なし。
TRAPは保留。広範囲のデコーダ刷新は行わない。
RTLの構造改善であり、Fmax/Logic改善の有無はGowin結果で判断する。

【適用】
N13d1から以下の2ファイルを同時に上書きする。
  fpga/Y80e_ADL/core_src/y80_top.v
  fpga/Y80e_ADL/core_src/extint.v
changes.diffは差分確認用、別途適用不要。
BASE_N13D1_SHA256SUMSは適用前の基準2ファイル、
SHA256SUMSはパッチ内の上書き2ファイルの照合用。
Gowin ADL版を従来のInclude Path、Place Option=0でビルド。
追加のVerilogファイル登録は不要。sim/はGowinプロジェクトへ追加不要。
SDカード変更不要。従来のRUN12C3.BAT一回で58本を検証する。
DOS復帰、SofaRun/Space Manbowを確認。Timing Reportおよび
合成リソース/ネットリストを含むimplフォルダを比較用に取得。
Z80BENCHは今回不要（次の性能比較時に実施する）。
不合格なら最初のFAILを記録し、保存したN13d1ビットストリームで復帰。

【静的検証】
python sim/check_native_n14.py <N13d1-root> <N14-root>
・実RTLから抽出した論理式を評価し、独立な10条件×64 raw値
  =65,536通りの新旧tran_sel、アドレス更新条件、一意選択を照合。
  rawの異常な多重ビットや要求競合も含む。
・リセット/CPU CE/出力抑止と保持/ゼロ/データ更新の524,288通り。
・y80_top / EXTINTのポート宣言と接続、他の制御文の一致を確認。
・FPGA16ファイル中2本のみ変更、テスト150ファイルすべて同一、
  RUN12C3.BATの58コマンドとCOMファイルの存在を確認。
全PASS。2値の静的検証であり、Verilogコンパイル、RTLシミュレーション、
Gowin合成/配置配線、実機検証は未実施（使用可能なHDLコンパイラなし）。
旧simスクリプトには旧RTLの文字列固定のassertが含まれるため、
今回の変更はN14用スクリプトで等価性を確認する。

【残工程】
N14: 最終回路整理・Gowin実機検証（今回）
N15: BASIC、Z80BENCH、従来Z80およびADL互換性、資源・タイミング総合評価
v0.5.0: 正式版（TRAP保留を明記）
54MHz動作に支障がなければ新たな最適化工程は増やさない。
N14が性能/資源/互換性を悪化させる場合はN13d1を採用し、次へ進む。
