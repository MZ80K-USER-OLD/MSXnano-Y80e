v0.5.0d: v0.5.0cに上書き。ADL専用SDRAM接続。
既存32bit SDRAMのCPUスロットを共用し、Mapper/MegaRAM優先、拡張要求を追加。
書込みデータは既存cpu_dout共用（ラッパーが完了まで保持）。ext_doneは読出しデータ格納後に有効。
未割当はラッパーでFFh応答。SDC、VDP、SDRAM 108MHzのシーケンスは変更なし。
ADL/MBASE固定のため実機拡張アクセスは未検証。Gowin/HDLシミュレーション未実施。
既存16bit版は変更しない。32bit SDRAM構成専用。
