v0.3.0 / Tang Nano 20K
v0.2.2にfpga/Y80e/y80e_msx_wrapper.vを上書き。
STEPの低速CE制限解除。INSPECT維持。内部CE最大27MHz相当。
SETUPに8クロックの固定ガード追加（完了通知ではない）。
ACCESS/GAP/WAIT_n/SDRAM/top.vは変更なし。
Gowinビルド・シミュレーション・実機未検証。
