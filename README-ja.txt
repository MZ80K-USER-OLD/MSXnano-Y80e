Y80e ADL v0.5.0e12c — 16bitと24bitのレジスタ書込み先選択を共用
基準: 実機検証済みv0.5.0e12b（Gowin成功、MSX-DOS、RUNNOW.BAT 31本全PASS、
SofaRun/Space Manbowプレイ、Timing Report確認済み）。未COMMITなら先にe12bを保存。

【e12b実測基準】
CPU Fmax 54.115MHz、54MHz同一ドメインsetup余裕 +0.039ns、setup/hold違反0。
CPU LUT3514/FF554、Logic14256、CLS9004/10368 (87%)、BSRAM42/46。
e12aの最悪パスのBCU D入力は新レポートの最悪パスではなくなった。
e12bの最悪CPUパスはinst_reg[4] -> alternate DEUのCE。
CPU以外のクロスドメイン違反はsetup50/hold40。例外を追加して隠さない。

【方針】
ADLを独立したCPUのように実装せず、既存Y80eの16bitレジスタと制御の上位byte拡張にする。
1) 下位16bit書戻しのwr_addr（既存WREG制御信号）からBC/DE/HL/IX/IYを選択。
   その同じ選択を上位8bitの書込み許可に接続する。
   INC/DEC、ADD/ADC/SBC、LEA、ブロック更新、EX(SP)が対象。
   8bit書込みやMLTを長さ拡張扱いしないよう、既存の命令種別・幅・WAIT条件を保持。
2) LEA専用のlea_dest、算術用upper_regular_dest、ブロック用の個別宛先選択と
   優先MUXを削除。データ選択はe12bの命令種別方式を維持。
3) 3byte即値・メモリ・POPは上位byteが下位16bitより先に書き込まれる。
   このため同一サイクルのwr_addrを直接共用すると誤動作する。
   既存のabs_rr_destを即値ロードにも適用し、共通のrr_transfer_selを
   上位byteのロードとストアの双方で使用。SPは従来の専用経路、AFはダミーbyte。
   書込みタイミングを移動しない。既存のEX DE,HLの交換優先も保持。
4) 下位16bit ALUとキャリー候補、PC/SPS/SPL更新、CONTROL表、外部バスは変更なし。
   上位レジスタのD入力選択はe12bのまま。
   追加FF宣言なし、追加実行ステートなし。Z80の基本2クロック方式維持を設計目標。

【適用】
合成対象の変更はfpga/Y80e_ADL/y80e_core.vのみ。
e12bをCOMMIT後、同じ位置へ上書きするか、
リポジトリルートでgit apply --check changes.diff、git apply changes.diff。
いずれか一方のみ。通常版、54MHz、SETUP=5、GAP=4、SDC/MCPは変更しない。
Gowin ADL版ビルド、MSX-DOS、SofaRun、Space Manbow、
既存RUNNOW.BATの31本全PASS、Timing/Resource Report取得。
COM/BATは既配布e12bと同一。SDカードへの新規コピー不要。

【評価】
最低条件: 54MHz同一ドメインsetup/hold違反0、31本とMSX回帰全PASS。
目標: e12bよりCPU LUTとCLSを削減、54MHzの余裕を回復（できれば56MHz以上）。
共通選択回路が物理配線・ファンアウトにより遅くなる可能性もあるので実測で判断。
不合格ならe12bへ戻し、制約を緩めない。

【新規検査】
sim/check_e12c.py: WREGの実RTL定数と既存のデコード表を読み、
65536 opcode/page/mode/width、524転送選択、10848状態/WAIT/ld_ctrl/third-byte/bankモデル
（3584同時ペア更新・552先行byte更新）、132実WREG表項目を照合。
データ経路はe12bを保持し、書込み先と書込みタイミングの等価性を重点確認。
sim/tb_com.v: 旧版の宛先選択と新共通選択の比較モニターを追加。
RTL全体の形式等価証明ではない。RTLコンパイル/シミュレーション、Gowin合成、実機未実施。
既存静的検査・算術モデル・独立命令モデルを含むsim/run_static.shは全て終了コード0。
静的検査の実行結果はsim/results_static.txtを参照。

【残工程（31/38本実機PASS）】
e12c: 16bit/24bit書込み先選択共用（今回）
e13: 混在モードCALL/RET・幅プリフィックス（ADL20S, ADL20C）
e14: ADL割込みIM1/IM2/NMI（ADL22I, ADL22V, ADL22N）
e15: MADL・混在モード割込み（ADL23A, ADL23Z）
v0.5.0: 全命令・幅・フラグ・割込み仕様照合、未カバー命令、実機回帰、性能測定。
その後: SDRAM先読み・キャッシュ（別工程）

旧core SHA256: eac27175313a8ae4665c1125ae2e46ccd29ecafd0bf15b1b8debc53daaf85456
新core SHA256: ec9efeeb70e17bc7276101275a470503a2b0b582cdcc28ff86cf5fba9e1915dc
