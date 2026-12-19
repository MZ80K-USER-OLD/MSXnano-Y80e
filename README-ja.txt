v0.5.0e4: IX/IY signed-displacement ADL address generation
Base: confirmed v0.5.0e3e
対象: fpga/Y80e_ADL/y80e_core.v のみ。MSXNano_normal、ラッパー、memory、
Gowin project、SDC、CE、READ_SETUP=5、GAP=4 は変更なし。

適用方法:
1. v0.5.0e3e をコミット済みの作業ツリーで以下のどちらか一方。
   - git apply --check changes.diff → git apply changes.diff
   - 本 ZIP の fpga/Y80e_ADL/y80e_core.v で同パスのファイルを上書き
2. ADL版 Gowin project をビルド。実機書き込み。
3. MSX/MSX-DOS/SofaRun/Space Manbowを確認。
4. tests の COM を SD カードにコピー、ADL01〜07、ADL08B、
   ADL09、ADL09S を個別に実行。各 START/PASS/DOS 復帰を確認。
   ADL08（Bなし）は旧テストなので不要。COMは私有RAMを破壊的に使用する。
   ADL09S はCOM内の予約データと私有RAMを使用。ADL09は私有RAM01〜04バンク
   の指定アドレスに書き込む。重要なデータを私有RAMに残さないこと。
5. Gowin Timing Report / Resource Report を取得。
   e3e CPU Fmax=58.381MHz を比較基準とし、54MHzクロックのSetup/Hold、
   MCP維持、CLS、LUT、レジスタ数を確認。
   Fmax はまだ測定していない。CPUクロックを変更しない。

追加命令（DD/FD 7E,77 のみ）：LD A,(IX/IY+d), LD (IX/IY+d),A。
data_long=1のときADR2で24bitアドレスを選択。dは符号付き8bitのまま。
従来の専用アドレスALUの16bit和を17bitにしてキャリー取得。
正変位・キャリー=1で上位+1、負変位・キャリー=0で上位-1。
補正候補を下位加算と並列生成し、キャリーと符号で選択。
Z80短アドレスは従来どおりMBASE:下位16bit。
IXU/IYUの既存16 FFが使用されるため合成で残る見込み。
他のインデックス命令、LEA、24bit演算、スタック等は今回未拡張。

シミュレーション: Icarus Verilog 12.0。sim/run.sh によるCOM全10本の
コア試験PASS。ADL01〜08BのCEサイクル数はe3eと完全一致。
ADL09/09S は旧e3eでは意図どおりFAIL。上位補正禁止、借り禁止、
幅判定禁止の故障注入でも意図どおりFAIL。sim/results.txt参照。
v050cのラッパー＋アドレスデコーダー（SETUP=5/GAP=4）と
仮想RAMによる接続試験でもADL09/09S PASS。sim/run_wrapper.sh参照。
FFFFアクセス20回でMSX側MREQ非アクティブを確認。
実際のSDRAMコントローラ、VDP、MSX-DOS本体、実機タイミングは対象外。

基準コア SHA256:
a902b272ce9dedb491f7304b979323e9a79ae3b06ccee7ce3899bb6a9d54f345
変更後 SHA256:
759e36a44f428a5213cea5d2f684b242d98dd93fcf18c7b5c2c51139d5008401
