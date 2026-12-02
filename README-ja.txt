v0.3.4 STEP / INSPECT 並列化（実験版）
基準: v0.3.3 実機確認済み。2026-12-02
変更: wrapper のみ。top.v は v0.3.2 のまま。
INSPECT で要求がなければ cpu_ce=1 として連続実行する。
要求があれば cpu_ce=0 とし、従来通り SETUP に移行する。
GAP 後の STEP は処理済み要求が残っていても必ず1回進める。
SETUP / ACCESS / GAP は変更なし。
適用: v0.3.3 をバックアップし fpga/Y80e/y80e_msx_wrapper.v を上書き。
従来の MSXNanoTang20K_normal.gprj でビルドする。
確認: タイミング解析、Logic、MSX/MSX-DOS、SofaRun、スペースマンボウ、速度、長時間動作。
未検証: RTL シミュレーション、Gowin ビルド、実機。要求レジスタから cpu_ce へのタイミングに注意。
