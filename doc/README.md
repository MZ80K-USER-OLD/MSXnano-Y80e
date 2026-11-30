# MSXnano Y80e 移植・SDRAM改修記録

**対象:** Tang Nano 20K / MSXNanoTang20K_normal.gprj\
**基準版:** v0.2（16bit 実機起動成功版）\
**記録日:** 2026-11-29

## 1. 目的と到達点

既存G80A（T80）をY80eに置換し、まず16bit Z80互換モードでMSXを起動する。厳密なT80バスタイミング互換は初期目標とせず、将来の高速化・24bit化の基盤を作る。

実機ではMSX起動、SDカードアクセス、MSX-DOS起動、SofaRunからスペースマンボウを起動してプレイできたことが報告された。ただしT80より遅い。完全な命令互換性や長時間安定性は未確認。

![全体構成](images/architecture.png)

## 2. 改造履歴

  -------------------------------------------------------------------------------------------
  段階                    内容                                     結果
  ----------------------- ---------------------------------------- --------------------------
  v0.1                    Y80e移植、G80A互換ポートのwrapper追加    初期試作

  v0.1 normal             正式gprjへの登録変更                     ビルド対象を修正

  SDC fix                 T80専用制約14行を無効化                  TA2003解消後、実機黒画面

  v0.2                    SDRAM独立refresh、完了通知、DQ入力修正   MSX-DOS・ゲーム動作成功

  次段階                  内部ステートとバス待ちの高速化           未実装
  -------------------------------------------------------------------------------------------

## 3. CPU置換（v0.1）

`y80e_core.v` に元Y80eのRTLを集約し、同期処理に `cpu_ce` を追加、`ftch_tran` を公開、`RREG_EMU` を有効化した。`top.v` は `USE_Y80E` でG80Aとwrapperを選択する。`top_normal.v` でY80eを有効化する。

wrapperは16bitアドレス、8bitデータのMSXバスを生成する。`M1_n`、`MREQ_n`、`IORQ_n`、`RD_n`、`WR_n`、`update_addr` を出力する。

``` verilog
wire cpu_ce = RESET_n && state==STEP && clk_enable;
assign RFSH_n=1'b1;
assign Data_Reverse=~WR_n;
```

![wrapper状態遷移](images/wrapper.png)

INSPECTで要求を検出し、アドレス・データを保持する。SETUPでストローブを開始し、ACCESSでWAIT解除を確認してDIを保持、GAPでバス解放後にSTEPへ戻る。内部 `wait_req` は0固定、割り込みベクタはFFh固定、`clk_falling`、Mode、IOWaitは未使用。RFSH_nはHigh固定であり、v0.2ではSDRAM側を独立させて対応した。

## 4. GowinプロジェクトとSDC

正式ビルド対象は `fpga/MSXNano_normal/MSXNanoTang20K_normal.gprj`。ルートgprjとbuild.tclは変更対象外。追加登録は以下。

``` xml
<File path="../Y80e/y80e_core.v" type="file.verilog" enable="1"/>
<File path="../Y80e/y80e_msx_wrapper.v" type="file.verilog" enable="1"/>
```

T80の内部階層が消失し、`tang20k.sdc` で `ERROR (TA2003): Can't set timing constraint to object` が発生した。18～24行、31～37行のsetup/hold制約をコメントアウトした。

``` tcl
// set_multicycle_path -from [get_clocks {clock_54m}] -to [get_pins {cpu1/u0/Regs/?*?/?*}] -setup -end 2
```

周辺回路の制約は維持。Y80e専用のマルチサイクル制約は追加していない。G80Aへ戻す際は元SDCも復元することを推奨する。

## 5. 黒画面の調査

ビットストリーム書き込み・リセット後、モニターは映像信号を認識するが黒画面となった。HDMI同期が動作している可能性は高いが、BIOS実行やVDP初期化は確認できなかった。

CopilotによるRTL調査で、(1) RFSH_n固定による定期refresh停止、(2) SDRAMアクセス完了通知がなく固定ウェイトに依存する問題が指摘された。元のmemory.vは初期化後のrefreshをCPUのRFSH_nに依存していた。`config2_ff` 初期値07hではMREQ追加ウェイトが無効。これらは修正すべき問題だが、黒画面の単独原因とは断定できない。

## 6. SDRAM改修（v0.2）

![SDRAMハンドシェイク](images/sdram.png)

### 6.1 独立リフレッシュ

`memory_ctrl` に `INDEPENDENT_CPU`（既定0）と `REFRESH_CYCLES`（既定400）を追加。Y80e選択時に前者を1とする。108MHzで400クロック、約3.70µsでrefresh要求を立て、既存のrefreshスロットで発行する。要求は発行まで保持する。実際の発行間隔にはスロット待ちが加わる。400は暫定値であり、搭載SDRAMの仕様と競合時の最大遅延を要確認。

### 6.2 初期化・完了通知

