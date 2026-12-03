v0.3.7 SDC検証パッチ（v0.3.6専用）
fpga/tang20k.sdc を上書き。RTLは変更しない。
DATAPATH Q→Dのみ setup 2。HoldはGowinの自動復元に任せる（SUG940）。旧T80/SD制約は変更しない。
合成ネットリスト324 FFのCEがcpu_ce=0で全て0になることをLUT INITから確認。
Gowin未実行。3.8で新制約Actived、3.7の例外経路でSetupのエッジ差37.037ns、Holdのエッジ差0nsを確認すること。Holdが同一エッジでない、対象外に適用、ピン未解決の場合は採用せず報告すること。
連続cpu_ceを許すv0.3.5/v0.4.0には使用禁止。ビルド後implを保存し実機検証。
