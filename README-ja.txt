Y80e ADL v0.5.0e12 — Native ADL LEA / PEA / extended register indirect LD（実機検証待ち）
基準: COMMIT済み v0.5.0e11（ADL 28本・MSX回帰実機PASS）

【残工程（現状28/38本実機PASS）】
今回 e12: LEA 10形式、PEA 2形式、拡張LD 30形式。
  新規実機対象 ADL18 / ADL18P / ADL19（既配布バイナリ）。合格後31/38。
e13: 混在モードCALL/RET・モード/幅プリフィックス（ADL20S, ADL20C）。33/38。
e14: ADL割込み IM1/IM2/NMI（ADL22I, ADL22V, ADL22N）。36/38。
e15: MADL・混在割込み（ADL23A, ADL23Z）。38/38。
v0.5.0: Zilog標準eZ80の全命令・幅・メモリ・フラグ・割込み仕様との照合、
        未カバー命令（ブロックI/O拡張など）、実機回帰、BASICベンチ、
        リソースとタイミングの最適化。38本合格だけで全仕様適合とはしない。
その後: SDRAM先読み・キャッシュ（別ブランチ推奨）。

【今回の実装】
・対象はADL=1かつ幅プリフィックスなし。
・LEA: ED02/03/12/13/22/23/32/33/54/55。既存のALUOP_ADSで下位16bit、
  インデックス用符号付きアドレス加算の上位byteを共用し、IF1Bの既存書戻し
  ld_regfと同期してBCU/DEU/HLU/IXU/IYUを更新する。
  元のソース選択をpage_reg[0]から登録済みALUA_IYへ変更。
  EDページでもIX/IYを正しく選択し、DD/FD/DDCB/FDCBの既存選択と一致させる。
・PEA: ED65/66。既存のPUSH用stack_loop/stack_thirdとSPL更新回路を共用。
  24bit符号付き実効アドレスのU/H/Lの順で3byteを積み、SPLを3減算。
  スタックメモリの最終配置はlittle endian、SPSは変更しない。
  元のADR2のALUB選択表にはED65/66のDINとTMPの重複があった。
  符号付き変位を選ぶ先行DINを残し、後続の重複TMPだけを削除。
  これによりVerilogの先行一致動作を維持しつつparallel_caseの曖昧さを除く。
・拡張LD: BC/DE/HL/IX/IYと(HL)/(IX+d)/(IY+d)の読出・書込30形式。
  ED 07/17/27/36/37, 0F/1F/2F/3E/3F。
  DD/FD 07/17/27/31/37, 0F/1F/2F/3E/3F。
  既存の絶対アドレス3byte転送のabs_rr_loop/abs_rr_thirdを共用するが、
  abs_rr_opcodeには含めず、余計な24bit即値取得を起こさない。
  初回アドレスはHLまたはIX/IY+d。次の2byteは既存の下位加算を利用し、
  以前の外部アドレス上位byteとFFFF/FFFEの境界判定を用いる。
  上位byte+1は境界判定と並列計算し、結果を選択する。
  下位16bitは旧書戻し、高位8bitは3byte目で書戻し。
  64KB境界および16MB modulo境界でキャリー/借りを処理する。
・新規マイクロステートなし、新規レジスタFF宣言なし。
  LEAは既存シーケンスのサイクル数を変えない設計。
  PEAと拡張LDは3byte目のため既存2状態を1回再使用。
  Z80モードの追加ループは発生させない（PEAの重複デコード修正を除き
  既存controlの表は不変）。幅プリフィックス付き新命令は後工程。
・合成対象の変更はfpga/Y80e_ADL/y80e_core.vのみ。
  通常版、CPU wrapper、SDRAM、PLL、54MHz、SETUP=5、GAP=4、SDC/MCP不変。
  SDC例外拡大は行わない。合成結果のLogic/FF/タイミングは要確認。

【適用手順】
1. COMMIT済みe11を基準にZIP内のfpga/Y80e_ADL/y80e_core.vを上書き。
   またはリポジトリルートで git apply --check changes.diff
   の後に git apply changes.diff（両方の適用方法を併用しない）。
2. ADL版Gowinプロジェクトを同条件で合成・配置配線。
3. MSX-DOS起動、SofaRun起動、Space Manbowプレイ確認。
4. tests/RUNNOW.BATだけSDカード上で更新して実行（31本）。
   COMは事前配布済みと同一。新規COMの作成・コピーは不要。
   ADL18: LEAの正負変位・バンク境界・転送先の確認。
   ADL18P: PEAのスタック順序・24bitアドレス・DOSへの復帰。
   ADL19: BC/DE/HLとHL/IX/IY間接アドレスの3byte転送と境界・周囲データ確認。
   ADL19の既配布版はBC/DE/HLの18形式を重点確認するもので、
   追加したIX/IYデータ転送12形式はデコード表と演算モデルの確認のみ。
   これらも最終全命令検証の対象とする。
5. Timing/Resource Report付きimplフォルダをZIP化。
   e11基準: CPU Fmax 56.415 MHz、CPU同一クロックSetup slack +0.793ns、
   CPU setup/hold違反0、CLS 8897/10368 (86%)、CPUコア LUT3175/FF532、
   BSRAM 42/46。目標はCPU Fmax >=54MHz、同一クロックsetup/hold違反0。
   不合格時はMCPを広げず、上位バンク加算とアドレスMUXのパスを見直す。
   CPU以外の既存クロスドメイン制約は別課題として評価する。

【作成側の検証】
・既存デコード表でLEA 10、PEA 2、拡張LD 30形式の状態・バス・低位書戻しを照合。
・4096ページ/オペコード組合せの拡張LD/LEAの選択、宛先を確認。
・65536下位ワード×256変位=16777216通りの符号付きアドレス算術モデルPASS。
・65536下位アドレスの3byte転送位置、3633 PEAモデルの順序/アドレスPASS。
・ADL18/18P/19の独立命令モデルと既存静的検証を再実行PASS。
・sim/tb_com.vにLEA結果・PEAスタック・拡張LD 3アドレス・フラグ監視を追加。
・Icarus Verilog/vvpがこの開発環境に無いため、実RTLコンパイル/シミュレーション、
  Gowin合成・タイミング、実機動作は未実施。モデルPASSは実機PASSではない。
・sim/results_static.txtに静的検証と算術モデルの実行結果を収録。
  sim/run.sh と sim/run_wrapper.sh に既存31本を設定。
・Git差分適用、ZIP整合性、31本のCOM/ASMの既配布版との一致を確認。
  不具合発生時はCOMMIT済みe11へ戻す。

参照: Zilog eZ80 CPU User Manual (UM007715-0415)。
https://www.zilog.com/docs/UM0077.pdf

旧core SHA256: 3625c212bd05152c43bea5d65275630e40a0120d5fb21227c4b93d683cd47743
新core SHA256: 84a9ef1c1b240925f68e8e8e64a08ae472050a6b9a5cb5fe6eebb27889f3f95e
