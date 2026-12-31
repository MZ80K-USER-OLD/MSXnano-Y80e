Y80e v0.5.0n12b — 幅プリフェクス境界・ED制御命令のWAIT解除
===========================================================
基準: N12a4 (ユーザー実機報告: Place Option=0、新規合成警告なし、
MSXロゴ・MSX-DOS起動、RUN12A4.BAT 48本全PASS・DOS復帰、
SofaRun・Space Manbow動作、Timing Report取得)。
Fmax/Logic等のレポート数値は未提示。

変更対象: ADL版のRTL 2ファイルのみ
  fpga/Y80e_ADL/core_src/datapath.v
  fpga/Y80e_ADL/core_src/y80_top.v

1. SIS/LIS/SIL/LILの直後の命令取得(IF1B)は同じ命令の一部。
   既存のprefix_pendingを用い、IRQ/NMI/DMAの保留要求を
   この区間の状態遷移と外部バスの受付判断から除外する。
   DATAPATHの生の保留信号はそのまま保持経路に接続する。
   通常の命令境界では従来と同じ受付・DMA優先順位を維持。
   RREG_EMU時、DMA保留中でも継続命令取得をR更新対象にする。
   実機で問題を再現した変更ではなく静的監査による防御的変更。
2. ED6D/6EのMBASE書込/読出、ED7D/7EのSTMIX/RSMIX。
   WAIT解除時のDEC2の更新をld_ctrlで判定し、前回CEの
   WAIT履歴(wait_st)による取りこぼしを防ぐ。
   非ADLでのMBASEアクセス条件は維持。
3. 新規FF、ALU、クロック、SDC/MCP、wrapper、SDRAM、
   VDP、非ADL版の変更はなし。合成回路量・Fmaxは未測定。

適用:
  1. N12a4のソースとbitstreamをCommitまたは比較用保存。
     BASE_N12A4_SHA256SUMSは基準RTLの照合用。
  2. 上記2ファイルのみ上書き。changes.diffは確認用。
     上書きとdiff適用を重ねない。
  3. Gowin Place Option=0で1回ビルド。
  4. SDカードにtests直下の7 COMとRUN12B.BATをコピー。
     ADL32P/Qは新規、5つのIRQテストは従来のもの。
     従来48本のCOMは削除しない。SOURCEはSDへ不要。
  5. MSXロゴ表示とMSX-DOS起動を確認。
     RUN12B.BATを1回実行。55本のPASSとDOS復帰を確認。
     別バッチと同じCOMの個別実行は不要。
  6. SofaRun・Space Manbow・Timing Reportを確認。
     Z80BENCHは性能測定段階まで不要。

新規テスト:
 - ADL32P: Z80/ADL起点 × 4幅 × 4種類 = 32グループ。
   即値LD、DD CB、FD CB、CBと幅指定の組合せ、
   続く無指定命令の幅・取得長・結果、バンク別メモリを検査。
 - ADL32Q: MSX BIOSのIM1割込みを有効にして混合幅命令を
   繰り返し実行。BIOS JIFFYの変化が4tick以上必要。
   NO_IRQ時はVDP割込みの発生状況も要調査。
   このテストだけでは割込み到着位相を全網羅したことにならない。
 - 既存5本 ADL27V/B、ADL28V/S、ADL29IもRUN12Bに統合。
   RUN12Bは55本すべて異なるCOM。重複実行不要。
   FAILが出たらCOM名と全文、フリーズなら最後のSTARTを記録。

静的検証: sim/VALIDATION_N12B.txt
   15スクリプトPASS。追加分は境界論理128組合せ、
   WAIT解除・CE間隔・ED制御モデル11,520ケース、
   N12a4との差分厳密照合、2 COMの独立再組立、バッチ55本照合。
   simのスクリプトは完全なN12a4プロジェクトに上書きして使う
   (既存のRTL、COM、旧BATおよびSOURCEも必要)。
   比較用兄弟ディレクトリnative_N12a4があれば差分照合も実施。
   sim/run_native_n12b.shはIcarus Verilog用の指向性ベンチを
   2本実行する。WAIT解除テストと保留ラッチ注入テスト。
   Icarus/Verilatorがないため、このベンチは未実行。
   Gowinの合成・配置配線、実機での動作は未実施。
   外部DMA/NMI要求の位相・WAITストールの実RTL検証は残る。

黒画面等の場合は保存したN12a4 bitstream/ソースに戻して比較。
N12a4、N12bのTiming Reportも保存し、Fmax/Logicを比較する。

残工程:
 N12b  幅プリフェクス・IRQ/WAIT/DMA境界 (今回)
 N12c  eZ80互換性最終監査、TRAP/未定義命令方針、残規模の確定
 N13   CPU/ラッパー高速化、Logic削減
 N14   Z80BENCH/BASIC性能測定、正式版整理
 次段階のテストは監査結果を踏まえまとめて作る。
