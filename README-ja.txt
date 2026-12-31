v0.5.0n12a1 — N12a黒画面の切り分け用比較版
================================================
N12の実機PASS版を基準に、LEA、PEA、ED/DD/FD間接LDの
native_ctrl -> data_long の3箇所だけ変更した。
N12aで追加したSIL/LISの即値LD、絶対Aアドレスの変更は全てN12に戻す。
原因を確定した修正版ではなく、変更群を切り分ける比較版。
SDC、MCP、ALU、Address ALU、control.v、extint.v、y80_top.vは変更なし。

適用: N12、N12aどちらの状態からでも
fpga/Y80e_ADL/core_src/datapath.v を上書きするだけ。
changes-from-N12.diffは確認用。ファイル上書き後にdiff適用しない。
N12aは未検証のため正式コミットしない。
まずN12で正常だった保存済みビットストリームを再書込みしMSX起動確認。
次にN12a1をPlace Option=0でビルドし、Fmax/setup/holdを取得。
MSXロゴ、BASIC/MSX-DOS起動確認まではADL COMを実行しない。
起動できたら RUN12A1.BAT（N12の42本＋4本＝46本）を実行する。
ADL31E/D/X/YはN12aで配布済みCOMと同一。新規COMではない。
ADL31WはSIL/LIS即値/絶対LDがN12仕様に戻るため対象外。
既存の個別割込み5本は別途実行。
Space Manbow起動・プレイも確認。Z80BENCH不要。

N12だけ起動しN12a1も起動不可: LEA/PEA/間接LD変更群または配置配線を調査。
N12とN12a1起動: N12aの即値/絶対LD変更群または配置配線を調査。
両方不可: 電源、書込対象、SD/HDMI、既存版も含めて環境を確認。
いずれも論理とタイミングの区別にはGowinレポートを使用する。
N12a Timing Reportも保存して報告してください。
論理的にZ80の52h (LD D,D) をSILとして解釈する実装が既にあるため、
SIL+LD rr,nnが実際にBIOSにあれば、N12aでは従来と違って
3バイト目まで取得する。これは原因候補であり、実ROMで確認できていない。

検証: N12とのソース差分が3箇所だけであることを確認。
既存の静的回帰12スクリプトPASS。N7c1のPEA参照式のみN12a方式を反映。
RTLコンパイル、Gowin、実機は未実施。
