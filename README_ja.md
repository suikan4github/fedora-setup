# fedora-setup

Fedora KDE 環境をセットアップするためのスクリプトをまとめたリポジトリです。

スクリプトによる作業内容は、[実用FedoraKDE設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora)に沿っています。

## 検証済み環境

- Fedora KDE 45
- Fedora Kinoite 45
- Fujitsu FMV LIFEBOOK U9311

## 使い方
前提条件として、Fedora KDE / Fedora Kinoite がインストールされていることを確認してください。以下の作業は、OSインストール後に始めます。

### 1.リポジトリをクローンします。
```bash
git clone https://github.com/suikan4github/fedora-setup.git
cd fedora-setup
```
### 2.初期システムアップデート・スクリプトを実行します。
```bash
./initial-update.sh
```
実行が完了すると自動的に再起動します。

### 3.環境構築スクリプトを実行します。
```bash
./setup-system.sh
```
実行が完了すると、自動的に再起動します。実行結果は`setup-system.sh`を起動したディレクトリの`log.txt`に保存されています。

## スクリプトが行うこと

初期システムアップデート・スクリプト (`initial-update.sh`) は、システムのパッケージを更新します。このとき、flatpakのリポジトリとしてflathubを追加します。

環境構築スクリプト (`setup-system.sh`) は、Fedora KDE 環境の各種設定や必要なパッケージのインストールを行います。

1. [IMEのインストール](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB)。
2. [ユーザー・ディレクトリの英語化](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#%E3%83%A6%E3%83%BC%E3%82%B6%E3%83%BC%E3%83%BB%E3%83%87%E3%82%A3%E3%83%AC%E3%82%AF%E3%83%88%E3%83%AA%E5%90%8D%E3%81%AE%E8%8B%B1%E8%AA%9E%E5%8C%96)と、日本語ディレクトリからのファイル移動、および不要な日本語ディレクトリの削除。
3. Fedora Kinoiteのみ[Flatpak版Firefoxのインストール](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#flatpak%E7%89%88firefox%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB)。
4. ベンダーがFUJITSUで、第11世代のIntel CPUを搭載している場合のみ[FMV LIFEBOOK U9311にACPIパッチを当てる](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/050-u9311-acpi-patch)。
5. 総仮想記憶を32GBと仮定した[スワップファイル・サイズの決定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/060-zswap)。
6. [スワップ・ファイルを作る](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/070-enable-hibernate)。
7. [zramを無効にして、zswapを有効にする](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/075-enable-zswap)。
8.  ベンダーがFUJITSUで、第11世代のIntel CPUを搭載している場合のみ[指紋リーダー・ドライバの導入](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/090-fingerprint-reader)。
9. [パスワードマネージャの設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden)。
   - Bitwarden Flatpak版のインストール。
   - [デスクトップ版をSSHエージェントとして使う](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)ための、SSH_AUTH_SOCKの設定。
   - [デスクトップ版を指紋認証対応にする](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)ためのシステム・ポリシー設定。
   - [Firefox拡張機能版を指紋認証対応にする](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#firefox%E6%8B%A1%E5%BC%B5%E6%A9%9F%E8%83%BD%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)ための通信チャンネル作成。
10. [Visual Studio Codeの導入](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode)。
11. [Tailscaleの導入](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale )。
12.  ベンダーがFUJITSUで、第11世代のIntel CPUを搭載している場合のみ[充電上限値の設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/820-appendix-auto-charge-threshold)。
13. Fedora 45のみ[GRUBのタイムアウト設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/830-appendix-grub-timeout)。

## スクリプトが行わない事
以下の設定はスクリプトが自動で行わないものです。

- 基本設定。
  - [入力デバイスの設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#%E5%85%A5%E5%8A%9B%E3%83%87%E3%83%90%E3%82%A4%E3%82%B9%E3%81%AE%E8%A8%AD%E5%AE%9A)。
  - [IMEの自動起動設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB)。
  - [IMEの設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E8%A8%AD%E5%AE%9A)。
- Bitwardenのアプリの設定（スクリプトは環境変数とディレクトリのみ設定）。
  - [デスクトップ版のSSHエージェント有効化](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92ssh%E3%82%A8%E3%83%BC%E3%82%B8%E3%82%A7%E3%83%B3%E3%83%88%E3%81%A8%E3%81%97%E3%81%A6%E4%BD%BF%E3%81%86)。
  - [デスクトップ版の指紋認証対応](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)。
  - [Firefox拡張機能版の指紋認証対応](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#firefox%E6%8B%A1%E5%BC%B5%E6%A9%9F%E8%83%BD%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)。
- Visual Studio Codeの設定。
  - [キーバインドの設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#%E3%82%AD%E3%83%BC%E3%83%90%E3%82%A4%E3%83%B3%E3%83%89%E3%81%AE%E8%A8%AD%E5%AE%9A)。
  - [コンテナの設定](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A%E3%81%AE%E8%A8%AD%E5%AE%9A)。
  - [SE Linuxの警告への対応](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#se-linux%E3%81%AE%E8%AD%A6%E5%91%8A%E3%81%B8%E3%81%AE%E5%AF%BE%E5%BF%9C)。
- Tailscaleの設定。
  - [タブ・コンプリーション](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale#%E3%82%BF%E3%83%96%E3%83%BB%E3%82%B3%E3%83%B3%E3%83%97%E3%83%AA%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3)。
  - [sudoなしで利用できるようにする](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale#sudo%E3%81%AA%E3%81%97%E3%81%A7%E5%88%A9%E7%94%A8%E3%81%A7%E3%81%8D%E3%82%8B%E3%82%88%E3%81%86%E3%81%AB%E3%81%99%E3%82%8B)。
- [暗号化ディスクをTPM2でロック解除する](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/110-luks-by-tpm)。
- [暗号化ディスクのパスフレーズを変更する](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/120-change-luks-passphrase)。
## カスタム化
### 総仮想記憶容量
デフォルトでは総仮想記憶容量32GBとしてスワップサイズを決定します。これは、必要に応じて変更できます。

`setup-system.sh`の冒頭にある`SIZE_VIRTUAL_MEMORY`の値を変更することで、総仮想記憶容量を変更できます。

```sh
SIZE_VIRTUAL_MEMORY=32
```
単位はGBです。
### 不要なインストールの除外
不要なインストールを除外するには、`setup-system.sh`の該当する環境変数を`false`に設定します。


```sh
FCITX5_ENABLED=true
BITWARDEN_ENABLED=true
FIREFOX_ENABLED=true
VS_CODE_ENABLED=true
TAILSCALE_ENABLED=true
SWAPFILE_ENABLED=true
UPDATE_USER_DIRECTORY=true
EXTEND_GRUB_TIMEOUT=true
CHARGE_LIMIT_SERVICE_ENABLED=true
ACPI_PATCH_ENABLED=true
FINGERPRINT_DRIVER_ENABLED=true
```

## ライセンス

このリポジトリの内容は、MITライセンスの下で提供されます。詳細は[LICENSE](LICENSE)ファイルを参照してください。