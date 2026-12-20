Y80e ADL v0.5.0e9 — SPS/SPL・24bitスタック関連命令（実機検証待ち版）

基準: v0.5.0e8（ユーザーがGit COMMIT済み、従来ADLテスト19本・MSX回帰実機PASS）
旧core SHA256: 7f3076a8fd547b3716370d12efaad24aec1b5847bbe451a61eecae226ea5d87a
新core SHA256: bc89b720b8dacc8fa5e717e08e72bec7a2b932dd1a8deeeb48b117da1a8e5d26

注意: 静的デコード照合、独立したスタック/算術/命令モデル、
パッチ適用確認のみ。Icarus Verilog/vvpが利用できないため、
実RTLコンパイル、RTLシミュレーション、Gowin合成/配置配線、実機試験は未実施。
異常時はCOMMIT済みe8に戻す。CALL/RET/RSTのADL処理は今回対象外。

適用・実機検証手順
1. 保存済みv0.5.0e8のfpga/Y80e_ADL/y80e_core.vをZIPの同名ファイルで上書き。
   またはリポジトリルートで git apply --check changes.diff、
   確認後 git apply changes.diff（2方式を同時に行わない）。
2. ADL版Gowinプロジェクトをビルド。
   非ADLプロジェクト、CPUラッパー、SD-RAM、MBASEアドレス分岐、
   PLL、CPU 54MHz、READ_SETUP_CYCLES=5、GAP=4、SDC/MCPは変更なし。
3. MSX-DOS、SofaRun、Space Manbowを確認。
4. 以前のSDカードのCOMはそのまま使用し、tests/RUNNOW.BATだけ更新。
   ADL15.COM、ADL15X.COMは以前の一括配布版とバイト単位で同一。
   従来19本と新たに有効化する2本の合計21本について
   START、PASS、DOS復帰を確認する。
   ADL16以降の未対応テストはまだ実行しない（ADL18Mは既に検証済み）。
   テストが使用する外部RAMの領域は破壊される。
5. Timing ReportとResource Reportを含むimplのZIPを提出。
   e8基準: CPU Fmax 58.533MHz、54MHz制約、Setup余裕+1.434ns、
   CPU同一クロックのSetup/Hold違反0、CLS 8868/10368、BSRAM 42/46、
   CPU MULT9X9 1個。e9はFmax、使用量、タイミング未確認。

実装内容
A. SPS/SPL分離。
   SPS=従来sp_reg 16bit、SPL=24bit。
   有効データ幅(data_long)でALU/アドレス入力と書込み先を選ぶ。
   ADL幅を示すプリフィクスは既存のdata_longを利用。
   Z80モード/短形式はSPSを選び、SPLは保持する。
   ADLモード/長形式はSPLを選び、SPSは保持する。
   SPの加減算は既存16bit ALUMATHのcarry16を利用して上位byteを更新。
   メモリ要求のアドレスは既存下位アドレスALUと上位byteの繰上/繰下で構成。
   64KBの境界を越えるPUSH/POP/EXのアドレスを処理する。
   CALL/RET/RST/割込みのADL時の戻りアドレス長、混在stack frameは未実装。

B. 24bitスタック転送
   PUSH/POP BC, DE, HL, IX, IY、およびAF。
   Z80では2byte、長形式では3byte。
   AFの長形式では上位00hをpushし、pop時に上位byteを破棄する
   （UM007715-0415の仕様。初期eZ80のerrataに記載された動作は模倣しない）。
   PUSH: 既存WR1A/Bを一度追加で巡回して上位→中位→下位の順で格納。
   POP: RD2A/Bを一度追加で巡回。最終readの上位を直接書き、
   既存din0/din1の下位wordを保持する。
   EX (SP),HL/IX/IY: RD2A/B・WR2A/Bを1回ずつ追加巡回。
   SPLは変更せず、SP+2の3byte目を交換する。
   追加制御は1bitのstack_third、EX上位データ保持用8bit。
   状態コードや既存制御デコード表は追加・変更しない。
   16bit命令の巡回数は従来どおり。長形式では追加byte分だけバスサイクル増加。

C. SP転送とSPを使う演算
   LD SP,nn/Mmn（31）、LD SP,HL/IX/IY（F9/DD F9/FD F9）、
   LD (nn/Mmn),SP（ED73）、LD SP,(nn/Mmn)（ED7B）。
   絶対転送は既存の3byte目abs_rr_loopを再利用。
   INC/DEC SP、ADD HL/IX/IY,SP、ADC/SBC HL,SPを長幅に対応。
   既存MLT SPは16bit結果を有効なSPの下位wordに書き込む。
   DSP乗算式、フラグ、ALUステートは変更なし。
   標準的なネイティブ、短/長プリフィクスの有効幅を使用。
   Zilogが推奨しないLD SP,Mmnの異幅の組み合わせ等を網羅することは
   今回の目的外（全プリフィクスの厳密な確認は後の混在モード段階）。

検証状況
- PUSH/POP 6組、EX/LD SP 3組、INC/DEC SP、LD SP,nn、
  ADD/ADC/SBC SP、ED73/7B、MLT SPの既存デコード/制御パスを照合。
- stack loop guard 15形式/4096 page+opcode、1770ケースの
  独立したスタック動作/アドレス/byte順/短長幅モデル PASS。
- 既存のINC/DEC 67108864ケース、算術・絶対アドレス・RMW等の
  静的/独立モデル検証を再実行。
- 既配布ADL15.COM（382命令）、ADL15X.COM（220命令）が
  独立COM命令モデルでSTART/PASS/復帰を確認。実RTL PASSではない。
- ADL15/15XにはAF、INC/DEC SP、ADD/ADC/SBC SP、MLT SP、
  全プリフィクス組み合わせの個別実機チェックはないことに注意。
- sim/tb_com.vにスタック全幅アドレス、SPS/SPL分離、byte順の
  監視を追加した（Icarus実行は未確認）。
- sim/run_static.sh、sim/results_static.txtに検証手順・ログ。
  sim/run.sh、sim/run_wrapper.shは21本を対象に更新した。

次段階
ADL16系（ADL16J/16R/16C/16F）: 24bit制御転送、JP/JR、CALL/RET/RST。
その後、ADL17以降のeZ80固有命令・ブロック命令・混在モードと割込み対応。
