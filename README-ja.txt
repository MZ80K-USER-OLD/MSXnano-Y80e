Y80e ADL v0.5.0e12a — Control predecode and upper-byte MUX optimization
基準: 実機検証済み v0.5.0e12（31本PASS）。未COMMITの場合は先にe12を保存。

【残工程（31/38本実機PASS）】
e12a（今回）: タイミング余裕・Logic使用量の改善。命令追加なし。
e13: 混在モードCALL/RET・モード/幅プリフィックス（ADL20S, ADL20C）。33/38。
e14: ADL割込み IM1/IM2/NMI（ADL22I, ADL22V, ADL22N）。36/38。
e15: MADL・混在割込み（ADL23A, ADL23Z）。38/38。
v0.5.0: 標準eZ80の全命令・幅・フラグ・割込み仕様との照合、
        未カバー命令、実機回帰、BASICベンチ、資源とタイミング最適化。
        38本PASSだけで全仕様適合という意味ではない。
その後: SDRAM先読み・キャッシュ（別ブランチ推奨）。

【e12実測基準】
CPU Fmax 54.572 MHz、CPU同一クロックsetup slack +0.194ns、CPU setup/hold違反0。
CPU LUT 3984（e11: 3175）、FF 532、全体CLS 9037/10368 (88%)、BSRAM 42/46。
e11 CPU Fmax 56.415 MHz、CPU setup slack +0.793ns。
CPU以外のクロスドメイン制約の違反は別課題。本パッチは例外を追加しない。

【実装内容】
1. opcode分類22ビットをinst_regの取り込みと同じclocks/reset/CE/ld_instで登録。
   raw opcodeのみを分類し、page_reg、ADL、data/imm長、prefixは利用時に修飾。
   WAIT中や命令取り込みなしのサイクルでは保持。ld_ctrl条件は追加しない。
   新規マイクロステートなし。コアの既存の2クロック基本実行方式を維持する設計。
   CPUアーキテクチャのレジスタ追加はないが内部FF宣言は22ビット増加。
2. CALL/RST、3byte即値、幅プリフィックスの重複した判定を共有する。
3. PCロード許可を元のpc_sel_rawの判定とオーバーライド許可の組合せに変更。
   width_decの優先順位とWAIT、割込み、DMA、追加byteループの抑止を維持。
   割込み/DMAサンプリング用の有効pc_selは変更しない。
   旧alwaysの明示感度リストに含まれていなかった信号も連続代入では反映する。
4. 24bitアドレスの上位8bitについて、絶対/間接3byte転送のバンク+1回路を共用。
   64KB境界の判定を保持。下位16bit ALUの経路は変更しない。
5. バンクMUXおよびレジスタ上位byte書戻しMUXを、優先度付き1bit選択信号と
   マスクORに整理。複数条件が重なっても元の優先度を維持する。
   IX/IY/HL等の重複候補は共有。書戻し先、書込みイネーブルは変更しない。

【変更範囲・制約】
合成対象の変更はfpga/Y80e_ADL/y80e_core.vのみ。
controlのマイクロコード表・マクロ定義・外部インタフェースは不変。
通常版MSXNano_normal、CPUラッパー、SDRAM、PLL、54MHz、
READ_SETUP_CYCLES=5、GAP=4、SDC/MCPは不変。
Gowin合成によるLUT削減・Fmax改善の実測はまだない。
並列MUXや共有加算は物理配置によって逆効果になる可能性もある。
実機ビルド結果でe12より悪化した場合はe12を基準に戻し、e13を進める選択も可能。

【適用と実機検証】
1. e12が未COMMITなら先にGit Commitする。
2. ZIP内のfpga/Y80e_ADL/y80e_core.vを同じ位置に上書き。
   またはリポジトリルートで git apply --check changes.diff
   の後 git apply changes.diff。どちらか一方だけ。
3. ADL版Gowinプロジェクトをe12と同条件でビルド。
4. MSX-DOS、SofaRun、Space Manbow実機回帰。
5. SDカード上の既存RUNNOW.BATを実行（31本）。COM・BATはe12と完全同一。
   新規COMの準備やコピーは不要。残り7本も以前配布したものを保持する。
6. Timing/Resource Reportを含むimplフォルダをZIP化して報告。
   CPU Fmax >=54MHz、CPU同一ドメインSetup/Hold違反0が動作の最低条件。
   改善目標: e12 CPU LUT3984、CLS9037より少なく、CPU Fmax54.572MHzより高いこと。
   できればe11の56.415MHz以上に回復。MCPを拡大して改善したことにしない。
   タイミングまたは資源が悪化した場合はe12へ戻して比較する。

【こちらでの検証】
sim/results_static.txtに結果を収録。
既存の静的デコード/算術/独立命令モデルの回帰検証PASS。
新規check_e12a.py:
 - 実際の22個のpredecode式×256 opcode = 5632ケース
 - opcode/page/モード/プリフィックス/幅 65536通りの判定等価性
 - fetch/reset/CE/holdモデル 100000イベント
 - PC書戻し許可の8192組合せ
 - 上位バンクMUX 65536組合せ（条件重複も含む）
 - 共用上位byte加算 1048576ケース
 - 上位byte書戻し選択128ケース
 - 旧control・マクロがバイト単位で一致
すべてPASS。ただしこれは式と独立モデルの検査で、RTL全体の論理等価性証明ではない。
本環境にIcarus Verilog/vvpがなく、RTLコンパイル/シミュレーションは未実施。
Gowin合成、Timing/Resource Report、FPGA実機回帰も未実施。
sim/run_static.shで上記静的検査を再実行可能。
Icarus Verilogのある環境ではsim/run.sh、sim/run_wrapper.sh、
sim/run_incdec.shで既存RTLテストを再実行可能。

旧core SHA256: 84a9ef1c1b240925f68e8e8e64a08ae472050a6b9a5cb5fe6eebb27889f3f95e
新core SHA256: 3b7cce8e905150fef55c7eaa5c455e21f7e28eecb4f82148f7fa96e437b5d349
