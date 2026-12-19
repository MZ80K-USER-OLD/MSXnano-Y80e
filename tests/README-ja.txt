Y80e ADL テスト一括セット v0.5.0e4 用 + 将来実装用
2026-12-19

全 COM を SD カードにコピーしておいて構いません。
今すぐ実機で実行するのは、v0.5.0e4 のファーム書き込み後に以下10本だけ。
ADL01, ADL02, ADL03, ADL04, ADL05, ADL06, ADL07, ADL08B, ADL09, ADL09S。
RUNNOW.BAT はこの10本のみ呼び出す。まず個別実行推奨。
ADL10以降は先行作成した将来のテストで、実行する命令が未実装のうちは
実行しないこと。未実装の命令はFAILだけでなく暴走やフリーズも起こりうる。
PASS/FAIL のほか DOS プロンプト復帰を確認。フリーズ時はリセット。
全テストは MSX-DOS 上で MBASE=00、通常 IM1、MADL=0 の起動直後を想定。
私有RAMを破壊的に使用するため、私有RAMに重要なデータを残さないこと。
末尾の番号/英字はテストIDであり、今後のバージョン番号とは別。
追加命令の実装範囲が確定した段階で、対応するCOMを順に解禁する。

実機解禁済（今回の新しいRTLシミュレーションでPASS、実機は未確認）:
ADL01   JP.LIL/SIS
ADL02   MBASE read
ADL03   MBASE write
ADL04   private RAM read/write/execute
ADL05   MBASE switch/restore
ADL06   24-bit PC 64KB boundary
ADL07   FFFF slot isolation
ADL08B  LD A,(HL/BC/DE), LD (HL/BC/DE),A
ADL09   IX/IY indexed A read/write, d=0,+127,-128, carry, borrow
ADL09S  short/long suffix and legacy Z80 indexed read/write

今後用（実機未解禁; 対応の実装後に実行）:
ADL10   HL/IX/IY 一般8bitレジスタ間接、即値書き込み
ADL11   BC/DE/HL/IX/IYの24bit INC/DEC
ADL11A  24bit ADD/ADC/SBC (HL/IX/IY)
ADL11F  ADC/SBC 24bit Z/S/PV/C flags、結果の3byte検証（ADL12必要）
ADL12   3byte絶対メモリ LD (nn),rr と LD rr,(nn)
ADL13   (HL)/(IX+d)/(IY+d) ALU、CP、INC/DECメモリ
ADL13B  CB/DDCB/FDCB: RLC, BIT, SET, RES
ADL14   EX DE,HL / EXX 上位byteを含む交換
ADL15   LD SPL,nn、3byte PUSH/POP、64KB境界
ADL15X  LD SP,HL/IX/IY、LD SP,(nn)、LD (nn),SP、EX (SP),rr
ADL16J  24bit条件JP、JP (HL/IX/IY)
ADL16R  JR正負変位でPCの64KB境界を横断
ADL16C  native 24bit CALL/RET、非ゼロ上位PCのreturn address検証
ADL16F  条件CALL/RET（成立・不成立）
ADL17   LDIR/LDDR、転送元・転送先64KB境界
ADL17C  CPIR/CPDR、Z/ポインタ、LDIのBC 24bit借り
ADL18   LEA BC/DE/HL/IX/IY,IX/IY+d
ADL18M  MLT BC/DE/HLの16bit結果
ADL18P  PEA IX/IY+d と3byte POP
ADL19   eZ80追加命令 LD rr,(HL/IX+d/IY+d)、LD (HL/IX+d/IY+d),rr
ADL20S  LD HL,nnのSIS/SIL/LIS/LIL幅（未定義上位byteは比較しない）
ADL20C  CALL.SIL/CALL.LIS + RET.L、02h/03hモードマーカー
ADL21R  ADL RST 全8ベクタ、3byte return address
ADL22I  ADL IM1、VDP割り込み、RETI
ADL22V  ADL IM2、全vector値に対応するテーブル、I復帰、RETI
ADL22N  ADL NMI、RETN。外部NMI入力を操作する手段がある場合のみ。
ADL23A  MADL=1でADL中のIM1、RETI.L、03h marker
ADL23Z  MADL=1でZ80中のIM1、RETI.L、02h marker

注意（ADL21R以降）:
MBASE=FF をED6Eで確認後にのみ、私有bank00のRST/IRQ/NMIベクタへ書き込む。
MBASE一致時にMSX空間、それ以外は私有RAMという現在のラッパー仕様が必須。
ADL22I/V, ADL23A/Z はVDPの垂直割込みが発生する環境でのみ試験する。
VDP status0 (port99h) を読みIRQを解除する。実機のVDP状態及びIRQ配線が必要。
ADL22N は外部NMI入力を実際に発生させる必要があり、該当機能がない構成は対象外。
HALTで永久待ちせずカウント付きポーリングを採用。未実装CPUではタイムアウトの
処理そのものが機能しないこともあり、この限りではない。
IRQ試験は終了処理でDI、IM1、RSMIX、MBASE=00に戻してDOSへ復帰。
IM2はIを退避し復元する。NMIは意図しないタイミングで入力しないこと。

検証状況:
ADL01-09S: v050e4実RTL Icarus Verilog PASS。
ADL10-23Z: 作成したテストコードの期待値・分岐・帰還を限定的なPython参照モデルで
確認した段階。RTL/Gowin/実機での検証ではない。
割込み5本は参照モデルが人工的にイベントを注入した検証のみ。
実際のIRQ/NMI、VDPとの結線、アービトレーション、タイミングは未確認。
必要に応じて実機検証でテストの改善・追加が発生する可能性がある。
標準eZ80全命令の網羅的な適合性テストではない。

SOURCE 内:
各COMのASM、生成スクリプト、限定参照モデルと検証ログ。
旧ADL08 (Bなし) は含めない。
SHA256SUMS.TXT は全COMのハッシュ。
参照仕様: Zilog eZ80 CPU User Manual UM007715-0415
https://www.zilog.com/docs/UM0077.pdf
