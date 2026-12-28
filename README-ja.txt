v0.5.0n11a — Native ADL IM1 / NMI entry and RETI / RETN

【基準】N10bはGit Commit済み、Gowin/実機35本/SofaRun/Space Manbow PASS。
N10b 54MHzドメイン Fmax 54.281 MHz、Setup +0.096 ns、Setup/Hold違反0/0。
最悪経路はstate_reg[0]→abs_rr_loop→stack_loop→EXTINT。
CPU LUT3681, FF608, ALU63、全体Logic14377, CLS8967, BSRAM42。
VDP/SDRAM間Setup/Hold違反は別工程で対応する。

【実装範囲】永続ADL=1、MADL=0、幅プリフェクスなしのネイティブ割込み。
- IM1/NMI受付からINTRページで既存CALL/RSTと同じ3バイトPUSH経路を使用。
  SPL-1へPC[23:16]、SPL-2へPC[15:8]、SPL-3へPC[7:0]。
  入口はIM1=000038h、NMI=000066h (MBASEによらずbank 00)。
  SPSは変更しない。SPL 64KiB境界では既存SPL上位byte増減を利用。
- ED 4D RETI / ED 45 RETNは既存RETの3バイトPOP経路を使用。
  低、中、上位の順に読み込み、SPLを3増やしPC24へ書戻す。
  IEF1/IEF2とRETI信号の処理は既存制御を維持。
- 割込み/復帰クラスは既存の命令・ページ登録デコードに追加。
  op_iret と page_is_intr の2個のFFを追加。追加状態番号なし。
  追加メモリバイト分のみ既存WR1A/BとRD2A/Bを繰り返す。
- Z80短モードおよび通常命令の制御、既存Address ALU、PC保存方式、
  CPU CE、外部バス、ラッパー、SDRAM、VDP、SDC、非ADL版は変更なし。
- ネイティブIM2、IM0、MADLモードの割込みフレーム、混在CALL/RET/RST、
  Iレジスタ拡張は今回の実装対象外。後続工程へ。
参考: Zilog eZ80 CPU User Manual UM007715-0415, p.37-43, p.73.
https://www.zilog.com/docs/UM0077.pdf

【適用】N10bから以下2ファイルのみ上書き:
  fpga/Y80e_ADL/core_src/datapath.v
  fpga/Y80e_ADL/core_src/y80_top.v
changes.diffは比較用。Include PathやGowin設定は前版のまま。
Place Option=0を維持。sim/は任意検証用でGowinに登録不要。

【SDカード】
  tests/ADL26R.COM
  tests/RUNNOW.BAT
を更新。既存35本は無変更。RUNNOW.BATを一度実行して36本すべてPASSを確認。
ADL26RはDI中に人工の3バイト復帰フレームを組み立てるテスト。
RETI/RETNのPC上位byte、SPLの64KiB境界、SPS不変を検査する。
私有バンク01/02/03を使用。バンク00の同じ低アドレスにはFAIL用スタブを置く。
事前にバンク/aliasを確認。SPLは検査後に保存値へ復元。
BIOSの0038h/0066hや割込みベクタ、I/Oの書換えは行わない。
native IRQ受付・NMI/反復中断まで確認するCOMではない。
FAIL/停止時は最初のFAILを記録しリセット、N10bへ戻す。

【ローカル検証】
既存N7b1, N7c1, N10b静的回帰PASS。
N11a 新規デコード262144組、INTRページ全256opcodeの既存制御表、
RETI/RETNの追加サイクルとスタック境界モデル12288組PASS。
新規ASMを別の簡易パーサーで再構築しCOMと一致。新規COMはRUNNOW末尾に追加。
旧35本すべてのCOM/ASMはbyte一致。
sim/tb_native_irq.v: ADL IM1/NMIをLDIR実行中に注入する4ケース。
幅プリフェクス、MBASE≠0、PC/SPL境界、NMIの割込み許可状態を含む。
Icarus Verilog/vvp等が利用できないためRTLコンパイル/シミュレーション未実施。
実際の割込み受付、復帰、Gowin合成、Fmax、実機は未確認。
sim/run_native_n11a.shはIcarus環境の任意検証用。未実行の試験スクリプト。

【残り工程】
N11a: 実機36本回帰、タイミング確認。IRQ/NMIベンチの実行環境があれば検証。
N11b: ネイティブIM2 24bitベクタとIレジスタ、実機割込み中断・復帰。
N11c: MADL混在モードの割込みモードbyte、RETI.L/RETN.L、
      混在CALL/RET/RST、IM0の仕様対応（必要に応じて段階分割）。
N12: 命令網羅性監査、境界互換回帰、面積・Fmax・Z80BENCH。
正式版: 未検証項目を明確にし、安定版を確定。
