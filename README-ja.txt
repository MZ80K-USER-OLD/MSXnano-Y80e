v0.5.0n11b2 — Fix overlapping ALUB selection for OUTI2/OUTD2
=========================================================
基準: N11b（N11a Git Commit済み）。
これはN11bのPlace Option=2のimplアーカイブと異なる、新しいRTL修正版。
N11b1（Zフラグ暫定修正）は不要。適用済みなら取り消す。

【原因】
control.v: ALU B入力選択のWR1A状態、casex({page_reg,inst_reg})
parallel_caseでED A4/ACがALUB_BBとALUB_HL両方に記述されていた。
ALUB_BB=13'h0005、ALUB_HL=13'h0010。両方の選択がORされた場合、
ALUB_BCとALUB_HLが選択されるため、共通AND-OR MUXの結果はBC|HL。
AB_SHRでその上位バイト（B|H）が複製され、(B|H)-1がBへ書き戻る。
観測値B=0Ch、0Dh、FEhに一致。Zフラグが0になるのはその結果。
ADL=0/1両方で再現、通常OUTD(ED AB)は正常。
オリジナルY80eの同表に重複が存在。I16追加による直接の仕様バグではない。
合成後の物理信号を測定したわけではないので実機で修正結果を確認する。

【修正】
ALUB_HL側の重複2行だけ除去し、ALUB_BB側を維持。
ALU、バイト複製、Zフラグ生成、I16、レジスタ書戻し、IRQ、状態遷移、
CPUのCE、ラッパー、SDRAM、VDP、SDC/MCP、非ADL版は変更なし。
datapath.vはN11bの未変更原本（N11b1の暫定修正を戻すため同梱）。

【適用】
リポジトリのN11b（または同じN11bに暫定N11b1だけ適用した状態）を保存。
ZIPをリポジトリルートに展開し以下を上書き。
 fpga/Y80e_ADL/core_src/control.v
 fpga/Y80e_ADL/core_src/datapath.v
他の版や独自変更のあるファイルに無条件に混用しない。
changes.diffはN11bとの差分確認のみ。ファイル上書きとdiff適用を重ねない。
Gowin: 直近のPlace Option=2で同条件比較（初回は0でもよいが混同しない）。
既存Include Path、SDC/MCPを維持。sim/とtests/はGowinに登録不要。
新規COM/BATなし。既にSDカードにある診断COMとテストを使用。

【実機検証】
1. MSX-DOS起動後、ADL25Dを単独実行。ADL25I PASSとDOS復帰を確認。
2. ADL25Mを実行。11ケースをtests/ADL25M_EXPECTED.txtと比較。
   B1はZ=11、BCのB=00、B2はZ=00、B=01。
   F.bit6とHL/BC/DEの期待値も一致すること。ENDだけではPASSでない。
3. 上記成功後、RUN11B.BAT全37本PASS・DOS復帰。
4. ADL27V、ADL27Bを順に単独実行しPASS・DOS復帰。
5. SofaRun、Space Manbow、Timing Report取得。
FAILやフリーズ時はそこで停止し、表示内容を保存・再起動。
ADL25Mは従来同様PSGレジスタ選択ポートA0h、私有RAMの使用を前提。
Z80BENCHは性能測定時のみ。

【ローカル検証】
sim/check_native_n11b2.py（Python3）: WR1Aの全4096入力を照合。
異なる選択出力を同時指定する組み合わせ16 -> 0、従来のfirst-match
出力4096/4096一致。同一出力グループ内の冗長パターンは変更しない。
実測の3種類のB故障値をOR選択モデルで再現。
修正B入力のB/H全65536組み合わせをモデルで確認。
既存5本の静的検査もPASS。実RTLコンパイル/シミュレーション・Gowin合成/
タイミング・実機は未実施。従来検査のfirst-matchだけでは競合を検出できなかった。
今後、他のparallel_case制御表でも異なる出力への重複を監査する。

【残り工程】
N11b2: 今回の回帰解消と実機確認、Fmax/Setup/Hold。
N11c: MADL=1割込みフレーム、RETI.L/RETN.L、モード復帰。
N11d: 混在CALL/RET/RST、SPS/SPL切替・復帰。
N11e候補: IM0、NMI/IM1/IM2全モード・境界監査、デコード競合監査。
N12: 命令網羅・境界・性能・互換性評価、面積とFmax、Z80BENCH。
正式版: 対応範囲と未検証項目明記。
