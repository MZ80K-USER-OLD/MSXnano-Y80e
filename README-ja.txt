v0.5.0n11d — Mixed-mode CALL / RET / RST, split SPS/SPL
=======================================================
基準: v0.5.0n11c。N11cで実機38本 + 割込み4本 PASS。
対象はADL版CPUのみ。非ADL版、wrapper、SDRAM、VDP、Gowin設定、
Include Path、SDC/MCP、クロック/CEを変更しない。

【仕様・実装】
Zilog eZ80 CPU User Manual UM007715-0415
https://www.zilog.com/docs/UM0077.pdf
CALLは幅prefixの第2指定がターゲットのアドレス幅。RSTは第1指定。
実装対象の正規のモード/命令prefix組合せ：
                 CALL       RST       RET
 Z80 -> Z80      40         40        49
 Z80 -> ADL      52         49        5B
 ADL -> Z80      49         52        49
 ADL -> ADL      5B         5B        5B
 RET prefixは呼び出された側のモードに対応する。
 CALL / RSTは実行前のADLをモードバイトのbit0に保存。
 short target: SPSにPCH/PCL、SPLにPCU(ADL起点のみ)と02/03。
 long target: SPLにPCU(ADL起点のみ)/PCH/PCL/02または03。
 以上は降順のpush順。SPSは16bit wrap/MBASE、SPLは24bit wrap。
 最終マーカー書込完了でADL切替。短いターゲットはMBASE、
 長いRSTはbank 00。長いCALLは即値上位バイトを使用。
 RET.LIS/RETI.LIS/RETN.LIS: SPLのマーカーと必要なPCUを読み、
 SPSに切り替えてPCL/PCHをpop。RET.LIL/RETI.LIL/RETN.LILは
 SPLから全てをpop。復帰先のADLはマーカーbit0で決定。
 条件付きCALL/RETは既存条件判定を維持し、不成立時は
 スタック更新・ADL切替なし。非修飾命令とN11c割込みを維持。
 既存のスタック加減算/境界検出/上位byte保存とWR/RDシーケンスを
 再利用。追加24bit加算器、追加状態番号なし。新增保持はsplit RET
 のPCU読込済1bit。N11cのpush phase 2bitを共用。
 split RETのheader後だけ、SPS/SPLが確定してからADR2で次読出。
 そのためマーカー/PCUごとに1内部CEの追加（通常命令は対象外）。
 MBASE比較による既存アドレスデコーダは変更不要。

【適用】
1. N11cをCommit。BASE_SHA256SUMSの2ファイルで基準確認可能。
2. fpga/Y80e_ADL/core_src/datapath.v と y80_top.v を上書き。
   changes.diffは同じ変更の参照用。上書きとdiff適用を併用しない。
   sim/とtests/のGowin登録は不要。
3. Gowin Place Option=0でビルド。警告、CPU54MHzのsetup/hold、
   CPU Fmax、Logic/CLS/BSRAMを確認。
4. SDカードの先行配布済みRUN11D.BATとADL28C.COMを使用。
   今回の同梱ファイルは先行版と同一で、未配置時のみコピー。
   RUN11DはRUN11Cの38本 + ADL28C = 39本。ADL28Cの単独実行不要。
5. RUN11Dの39本がPASS/DOS復帰。ADL28V/28S/27V/27Bはバッチ外
   なので各単独でPASS/DOS復帰を確認。
6. SofaRun/Space Manbow起動とプレイ、Timing Reportを取得。
   Z80BENCHは性能測定工程まで不要。

【ローカル検証範囲】
sim/VALIDATION_N11D.txt参照。実RTLの制御表、抽出式、3,888個の
混在フレーム独立モデルとN11cまでの静的回帰はPASS。
新規CPU単体tb_mixed_control.vは24ケース（CALL/RST/条件付き/
不成立/合成した割込み復帰フレーム、MBASE非ゼロ、境界跨ぎ）。
run_native_n11d.shは既存リポジトリsim/とtests/に展開して利用。
Icarus等がないためRTLコンパイル・RTLシミュレーション・Gowin・
実機は未実施。ADL28C実機COMの直接検証範囲は4種類のCALL/RET
 と両SPの復元、SPLフレーム。RST・条件付き・split RETI/RETNは
 CPU単体テスト（未実行）の対象で、実機検証済みとは扱わない。
非正規prefix組合せ、全IM0、例外的なWAIT/DMA/IRQ介入と命令網羅
 は後続工程で監査。N11cに戻せるよう必ず基準Commitを確保。

【残工程】
N11d: 今回のGowin・実機・Timing評価とCommit。
N11e: IM0対応範囲確定、MADL/NMI/IM1/IM2/IM0の総合監査。
N12: 命令セット網羅、Z80互換、性能比較、面積・Fmax、制約。
正式版: 仕様・未検証事項・リリース整理。
