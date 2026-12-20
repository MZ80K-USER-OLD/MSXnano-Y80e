Y80e ADL v0.5.0e11 — Native ADL 24bit memory block instructions（実機検証待ち）
基準: COMMIT済み v0.5.0e10（ADLテスト26本およびMSX回帰実機PASS）

【残りの工程（毎回更新）】
今回 e11: 24bitブロック転送・比較（LDI/LDD/LDIR/LDDR, CPI/CPD/CPIR/CPDR）
  追加実機テスト ADL17 / ADL17C。38本中26本実機PASS済み。
  今回の2本がPASSすれば28/38。
e12: LEA/PEA/拡張LD（ADL18, ADL18P, ADL19）。
e13: 混在モードCALL/RET、幅プリフィックス（ADL20S, ADL20C）。
e14: ADL割込み IM1/IM2/NMI（ADL22I, ADL22V, ADL22N）。
e15: MADLと混在割込み（ADL23A, ADL23Z）。
v0.5.0: Zilog標準eZ80との全命令・幅・割込み仕様の照合、
        未カバー命令（ブロックI/O拡張を含む）の追加、タイミング最適化、
        MSX回帰、BASIC性能評価。
        38本PASSは完成の必要条件であり、全eZ80命令を網羅する証明ではない。
その後: SDRAM先読み/キャッシュ（別ブランチ推奨）。

【今回の変更】
* ADL=1かつ幅プリフィックスなし、EDページのA0/A1/A8/A9/B0/B1/B8/B9
  に限定して24bit化する。Z80モードの既存マイクロコードは維持。
* HLおよびDEの下位16bitインクリメント/デクリメント処理はALUMATHを再利用。
  BCは方向に関係なくデクリメントする。
  上位8bitはrr_step_upper/rr_step_adjustedの既存候補を再利用しつつ、
  下位16bitが0000/FFFFかを局所比較して選択する。
  新たにALUMATHの遅いcarry16を上位byteのCEに接続しない。
* ブロック命令の既存下位レジスタ書戻しと同期して上位byteを更新。
  RD1A/RD2AでBC、RD2B/IF1BでDE（転送のみ）、WR1B/WR2BまたはBLK2でHL
  の上位書戻しを既存ld_regf（wait_stを含む）に揃える。
  EXXによるメイン/オルタネートバンク選択も既存の上位書戻しを共用。
* 初回のメモリアクセスのHL・DEと、反復時の更新後HL/DEのバンクを選ぶ。
  ADD_ALU、および登録済みALUB_HL/DEの選択に限定するため、PCフェッチは
  ブロックデータの上位byteで置換しない。
* 反復終了およびP/Vを、BC全24bitの減算前値==1で判定する。
  BC=010001hからの最初のデクリメントで下位16bitが0000hになっても
  BCUが01hである限り継続する。初期BC=0も24bit modulo演算を維持。
  CPIR/CPDRの一致検出は既存Z判定とP/Vを使用して終了させる。
* 反復命令のPCA/PCO終了経路で、非ゼロバンクのPCとフェッチアドレスの
  上位byteを一致させる。割込み/DMAによる早期離脱でPC-2になるときは
  PC[15:0]が0000/0001なら上位byteを減算。
  ADL割込みフレーム、プレフィックス付き命令の再開は後工程。
* 新規マイクロステートなし、新規レジスタFF宣言なし。
  元のcontrolモジュールのデコード表・ステート遷移は全て不変。
  新規組合せ選択が合成時にどう最適化されるかはGowin実測で要確認。
* 今回はメモリブロック転送・比較8命令のネイティブADL版のみ。
  INI/IND/INIR/INDR、OUT系およびeZ80拡張I/Oは今回の24bit化対象外。
  幅プリフィックス付きブロック命令も今回の合格範囲外。
* 変更する合成対象はfpga/Y80e_ADL/y80e_core.vのみ。
  通常版、wrapper、SDRAM、PLL、54MHz、SETUP=5、GAP=4、SDC/MCP不変。
  既存SPL境界比較、e10制御転送を維持。既存サイクル数維持を設計目標とする。

【適用・実機確認】
1. COMMIT済みe10を基準に、ZIP内のfpga/Y80e_ADL/y80e_core.vを上書き。
   またはリポジトリルートで git apply --check changes.diff の後
   git apply changes.diff（両方法を同時には行わない）。
2. ADL版Gowinプロジェクトを同条件で合成・配置配線。
3. MSX-DOS、SofaRun、Space Manbowを確認。
4. 前回までの26本を実行後、ADL17とADL17CでSTART/PASS/DOS復帰を確認。
   SDカード上のCOMは事前配布の同じファイルを使用する。
   tests/RUNNOW.BATだけ更新すれば28本まとめて実行できる。
   ADL17はLDIR/LDDRの正逆64KB境界と周囲メモリ保持。
   ADL17CはCPIR/CPDRの一致終了、HL更新、BC残数とLDI時BCU借りを確認。
   これらは8命令全種類/全フラグ/全境界/高BC長時間反復を完全網羅しない。
   未対応のADL18以降は実行しない（ADL18M/ADL21Rを除く）。
   異常が出た場合は対象名と表示内容を記録し、必要なら電源再投入。
5. Timing Report/Resource Report付きimplフォルダをZIP化。
   合格目標: CPU Fmax >=54MHz、CPU setup/hold違反0。
   基準e10: 56.021MHz、CPU最悪Setup Slack +0.668ns、
   CPU同一クロックsetup/hold違反0、CLS 9000/10368 (87%)、
   CPUコアLUT3146 FF532、BSRAM42/46、CPU MULT9X9 1。
   SDRAM→VDPの既存クロスドメインSetup違反（e10最悪 -3.197ns）は別課題。
   CPUタイミング不足時は、MCPを安易に拡大せずRTLを改善する。

【作成側の検証】
* 実際の従来RTLデコード表の8命令を照合。
  BC減算/DE/HL書戻し/メモリバス/フラグ/反復制御の状態を確認。
* 上位byte更新: 全24bitのINC/DECに対する33,554,432通りの算術モデルPASS。
  全16,777,216個のBC入力について減算前==1と結果ゼロが一致。
* 独立ブロック1byte処理モデル8192ケースPASS。
  LDIR/LDDRの65,537byteモデル、CPIR/CPDRのBCUが非ゼロの状態から
  一致終了するモデル、PC-2バンク境界式PASS。
* ADL17.COM / ADL17C.COMを含む既存テストの独立命令モデルPASS。
  既存e10までの静的/算術モデルを再実行PASS。
* 実RTLシミュレーション用にtb_com.vへブロックアドレス・BC/DE/HL更新、
  P/Vと終了判定、PCコミットの監視を追加。
* 開発環境にIcarus Verilog/vvpがなく、実RTLコンパイル・シミュレーション、
  Gowin、および実機は未実施。モデルPASSを実機PASSとは扱わない。
* sim/run_static.sh、sim/results_static.txtに静的/独立モデルの検証を収録。
* Git差分適用、既配布28本のCOM/ASMの同一性、ZIP整合性を確認。
  不具合時はCOMMIT済みe10に戻す。

参照: Zilog eZ80 CPU User Manual (UM007715-0415), CPIR/CPDR/LDIR/LDDR。
https://www.zilog.com/docs/UM0077.pdf

旧core SHA256: 661a7245fa534fef3ee3716f29877cffa53be3217be05b5dbb7d5848359d8078
新core SHA256: 3625c212bd05152c43bea5d65275630e40a0120d5fb21227c4b93d683cd47743
