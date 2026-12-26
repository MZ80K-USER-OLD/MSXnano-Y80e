Y80e ADL N5i: 元Y80e形式の直接include（バッチ不要）

【通常の開発】
core_src/ 内の version.v、defines.v、11個のCPUモジュールを直接編集。
hierarchy.v は元y80e-master.zipのincludeリストをそのまま使用。
y80e_core.vは2つのincludeだけを記した4行の入口ファイルです。
Gowinコンパイル時に分割ソースが読まれるため、結合バッチ・
Python・単一ファイルのRTL生成工程は一切不要です。

【初回だけ行うGowin設定】
1. 元のGowinプロジェクトに登録されている
   ../Y80e_ADL/y80e_core.v を残す。
2. Processビューから Synthesize を右クリック → Configuration。
   Synthesize > General の Include Path に
   fpga/Y80e_ADL/core_src の実際のフォルダを追加。
   プロジェクトフォルダ MSXNano_Y80e_ADL からの相対位置は
   ../Y80e_ADL/core_src。
   既存のsrcなどのパスは削除しない。フォルダ選択・絶対パスでも可。
3. core_src/*.v を個別にFile Listへ追加しないこと。
   同じモジュールの重複定義を避ける。
4. 他の合成オプション、Place Option=0、SDC/MCP、クロック設定は維持。
5. Synthesize / Place & Route を通常どおり実行する。
   include file not found なら、追加したディレクトリの実在と
   検索順を確認。古い同名モジュールを掴まないようにする。
   同梱のテストでは合成ログと生成netlistの確認を推奨。

【N5sからの注意】
以前のN5sの build_core.bat / build_core.py / check_core.bat は
使わないでください。残っている場合、削除または退避してください。
実行するとinclude入口を平坦化されたファイルで上書きするためです。
個別ファイルが正規ソース。y80e_core.vは手動編集する入口。
今後は個別ファイル編集→Gowinビルドのみ。
