Y80e ADL v0.5.0e10 — Native ADL 24bit control transfer（実機検証待ち）
基準: COMMIT済み v0.5.0e9a（ADLテスト21本およびMSX回帰実機PASS）

【残りの工程（毎回更新）】
今回 e10: JP cc, JP (HL/IX/IY), JR/JR cc, DJNZ, CALL/CALL cc, RET/RET cc, RST
  追加実機テスト ADL16J / ADL16R / ADL16C / ADL16F / ADL21R
  38本中21本実機PASS済み。今回の5本がPASSすれば26/38。
e11: 24bitブロック命令（ADL17, ADL17C）。転送/比較/繰り返し。
e12: LEA/PEA/拡張LD（ADL18, ADL18P, ADL19）。
e13: 混在モードCALL/RET、幅プリフィックス（ADL20S, ADL20C）。
e14: ADL割込み IM1/IM2/NMI（ADL22I, ADL22V, ADL22N）。
e15: MADLと混在割込み（ADL23A, ADL23Z）。
v0.5.0: Zilog標準eZ80との全命令・幅・割込み仕様の照合、
        未カバー命令の追加、タイミング最適化、MSX回帰、BASIC性能評価。
        38本PASSは完成の必要条件であり、全eZ80命令を網羅する証明ではない。
その後: SDRAM先読み/キャッシュ（別ブランチを推奨）。

【本パッチ】
* ADL=1かつ幅プレフィックスなしのネイティブ制御転送を追加。
  既存のJP.SIS/JP.LILでのモード遷移、16bit命令列は維持する方針。
* JP cc/CALL nn/CALL cc: 3バイト目の即値読出しに既存jp_thirdと
  jp_upperを再利用する。条件不成立でも3バイト消費する。
  CALLの第1 OF2AはADD_PCを選び、第1 OF2BでSP書込みを禁止。
  第2 OF2A/OF2Bでは元のデコードに戻り、成立時だけスタック書込みを行う。
* JP (HL/IX/IY): 既存の下位16bit演算と上位レジスタ選択を使い、
  PCと同時に命令フェッチアドレスの上位byteを選ぶ。
* JR/JR cc/DJNZ: 符号付き8bit変位の下位16bit処理は既存ALUMATH。
  上位byteはPC下位8bit+変位のcarryとPC[15:8]の00/FF比較で選ぶ。
  16bitのALUMATH carry16を新規PC上位選択/CEにつながない。
  条件不成立なら既存PC_LD/PC_NULに従い分岐先をコミットしない。
* CALL/RST: 既存のstack_thirdとWR1A/Bループで上位、中位、下位の順に
  3バイトの戻りPCをSPLへPUSH。第1 WR1BのALUB_PCH再選択により
  第2 WR1Aは中位を送出、既存WR2A/Bで下位と転送先を処理する。
  CALL先はnnn、RST先は000000h + vector。MBASEをRSTの上位に使用しない。
* RET/RET cc: 既存のRD2A/Bループで下位、中位、上位の順にPOP。
  EX(SP)の上位一時レジスタstack_ex_upperを再利用。
  RETの上位読出しで汎用上位レジスタへの書戻しは行わない。
* 新規マイクロステートやアーキテクチャレジスタFFの追加なし。
  元の16bit制御テーブルを変更せず、ADL用追加制御を外側に設けた。
  native限定。幅プレフィックス付き制御転送（既対応の無条件JPを除く）、
  RETI/RETNのADLフレーム、MADLは未完成。
* 変更する合成対象はfpga/Y80e_ADL/y80e_core.vのみ。
  通常版、ラッパー、SDRAM、PLL、54MHz、READ_SETUP_CYCLES=5、GAP=4、
  SDC/MCPは変更しない。既存のe9a SPL境界比較を維持。
  新規組合せMUX等による実際のCLS/FF/Fmax増減はGowinで測定が必要。
  元のZ80命令のサイクル数を増やさない設計だが回帰で要確認。

【適用】
1. コミット済みe9aにZIP内のfpga/Y80e_ADL/y80e_core.vを上書きする。
   またはgit apply --check changes.diff後、git apply changes.diff。
   両方法を同時には実行しない。
2. ADL版Gowinプロジェクトを同条件で合成・配置配線。
3. MSX-DOS、SofaRun、Space Manbowを確認。
4. SDカード上の既配布COMを使用。新しいCOMは作っていない。
   tests/RUNNOW.BATだけ更新すればよい。合計26本。
   初回は従来21本を確認した後、ADL16J、ADL16R、ADL16C、ADL16F、
   最後にADL21Rを個別実行することを推奨。
   各START・PASS・DOS復帰を確認する。FAIL/フリーズ時は停止し
   対象名・表示を記録、必要なら電源を再投入する。
   ADL21RはMBASE=FFhでprivate bank 00のRSTベクタ8個に
   テストコードを書き込むため、未対応版での実行や他の
   private RAMプログラムとの同時使用は避ける。
   ADL17以降の未対応テストは実行しない（ADL18M/ADL21Rを除く）。
5. Timing Report/Resource Report付きimplフォルダをZIPで提出。
   CPU Fmax >=54MHz、CPU setup/hold違反0が合格目標。
   基準e9a: 55.087MHz、CPU最悪setup slack +0.365ns、
   CPU同一クロックsetup/hold違反0、CLS 8905/10368 (86%)。
   残余CPUマージンは小さいため、無理なMCP拡張ではなくRTL改善を優先。

【作成側の検証】
* 実際の旧デコードテーブルを読み、9 CALL/9 RET/8 RST、
  9絶対JP、JP(HL/IX/IY)、JR/DJNZの下位ワード制御を照合。
* 40,000件の独立CALL/RST+RETスタックモデル、24bit境界/戻り値順序PASS。
* 65536×256=16,777,216通りの相対分岐境界モデルPASS。
* 従来e9/e9a算術・スタック・SPL制御モデル再実行PASS。
* ADL16J/R/C/F・ADL21Rの既配布COMは独立命令モデルPASS。
  新規5本は実RTLの実行結果ではない。
* sim/tb_com.vにCALL/RST/RET/JR/DJNZのコミット監視を追加。
  sim/tb_wrapper.vはMSXとprivate RAMを別配列へ分けた。
  Icarus Verilog/vvpが環境にないため、実RTLのコンパイル・実行は未実施。
  Gowin合成、配置配線、実機、タイミングも未確認。
* sim/run_static.shとsim/results_static.txtで静的モデル結果を再現可能。
* ADL16Rは無条件JRの正負境界を検証。条件JR/DJNZは今回の静的
  デコード・演算モデルで確認し、実機命令網羅は最終工程で補完する。
* 不具合時はコミット済みe9aへ戻せる。

旧core SHA256: 7dfee6e6023e400420c23aaa8cb6fd129a7efd3a1cbd35e534203fb975213940
新core SHA256: 661a7245fa534fef3ee3716f29877cffa53be3217be05b5dbb7d5848359d8078
