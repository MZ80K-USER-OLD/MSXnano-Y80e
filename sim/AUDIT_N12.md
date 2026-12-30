# N12 eZ80互換性の監査 (第1段階: JP)
基準: N11e (実機40 COM + 個別IRQ5本 PASS, Fmax 54.707MHz, Logic 70%).
参照: Zilog eZ80 CPU User Manual UM007715-0415
https://www.zilog.com/docs/UM0077.pdf
- Table 12–13: 40/49/52/5B 幅指定、伝統的なプリフェクスより前。
- Table 15–16: JP immediate / JP (HL/IX/IY) のモード切替。
- Table 58: JP cc。条件成立時だけPC/ADLが変わり、不成立でも指定幅のoperandを消費する。
- Table 22: IM0。RST 8種とCALLを認識し、他のopcodeはNOPとして扱う。
- Illegal Instruction Traps: 標準eZ80にはTRAP動作がある。Z80互換の要求と両立する方針は未決定。

## N12で修正済み（ソース・静的検証のみ）
- 原因1: jp_absがnative_ctrlで条件付きJPを限定していた。幅指定が付くとnative_ctrl=0のため、.LILの第3operand取得とモード更新が未接続だった。
- 原因2: ctrl_indirectがnative_ctrl限定。JP.L/JP.S (HL/IX/IY) のPC上位選択とADL切替が未接続だった。
- 変更: jp_absの条件を幅指定ありにも拡張。条件不成立時は既存CONTROLがPCAに入らないのでJP commitが発生しない。既存jp_extraで第3byteを読む。
- 変更: ctrl_indirectを幅指定ありにも拡張し、既存PCOでADLを更新する。上位byteはdata_long=1でrr上位、0でMBASE。PC書き戻しとアドレス発行で同じctrl_indirect_bankを共有。
- 非ADL・幅指定なしの通常JP cc/JP (rr) 経路は変更しない。
- 新規状態・レジスタ・ALU・クロック・CE・MCPなし。

## 比較対象と残り確認
| 分類 | 現状と残作業 |
|---|---|
| JP cc / JP (rr) | N12で修正。ADL30J/Rを新規用意。実機未確認。 |
| CALL/RET/RST・混在フレーム | N11d等の実機検証済み範囲を回帰。全条件、MBASE非0、境界はRTLベンチ要。 |
| ALU・レジスタ・ブロック | N11e実機既存範囲PASS。全フラグ・各条件・幅組合せの完全保証は未実施。 |
| LEA/PEA・複数バイト間接LD | datapathのlea24/pea24/ind_rr_opcodeがnative_ctrl限定。合法な幅指定・短モードの挙動を命令ごとに照合する必要あり。 |
| 即値/絶対アドレスLD | ld_imm24= data_long && imm_long。特殊なSIL/LISのoperand消費、上位byte挙動を監査する必要あり。 |
| ADLプリフェクス・IRQ/WAIT/DMA | 正規の順序を維持。複数プリフェクス、割込み境界、WAIT保持、DMA介入の実RTL検証は未実施。 |
| IM0 | eZ80のRST8種/CALL/その他NOPは実装済。MSXはFFh実機確認。CALLのoperand取得、PC復帰、全256 opcode × 4モードのRTL検証は未実施。Z80実機の任意命令IM0とは区別。 |
| IM1/IM2/NMI | MSXで実行可能なIRQテストPASSの範囲を維持。固定ベクタやNMIの全モードはCPU単体ベンチ要。 |
| TRAP/未定義opcode | eZ80のTRAPとZ80互換（従来の未定義opcode処理）に相違がある。仕様決定後に実装または明示的な非対応とする。 |
| 非ADL版 | 変更なし。 |
| 性能/資源 | N11eと同条件Place Option=0で再評価。CPU54MHz setup/hold、その他ドメインの残違反も分けて報告。 |

## 次工程
N12a: LEA/PEA/間接LD/特殊幅のLD監査・修正（近いものをまとめる）。
N12b: プリフェクスとIRQ/WAIT/DMA境界、IM0/MADLの最終検証。
N12c: 命令票・未定義命令/TRAP方針、Z80互換回帰。
N13: CPU・ラッパータイミング最適化（VDPタイミングは別管理）。
N14: Z80BENCH/BASIC性能測定。
正式版: 検証済み仕様・制約・残課題の整理。
ここで全命令の完全監査済みとはしない。追加COMは監査結果で必要と判明したものを一括生成する。
