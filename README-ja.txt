v0.5.0n11c — MADL mixed-mode interrupt entry and RETI.LIL / RETN.LIL
==================================================================
基準: v0.5.0n11b3（ユーザーGit Commit済み）
対象: ADL版CPUのみ。非ADL版、SDRAM、VDP、MBASEマッピング、Gowin
プロジェクト、SDC/MCP、クロック/CE、ALU演算器は変更しない。

【仕様・実装】
Zilog eZ80 CPU User Manual UM007715-0415, Table 19/20/21/23/24
https://www.zilog.com/docs/UM0077.pdf
* MADL=1でIM1/IM2/NMIを受理したとき、元のADL状態を保存して
  ADLへ切り替える。内部的にはINTA完了時に切り替え、最初の
  スタックアクセスからSPLと24bitアドレスを使う。
* 降順にPC上位（ADL起点のみ）、中位、下位、モードバイトをpush。
  最終SPLのメモリ並び（昇順）:
  Z80起点IM2: [00, PCL, PCH]、ADL起点IM2: [01, PCL, PCH, PCU]
  Z80起点IM1/NMI: [02, PCL, PCH]、ADL起点IM1/NMI: [03, PCL, PCH, PCU]
  SPSは変更しない。IM1=000038h、NMI=000066h、IM2=I[15:0]:外部ベクタ
  から読み込んだ24bit PCへ移行。
* ADL起点RETI.LIL(5B ED 4D)/RETN.LIL(5B ED 45):
  SPLからモードバイトを先にpopし、bit0に応じてPCを2/3バイトpop。
  bit0=0ならMBASE:PC[15:0]へ、1なら24bit PCへ復帰。
  MADL自体は変更しない。RETNのIEF復帰は既存制御を使用。
* MADL=0のZ80/ADL割込みと通常のPUSH/POP/CALL/RET/EXを維持。
  ADLの無修飾RETI/RETNはMADLに関係なく3バイトpop。
  通常のRETI通知を追加のRD2B反復時のみ抑止し、最終バイトで発行。
* 既存WR1A/B、WR2A/B、RD1A/B、RD2A/B、PCA/PCOを再利用。
  新しい状態番号、24bit加算器、スタック専用加算器は追加しない。
  追加状態保持は5bit（IRQ起点1、push段階2、return読込済1、復帰ADL1）。
* RETI.LIS/RETN.LIS（Z80起点のSPS/SPL分割復帰）と混在CALL/RET/RST、
  ADL/MADLにおけるIM0は未実装。次工程で扱う。

【適用手順】
1. N11b3コミット済みを確認。BASE_SHA256SUMSは基準RTLの照合用。
2. fpga/Y80e_ADL/core_src/datapath.v と y80_top.v を上書き。
   changes.diffは同じ変更の参照用。上書きとdiff適用を併用しない。
   sim/とtests/は任意の検証資料、Gowin登録は不要。
3. Gowinは従来と同じPlace Option=0でビルド。既存Include Path・
   SDC/MCPを維持。Timing Reportで54MHz CPUのsetup/holdと資源量を比較。
4. SDカードには先行配布済みのADL28R/V/S.COM、RUN11C.BATを使用。
   tests/の同名ファイルは既配布版と完全同一（再配布用）。
   未配置の場合のみコピー。新規COM/BATはない。

【実機検証】
- ADL28Rの4ケースはRUN11C.BATに含まれるため個別の二重実行不要。
- RUN11C.BAT: RUN11Bの37本 + ADL28R = 38本。全PASS・DOS復帰。
- ADL28V、ADL28S: MADL=1 IM2のADL起点/Z80起点の各実割込み。
  それぞれ単独実行してPASSとDOSプロンプト復帰を確認。
- ADL27V、ADL27B: MADL=0 IM2割込み・ブロック反復の退行確認。
  RUN11Cに含まれないため別々に実行。
- SofaRun・Space Manbowの起動/プレイ、Timing Report取得。
  Z80BENCHは今回は不要。
- FAIL・フリーズ・DOS復帰失敗なら停止し、表示内容を記録して再起動。
  IM1/NMIの混在割込みは今回RTLに含むが、現時点の実機COMはIM2のみ。
  次の総合割込み監査でIM1/NMIを含めて検証する。

【ローカル検査】
sim/VALIDATION_N11C.txtに結果。静的RTL制御表照合、式の二値モデル、
786,432個のフレーム独立モデル、既存parallel_case監査。
N7b1/N7c1用の既存静的チェッカーは混在制御無効入力を加えただけ。
新しいtb_madl_irq.vはIM1/IM2/NMI×Z80/ADL起点の6ケース用。
Icarus Verilog等が未インストールのためRTLコンパイルとシミュレーション、
Gowin合成、タイミング、実機検証は未実施。モデルPASSは実機PASSではない。
run_native_n11c.shは既存リポジトリのsim/とtests/に展開して用いる。

【今後の工程】
N11c: 今回のGowin・実機・タイミング確認とCommit。
N11d: 混在CALL/RET/RSTとRETI.LIS/RETN.LIS、SPS/SPL切替。
N11e: IM0対応、NMI/IM1/IM2全モードと境界・割込み復帰監査。
N12: 全命令対応範囲、互換性・性能・回路面積・Fmax・制約の総合評価。
正式版: 対応命令・仕様・未検証事項を整理。