`RstSeq >= 24` を同期して `memory_ready` とし、初期化完了までCPU要求を保留する。`clk_27m` というポート名だがtop.vでは54MHzを接続している。

54MHz側で `request_toggle` を反転し、108MHz側へ2段同期。CPUスロットの終端で `ack_toggle` を更新し、54MHz側へ2段同期する。`owner_mapper` で要求元を保持し、`sdram_seq == 4` で対応するdoneを通知する。要求解除まで完了状態を保持する。

`top.v` は `mapper_data_ready` / `megaram_data_ready` をさらに54MHzで登録し、登録済み `cpu_din` を取り込めるようにする。

``` verilog
wire sdram_wait_n = (!mapper_req || mapper_data_ready) &&
                    (!megaram_req || megaram_data_ready);
```

Y80eでは `cpu_memory_wait_n = sdram_wait_n` とし、SDカード有効時は `bus_wait_n & flash_wait_n & cpu_memory_wait_n` をwrapperへ接続する。G80Aでは旧方式を選択する。

### 6.3 DQ読み出し

CPU RAMとVRAMの読み出し元を出力駆動用 `SdrDat` から双方向ポート `IO_sdram_dq` に変更した。この変更はG80A選択時にも適用される。G80Aとの比較試験ではこの差異に注意する。

## 7. 変更ファイル一覧

  パス（fpga/配下）                           内容
  ------------------------------------------- --------------------------------
  Y80e/y80e_core.v                            CE追加・フェッチ公開・RREG_EMU
  Y80e/y80e_msx_wrapper.v                     MSXバス変換
  top.v                                       CPU選択・SDRAM WAIT接続
  top_normal.v                                USE_Y80E定義
  MSXNano_normal/MSXNanoTang20K_normal.gprj   RTL登録
  tang20k.sdc                                 T80固有制約無効化
  src/memory.v                                refresh・初期化・CDC・DQ修正

v0.2のcoreとwrapperはv0.1 normal版から変更なし。

## 8. 実機結果と残課題

  項目                             状態
  -------------------------------- ----------------------------
  Gowinビルド・書き込み            成功（ユーザー報告）
  MSX / MSX-DOS起動                成功（ユーザー報告）
  SDカードアクセス                 成功（ユーザー報告）
  SofaRun / スペースマンボウ       プレイ成功（ユーザー報告）
  T80との速度比較                  Y80eが遅い（定量値なし）
  RTLシミュレーション              未実施
  Setup/Hold、CDC、SDRAM仕様照合   未確認
  ZEXALL、IM2、長時間RAM保持       未確認

複数のSDRAM修正を同時適用したため、黒画面の直接原因の切り分けは未完了。実機写真やGAO波形は提供されていないため、本書の画像はすべて設計概念図である。

## 9. 高速化方針（未実装）

現在のwrapperはSTEP、SETUP、ACCESS、GAPで3.6MHz相当の `clk_enable` を待つ。1周期は約278nsであり、バスアクセスごとに複数周期の待ちが加算される。これが速度低下の有力な説明だが、命令単位の実測はまだない。

1.  v0.2をGitで保存し、同一条件でT80との性能を測定する。
2.  内部ステート進行を外部バスのイネーブルから分離する。54MHzは候補でありタイミング成立が条件。
3.  アドレス多重化完了を確認し、SETUP/GAPの不要な待ちを削減する。
4.  BSRAM、SDRAM、I/O別に待ちを設計する。VDP・PSG等の互換タイミングを維持する。
5.  速度切替と24bit拡張は16bitの安定性を確認してから進める。

## 10. ビルド・再現手順

1.  元ソースをバックアップし、v0.2 ZIPを上書きする。
2.  `fpga/MSXNano_normal/MSXNanoTang20K_normal.gprj` をGowin IDEで開く。
3.  Synthesize、Place & Route、Timing Report確認を行う。
4.  実機に書き込み、MSX-DOS起動とゲーム動作を確認する。

GAO観測候補: `mem1.refresh_count`, `mem1.SdrSta`, `mem1.ff_sdr_seq`, `mem1.request_toggle`, `mem1.ack_toggle`, `mem1.slot_cpu`, `mapper_req`, `mapper_done`, `megaram_req`, `megaram_done`, `cpu_memory_wait_n`, `cpu_din`, `bus_addr`, `bus_rd_n`, `bus_wr_n`。

## 11. 参照資料

-   `msxnano-vdp.zip`（元RTL）
-   `y80e-master.zip`（元CPU）
-   `msxnano-y80e-16bit-v01-patch.zip`（初期差分）
-   `msxnano-y80e-16bit-v01-normal-patch.zip`（正式gprj対応）
-   `msxnano-y80e-sdc-fix.zip`（SDC差分）
-   `msxnano-y80e-16bit-v02-sdram-patch.zip`（実機成功版）
-   本プロジェクトの会話における実機報告およびCopilot調査結果

本書は配布差分と会話記録に基づく。ユーザーのローカルGit作業ツリーは未確認。元Y80eの再配布条件は別途確認すること。
