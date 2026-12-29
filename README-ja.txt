v0.5.0n11e — IM0 interrupt opcode dispatch
=========================================
基準: v0.5.0n11d1 (ユーザー実機 RUN11D1 40本・IRQ 4本 PASS)。
N11d1 Place Option=0: CPU Fmax 57.596MHz、setup slack +1.156ns、
CPU setup/hold違反0、Logic 71% (14648/20736)、CLS 87% (9021/10368)。
CPU54MHzの制約、MCPを保持する。

【変更】
IM0の割込み応答時に RST 00/08/10/18/20/28/30/38 と CALL CDh を
識別し、受理したopcodeを既存のMAIN命令デコーダに投入する。
その他の247種類のopcodeはNOP扱いとしスタックを変更せず、
元のプログラムの読み出しに戻る。割込み許可フラグはクリアする。
IM0のCALLターゲットoperandは現実装のバス契約として割込み時PCの
メモリから読み込む (2または3byte)。eZ80実チップとの外部バス
サイクルレベルの同一性は未検証。
MADL=0: ADL=0のときSPS/2byte、ADL=1のときSPL/3byte。
MADL=1かつ有効opcode: ADLへ移行し、SPLに元のPC (2/3byte) と
モードバイト (02h/03h) を既存混在CALL/RST処理でpushする。
RET.L/RETI.L等、対応する混在復帰命令に接続する。
IM1/IM2/NMI既存経路、通常ALU・Address ALU、MLT、Z80命令の
通常デコードは維持する方針。新規状態番号なし。IM0専用の追加保持bitは
im0_mixedのみ。既存のモード保存bit・push phaseを共用。
非ADL版、ラッパー、SDRAM、VDP、SDC/MCP、CPU CE、クロック、
Gowin設定を変更しない。RTL変更はdatapath.vとy80_top.vのみ。
合成によるタイミングと実動作は未確認。

【適用】
1. N11d1 Git Commitで基準保存。BASE_SHA256SUMSで基準RTL確認。
2. fpga/Y80e_ADL/core_src/内のdatapath.v、y80_top.vを同じパスへ上書き。
   changes.diffは差分参照用。上書きとdiff適用を併用しない。
   sim/やtests/はGowinに登録しない。
3. Gowin Place Option=0でビルド。新規警告、54MHz CPU setup/hold、
   CPU Fmax、Logic/CLS、DSP、最長経路を取得。
4. SDカードにtests/ADL29I.COMを追加。RUN11D1.BATは更新不要。
   既存COMは変更なし。
5. MSX-DOSでRUN11D1.BAT (40本)を実行しすべてPASS・DOS復帰。
   バッチ外ADL28V、ADL28S、ADL27V、ADL27Bをそれぞれ実行。
6. ADL29Iを単独で実行。PASS・DOS復帰を確認。
   通常DOSのZ80/MADL=0/MBASE=0で実行。BIOSのJIFFYを観察し、
   IM1の割込み発生を先に確認してからIM0で次の割込みを待つ。
   JIFFY/割込みベクタ書換えなし、HALTなし、タイムアウト設置。
   正常終了・検出した失敗時の両方でIM1へ復帰する。
   CPU不具合などでフリーズする場合はリセットしてN11d1に戻す。
   ADL29I FAILの文字列やフリーズ位置を記録する。
   N11d1合成ネットリストで、IACK=1かつIO=0の8bitがFFhである
   ことを確認済み。この実機COMはFFh経路のみを検証する。
7. SofaRun、Space Manbowを起動・プレイ。Timing Report取得。
   Z80BENCHは性能比較時にまとめる。

【検証】
sim/VALIDATION_N11E.txt: 既存静的回帰 PASS。抽出IM0述語12,288条件、
既存CALL/RST制御表、新しいモード接続、独立frame/stackモデル
18,432条件、ADL29I生成物と既存40本リストを確認。
ADL29I.COMは200byte。SOURCE/generate_n11e.pyで再生成可能
(既存generate_n10.pyが必要)。
tb_im0.vは4つのADL/MADL条件×256 opcodeのバスレベルRTL検証用
(3 WAIT、復帰PC/SP、モード、フレームを確認する設計)。
run_native_n11e.shで従来のRTLテストも実行できる予定。
Icarus Verilog/vvpが利用できず、TBコンパイル・RTL実行は未実施。
Gowinビルド、配置配線、実機、性能は未確認。
静的モデルは実RTLの時系列動作検証を代替しない。

【残工程】
N11e: 今回のIM0追加、既存割込み回帰、実機ADL29Iとtiming確認。
N11e追補: 任意のIM0データ、CALL operand契約、全4モードのRTL検証、
          プリフェクス/WAIT/DMAと割込み境界の残検証。
N12: 全命令・境界・Z80互換性の棚卸し、未確認命令・条件付き命令の
     テスト追加とFmax・Logic・DSP・SDC/MCP最終評価。
N13: Z80BENCH/BASIC、CE/SDRAMの性能比較と高速化の余地評価。
正式版: 検証済み仕様・制約・残課題、リリース整理。
