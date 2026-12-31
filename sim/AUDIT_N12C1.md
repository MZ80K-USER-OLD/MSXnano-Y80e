# N12c1 互換性監査・次工程

## 相対分岐
基準N12bのctrl_relはnative_ctrl = adl_mode && !prefix_validを要求。
幅プリフェクス付きJR/DJNZでPCの上位bank補正が無効になる。
JRの相対変位は符号付き8bitで永続PC幅に従う方針。PC上位計算自体の
式は既存のまま。N12c1ではPC幅判定だけを修正する。
Zilog eZ80 CPU User Manual UM007715-0415, pp.187–188 (JR),
DJNZ、Illegal Instruction Traps (p.46)。
https://www.zilog.com/docs/UM0077.pdf

## 8bitインデックスレジスタ
IXH/IXL/IYH/IYLはeZ80公式の8bitレジスタ。Z80で非公式とされる
ものでも、eZ80のDD/FD opcode mapの合法命令はTRAP対象外。
Y80e N12bのcontrol.v、defines.v、datapath.vに存在するALUB_IXH/IXL等、
WREG_IXH/IXL等を維持。テストでは上位byte IXU/IYUの保持を確認。
LD H,(IX+d)はH、LD L,(IY+d)はLであり、index halfではない。
Zilog eZ80190 Product Specification, Tables 107–109:
https://www.zilog.com/docs/ez80/ps0066.pdf

## TRAPは次工程 (N12c1では回路追加なし)
設計案: MSX互換のためZ80モードの従来動作を維持し、ADLでのみ
公式eZ80表にない命令をTRAP対象にする (標準eZ80との差を明示)。
ADLのTRAPでは現PCをSPLに3byte退避、MADL=1なら03hをさらに退避、
000000hに分岐する。幅プリフェクスの短/長指定があっても
永続ADLモードを参照する設計とし、正常な幅プリフェクス自体、
合法なIXH/IXL/IYH/IYL及びCB系を誤判定しない。
Z80で通用する別名命令とeZ80公式命令の違いを明文化する。
現CPUのMAIN/ED/DD/FD/CB/DDCB/FDCB命令表を完全に突合後、
既存RST/混合スタック回路の再利用を検討する。
不正命令の検出時に通常命令の書戻し、演算、余分なメモリアクセス、
割込み受付を実行しないことを検証する必要がある。
PC戻りアドレス、MADLの03h、境界でのSPL退避、IRQ優先順位も検証。
MSXの000000hはBIOS等と共有されうる。安全な試験用ベクタと
復帰手段を用意せずに実機DOSからTRAPを直接起こす試験は行わない。
固定ベクタを制御できるCPU単体シミュレーションが望ましい。
N12c1で全eZ80命令の完全互換を保証するわけではない。

## 継続仕様
幅プリフェクスとDD/FD/ED/CBの継続中はマスク可能IRQとNMIの
受付禁止。反復ブロック命令の反復境界は例外。
外部NMI/DMA/WAITの到着位相検証は別途残る。

## N13への引継ぎ
N12a4の54MHz Setup余裕は28ps、Fmax 54.080MHz。
N12a2のFmax 56.298MHzを比較目標とし、N12bとN12c1の
同条件Place Option=0 Timing Reportを測定する。
加算器には高速キャリー回路が確認済み。通常ALUとAddress ALUを分離し、
アドレスの入力選択・出力選択、および配線遅延の低減を優先。
