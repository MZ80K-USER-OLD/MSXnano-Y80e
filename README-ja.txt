v0.3.7.1
実機動作済みv0.3.7に上書き。RTL変更なし。DATAPATH Q→DのSetup 2を維持しHold 1を追加。
Gowin再ビルド後、両制約Actived、Setupエッジ間隔37.037ns、Holdエッジ間隔0ns、CPU内部Setup/Hold違反0を確認する。未検証のため負のHoldエッジ間隔も不合格。CEや周辺回路の制約は変更なし。v0.3.5や旧v0.4.0には適用禁止。
