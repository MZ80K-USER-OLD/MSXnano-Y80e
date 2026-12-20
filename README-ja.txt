Y80e ADL v0.5.0e12d — 16bit ALUの上位8bit算術拡張共用化
基準: 実機検証済みv0.5.0e12c（Gowin成功、MSX-DOS、RUNNOW.BAT 31本全PASS、
SofaRun/Space Manbowプレイ、Timing Report取得）。未COMMITなら先にe12cを保存。

【e12c実測基準】
CPU Fmax 58.338MHz（e12b 54.115MHz）、54MHz同一ドメインsetup余裕 +1.377ns、
CPU setup/hold違反0。CPU LUT3531/FF554/ALU109、DATAPATH LUT2253、
Logic14330、CLS8994/10368、BSRAM42/46。
CPU以外のsetup51/hold17違反は別途評価が必要。SDRAM->VDPの最悪setup -3.090ns。
制約は変更しない。

【変更】
既存Y80eはINC/DEC rrをALUA_ONE/ALUA_M1とALUB rrの16bit加算で処理している。
e12dでは同じ登録済みALUA/ALUB/ALUOPで、算術演算を上位8bitに自然に拡張。
- ALUA_ONE=000001h、ALUA_M1=FFFFFFh、ADD/ADC/SBCのHL/IX/IYは24bit。
- INC/DEC専用の rr_step_adjusted (+/-1) を廃止。
- 既存rr_math_c0/c1をINC/DEC、ADD/ADC/SBC、ブロック更新で共有。
  下位16bitのcarry16は候補選択のみ。SBCではcarry16はborrow。
- ブロック命令のBCは常にDEC、HL/DEは方向に従う。上位候補共用後も
  境界検出からの早いcarry選択を維持し、PASS時は元のB上位byteを返す。
  ブロックアドレス生成にcarry16を入れない。
- 上位書き戻しを5入力から4入力へ（算術/LEA/EX/メモリ）。
  e12cの共通16bit/24bit書き込み先選択、書き込み許可と順序、フラグ制御は維持。
- 既存16bit ALUMATH、CONTROL表、PC/SPS/SPL、スタックアドレス高速経路、
  DSP乗算、メモリバス、クロック、SDC/MCP、通常版は変更しない。
- 追加FF・追加実行ステートなし。既存基本2クロック方式維持。
  24bit直列carry chainではなく16+8bit carry-select方式。

【適用】
合成対象の変更はfpga/Y80e_ADL/y80e_core.vのみ。
e12cをCOMMIT後、同じ位置へ上書きするか、
リポジトリルートでgit apply --check changes.diff、git apply changes.diff。
いずれか一方のみ。通常版、54MHz、SETUP=5、GAP=4、SDC/MCPは変更しない。
ADL版をGowinでビルド、MSX-DOS、SofaRun、Space Manbow、
既存RUNNOW.BATの31本全PASS、Timing/Resource Report取得。
COM/BATはe12cと同一。SDカードへの再コピー不要。
重点テスト: ADL11/ADL11A/ADL11F/ADL12（算術）、ADL17/ADL17C（ブロック）、
ADL15/ADL15X（SP）、残りの回帰全件。INCWIDTH.COMはsim内の補助テスト（従来と同じ）。

【評価】
必須: 54MHzでCPU同一ドメインsetup/hold違反0、31本全PASS、MSX回帰全PASS。
目標: e12cの58.338MHzと+1.377nsを維持または改善し、LUT/CLS削減。
共用化で候補演算器・データMUXは減るが、上位ALUのファンアウト、
ブロックアドレス側への配線と候補選択が増えるため、合成後のFmax/資源は未確定。
54MHzで余裕が悪化する場合はe12cを安定版として維持し、制約を緩めない。
CPU以外の違反も別途比較する。

【検査】
sim/check_e12d.py: 実デコード60算術producer、上位2048 carry/boundaryケース、
CONTROL/16bit ALUMATHのハッシュ一致。
sim/check_shared_arithmetic.cpp: 全16777216個の24bit入力をINC/DEC両方向
（33554432例）、旧式・新式・24bit整数演算・早期ブロック境界を比較。
sim/tb_com.v: e12c旧式と新しい上位書き戻し・アドレス・演算結果の比較モニタ追加。
静的検査・算術モデル・独立命令モデルの結果はsim/results_static.txtを参照。
RTL全体の形式等価証明ではない。RTLコンパイル/RTLシミュレーション、Gowin・実機未実施。

【残工程（31/38本実機PASS）】
e12d: 16bit由来上位8bit算術共用（今回）
e13: 混在モードCALL/RET・幅プリフィックス（ADL20S, ADL20C）
e14: ADL割込みIM1/IM2/NMI（ADL22I, ADL22V, ADL22N）
e15: MADL・混在モード割込み（ADL23A, ADL23Z）
v0.5.0: 全命令・幅・フラグ・割込み仕様照合、未カバー命令、実機回帰、性能測定。
その後: SDRAM先読み・キャッシュ（別工程）

旧core SHA256: ec9efeeb70e17bc7276101275a470503a2b0b582cdcc28ff86cf5fba9e1915dc
新core SHA256: 752b8711ac4c0a14908b2eeace398360c60c4ed5b451a9be82d91224908f3d9a
