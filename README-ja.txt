v0.5.0n11d1 — Preserve dual ALU datapath; isolate mixed stack timing from MLT
==============================================================================
基準: v0.5.0n11d (RUN11D 39本 + 別途IRQ 4本実機PASS)。
N11d Place Option=0: CPU Fmax 51.212MHz, setup slack -1.008ns,
setup違反64。Option=2: 48.379MHz, -2.151ns, 94。
54MHzのCPU制約を保ち、まずN11dのタイミング改善を優先する。

【変更点】
1. 通常ALU (ALUMATH/ALULOG/ALUSHFT/ALUOUT) と24bit Address ALU
   (addr_sum/addr_alu_full) を従来通り別演算回路として維持。
   AMUX/BMUX、ALU加算器、Address ALU、データ書戻しの構成は変更なし。
   オリジナルY80同様に並行した処理が可能な構成を維持する。
2. 混在CALL/RST/IRQのpush phaseを最終WR1Bの進行時にクリア。
   stack_use_longの経路にあったstate_regの比較を外し、
   mix_dest_long または mix_push_phase[1] による選択に簡素化。
   CE/WAITによる停止時はphaseを保持する。
   フレーム、状態番号、実行サイクル数、FFの追加なし。
3. MLT専用AND-OR operandをBC/DE/HL/SPS/SPLから選択。
   既存の登録済ALUB one-hotとdata_longを再利用。
   通常B MUXおよび混在モードのSP選択をDSP入力から切り離す。
   8bit×8bit→16bitの乗算記述、MLTの書戻し・フラグ、SPL上位保持は従来通り。
   DSPへの合成結果、面積、FmaxはGowinで再確認する。新規乗算器なし。
4. 非ADL版、wrapper、SDRAM、VDP、SDC/MCP、CPU CE、クロック、Gowin設定を変更しない。
   RTL変更はdatapath.vのみ。既存のy80_top.vなどを維持する。

【適用】
1. N11dをCommitして基準保存。BASE_SHA256SUMSで基準確認。
2. fpga/Y80e_ADL/core_src/datapath.vを同じパスに上書き。
   changes.diffはRTL差分の参照用。diff適用と上書きを併用しない。
   sim/、tests/はGowinに登録不要。
3. Gowin Place Option=0でビルド。新規警告、CPU54MHzのsetup/hold、
   CPU Fmax、Logic/CLS、DSP使用と最長経路を確認。MCP変更なし。
4. SDカードにtests/ADL18S.COM、tests/RUN11D1.BATを追加。
   既存の39本とIRQ用4本は引き続き使用。
5. RUN11D1.BATの40本全部PASS・DOSプロンプト復帰。
   ADL18Sはバッチに含むため単独実行不要。
   バッチ外ADL28V、ADL28S、ADL27V、ADL27BそれぞれPASS。
6. SofaRun、Space Manbowを実行してプレイを確認、Timing Report取得。
   Z80BENCHは性能計測工程にまとめる。

【新規COM】
ADL18S: MLT SPのZ80/ADLそれぞれでprefixなし/SIS/LIS/SIL/LILの計10条件。
短SP・長SPの両方を比較、乗算結果、非選択SP、SPL上位byte、A、Z/C/PV/Sを確認。
SPの試験値は一時的なもの。DI中、試験用SPでpush/pop/call/retをせず、
両SPを保存値へ復元してから比較分岐・DOS呼び出しを行う。
検証中は外部NMIを発生させないこと。
先行テストの追加不足を補うため今回新規とした。
既存COMは無変更。ソース・再生成用Pythonを同梱。

【検証】
sim/VALIDATION_N11D1.txt に静的回帰の実行結果を保存。
実RTLのED4C/5C/6C/7Cの制御表検証、抽出MLT式524,288ケース、
prefix10ケース、push phase162到達ステップ、独立フレーム3,888ケースPASS。
既存静的回帰もPASS。run_native_n11d1.sh は既存sim/tests環境で利用。
Icarus Verilog/vvpがないためRTLコンパイル・RTLシミュレーションは未実施。
新規COMも生成・静的検査のみ。Gowin合成、配置配線、実機、性能は未測定。
新規MLT用AND-ORによりLUTが増える可能性、合成最適化で配線経路に
想定外の変化が生じる可能性あり。54MHz制約を満たすことは未保証。

【残工程】
N11d1: 今回のタイミング改善・実機回帰・Commit。
N11d2: 必要なら実測クリティカルパスに基づきSP/デコード経路再改善。
N11e: IM0対応範囲と割込み/MADL・NMI・IM1・IM2の総合監査、
       未検証prefix/WAIT/DMA/条件付き・RST系の網羅。
N12: 全命令・境界・Z80互換、Fmax・Logic・DSP、性能・Z80BENCH比較、
     SDC/MCP最終評価。
正式版: 検証済み仕様・制約・残課題・リリース整理。
