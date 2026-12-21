Y80e Native24 v0.5.0n1 — レジスタペアとALUA/ALUBの24bit統合
基準: 実機検証済みv0.5.0e12d（Gowin、MSX-DOS、RUNNOW.BAT 31本、SofaRun、
Space Manbow、Timing Report取得、Place=0/2両方で動作確認済み）。
e13aの実機検証結果は未報告のため、e12dをベースとする独立ブランチ。
既存16bit拡張ADL版と非ADL版は保存し、Gitの新ブランチで作業する。

【N0評価結果】100MHz制約・Place=0・Route=0・GowinSyn・GW2AR-18C
                           A_split     B_inferred  C_primitive
Fmax MHz                   142.806     148.255     97.017
Logic (PnR)                120         104         108
LUT (PnR)                  92          78          74
ALU (PnR)                  28          26          34
CLS                        102         98          100
Setup slack ns             2.997       3.255       -0.307
Setup violated endpoints   0           0           2
Hold violated endpoints    0           0           0
Bは連続24bitキャリーチェーン。CはC4/C8/C12/C16を外部に取り出す位置で
専用配線が途切れ、最悪経路で合計5.466nsの一般配線遅延を確認。
N2ではBの自動推論方式を第一候補として使う。
これらはALU単体の配置配線結果で、CPU全体の速度保証ではない。
動作のRTLシミュレーションは未実施。

【N1変更】合成対象は fpga/Y80e_ADL/y80e_core.v のみ。
- BC/DE/HL、裏BC/DE/HL、IX/IYの8本を24bitレジスタ変数として一体化。
  既存の24個のバイトCE、書き込みデータ、優先順位、書き込み時刻は維持。
  下位16bit clearb/上位8bit resetbの既存リセット条件は維持するため、
  異なるalwaysブロックから重複しないビットスライスに書く。
  旧レジスタ名はシミュレーション観測用の読み取り専用エイリアス。
- EXXのバンク選択を24bit単位に統合し、旧下位16bit出力はスライスから生成。
- AMUX、BMUXの演算オペランド出力を24bit化し、上位8bit専用の入力選択式を削除。
  選択制御ALUA=15bit、ALUB=13bitは変更しない。
  AB_SHRは従来どおり下位16bit内のみの処理。
  現行動作との等価性のため、PC/M2の上位はまだ拡張せず0を返す。
  SPは従来どおりSPS/SPLの下位選択とSPL上位を使う。SPの再設計はN5。
- ALUMATH(16bit)、8bitキャリーセレクト、DATA_BUS(16bit)、フラグ制御、
  アドレスALU(16bit)、PC、SPS/SPL、マイクロコード、メモリバス、
  ラッパ、CPU54MHz、SDC/MCP、非ADL版は変更しない。
- 新規FF、追加実行ステートなし（設計上）。配置配線の効果は未測定。
  N1で既存動作を検証後、N2で24bit連続加減算器に置換する。

【適用手順】
1. e12dをCOMMIT済みにする。e12dのコミットから新ブランチ y80e-native24
   を作る。現在e13aを適用している場合はそれを別コミット/ブランチで保護し、
   e12dのコミットを起点とする。e13aにこのパッチを直接適用しない。
2. プロジェクトルートで git apply --check changes.diff を実行し、
   成功したら git apply changes.diff を実行する。
   または同梱core.vを同じ場所へ上書きする（両方行わない）。
3. ADL版Gowinビルド。Place Option=0（e12dと同条件）、既存のSDC/MCPを維持。
4. MSX-DOS起動、従来のRUNNOW.BAT 31本全PASS、SofaRun/Space Manbowプレイ、
   Timing/Resource Report取得。新規COMは不要。同梱31本はe12dとバイト同一。
   ADL20S/ADL20Cはまだこの版で実行不要。
5. impl ZIPを共有する。

【e12d比較基準】
Place=0 CPU Fmax55.286MHz、setup余裕+0.431ns、CPU setup/hold違反0、
CPU LUT3621、ALU102、FF554、CLS9045/10368、BSRAM42/46。
N1の目標は機能等価、54MHz維持、CPU setup/hold違反0、31本全PASS。
LUT/CLSが増えた場合は原因を分析する。N1単独で改善を保証しない。

【検証】
従来のrun_static.sh検査は、変更に伴う構造チェックの4ファイルを調整後すべてPASS。
追加check_native_n1.py: 実RTLのMUX選択項を読んだ二状態モデル278528ケースPASS、
8レジスタの24byte CE/データ対応PASS。e12dのcoreを引数にして実行すると、
リセット/書き込みprocessがビットスライス改名以外同一であること、
アドレスMUX式が同一であること、datapath/aluamux/alubmux以外のモジュールが
バイト同一であることを比較する。いずれもPASS。
git apply --check、適用後ファイル同一、全31本のCOM/BAT/ASM同一も確認。
本環境にはIcarus Verilog/Gowinなし。RTLコンパイル・シミュレーション、
Gowin合成・配置配線・実機検証は未実施。特に同一24bitレジスタの
非重複スライスを異なるリセットprocessで書く構成はGowin合成時確認する。
results_static.txtは実際の検証ログ（命令モデルPASSはRTL実行PASSではない）。

【残工程】
N0 完了。N1 今回（実機31本の回帰確認待ち）。
N2 24bit連続ALU・キャリー/フラグ処理（B方式、基本2クロック維持）。
N3 DATA_BUS・書き戻し統合。N4 重複デコード整理。
N5 PC・アドレス・SPS/SPL整理（常時24bit演算と互換モード）。
N6 面積/タイミング最適化と性能測定。
e13相当: 幅プリフィックス・混在CALL/RET/RST (ADL20S/20C)。
e14相当: ADL IM1/IM2/NMI (ADL22I/V/N)。
e15相当: MADL割込み (ADL23A/Z)。最終全命令仕様照合、38本予定テスト。
キャッシュはADLの安定化後、別工程。

旧core SHA256: 752b8711ac4c0a14908b2eeace398360c60c4ed5b451a9be82d91224908f3d9a
新core SHA256: 19f925b721e1f0dc8f0bb44f028bc28de7f5076938b22b67d4b24397da4ad41b
