Y80e v0.5.0n12a3a — 診断切替をIF1Bに移動・状態読戻し追加
=============================================================
N12a3実機: MSXロゴ、MSX-DOS起動成功。Gowin Place Option=0、
新規合成警告なし。ADL31L/BはBC_Z_LIS、ADL31SはBC_Z_SIL_LENでFAIL。
従来47本の全結果、SofaRun/Space Manbow、Timing Reportは未確認。

原因候補:
 N12a3は診断モード更新をDEC2に置き、ld_ctrl && !wait_stを条件にした。
 ED6D/ED6EのCONTROLのDEC2はld_wait=1。
 machine.vではwait_stが前CEの!ld_ctrlなので、WAIT解除時に
 ld_ctrl=1, wait_st=1となると更新が見送られる。
 DEC2はそのCEでIF1Bへ進むため、以後DEC2で更新する機会がない。
 これは回路上成立する失敗経路。実機で実際に発生したかは未確定。
 LIS/SIL両方で初回のBCケースがFAILするのはモードが切り替わらない
 場合と一致するが、それだけでは断定できない。

今回のRTL変更はdatapath.vのみ。N12a3のLIS/SIL演算・書戻し・
 オペランド取得の本体はそのまま。診断modeの更新をIF1Bへ移す。
 ED6D/ED6EのIF1Bはld_wait=0、ld_page=0、旧opcode/pageを保持し、
 CPU CEで次命令を捕捉するタイミング。WAITの履歴条件は使わない。
 ED6D+D0..D3で2bit設定、ED6E+D4でA4..A7を読み戻す。
 両命令とも非ADL、プリフェクスなし、EDページのみ。
 通常のADL中のMBアクセスは変えない。
 診断readbackはAのmain/alternate bankに既存の書込優先順位で反映。
 追加FFなし（N12a3の2bitを使用）。制約・クロック・ALU・Address ALU・
 他RTL・非ADL版は変更しない。診断回路は正式版で除去。

手順:
 1. 安定版N12a2をGit Commitまたは比較用・bitstream保存。
    FAILのN12a3を安定版としてコミットする必要はない。
 2. fpga/Y80e_ADL/core_src/datapath.vを上書き。
    N12a2からでもN12a3からでもこの1ファイルを上書きすればよい
    （N12a3以後、他のRTLを変更していないことが条件）。
    changes.diffはN12a3からの確認用。適用不要。
 3. Place Option=0でGowinビルド1回、SDカードへ次の4ファイル上書き。
    ADL31L.COM、ADL31S.COM、ADL31B.COM、RUN12D.BAT
    COM名は同じだが中身を更新した。STARTにN12A3Aと表示される。
 4. MSX-DOS、RUN12D.BATを1回実行 (従来47本+診断3本=50本)。
    古いADL31I、RUN12A3は今回まだ実行しない。
 5. SofaRun、Space Manbow、Timing Report確認。

新COMの判定:
 MODE_OFF/SET/CLEAR/END_NO_READ:
    ED6Eによる状態読戻しが行われなかった (A=D4のまま)。
    古いビットストリーム・診断readback回路などを確認。
 MODE_OFF/SET/CLEAR/END_WRONG_MODE:
    状態読戻しはNO_READではないが、期待するA4..A7と不一致。
    モード更新、読戻し、制御タイミングを調査。
 BC_Z_LIS_UP: 上位byteが00にならない (下位/中位の比較は済み)。
 *_LO / *_HI: それぞれ下位/中位byteの比較不一致。
 *_LEN_OLD / *_LEN_NEW: マーカーAの期待と逆の値。SILでは取得回数の
    従来/修正状態の取り違えを示す手掛かり。LIS等の他ケースでは
    予期しないAの変化を示す。
 *_LEN_OTHER: マーカーAが69/6A以外。
 全PASSなら切替が実際に有効であり、両処理を各モードで確認できた。
 各診断COMはDI中に切替、読戻しを行い、PASS/比較FAILの戻り口で
 mode=00に戻してEI、DOS復帰。フリーズ時はリセット。
 FAIL情報はCOM名と表示全文を報告。黒画面の場合はN12a2へ復元。

静的検証: sim/VALIDATION_N12A3A.txt参照。
 既存静的回帰13本、抽出式、ED6D/6E制御表、WAIT解除の参照モデル、
 COMの独立バイト照合、バッチ50本を確認。
 HDLシミュレーション/Gowin/実機の実行は未実施。
 N12a3aの結果が出るまでは、元のN12aの黒画面原因も確定しない。
 検証スクリプトは全ソース・テストが揃った作業ツリーで使用。

残工程:
 N12a3a: 診断切替・読戻し実機検証 (今回)
 N12a4: 診断回路除去・正式即値LD＋全幅検証
 N12b: プリフェクス/割込み/WAIT/DMA境界検証
 N12c: eZ80互換性最終監査、TRAP/未定義命令方針
 N13: CPU/ラッパー高速化とLogic削減
 N14: Z80BENCH/BASIC実測、正式版整理
