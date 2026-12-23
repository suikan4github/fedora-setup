# fedora-setup

[日本語版](README_ja.md)

This repository contains scripts to set up a Fedora KDE environment.

The scripts follow the procedures outlined in [Practical Fedora KDE Setup](https://zenn.dev/seiichihorie/books/20260714-practical-fedora).

## Tested Environments
- Fedora 45 KDE
- Fedora Kinoite 45
- FMV LIFEBOOK U9311 (vendor FUJITSU, 11th gen Intel CPU)

## Usage

Before starting, make sure you have installed Fedora KDE or Fedora Kinoite. The following steps should be performed after OS installation.

### 1. Clone the repository

```bash
git clone https://github.com/suikan4github/fedora-setup.git
cd fedora-setup
```

### 2. Run the initial system update script

```bash
./initial-update.sh
```

The system will automatically reboot after completion.

### 3. Run the environment setup script

```bash
./setup-system.sh
```

The system will automatically reboot after completion. See `log.txt` in the directory where you started `setup-system.sh` for details.

## What the scripts do

The initial system update script (`initial-update.sh`) updates system packages and adds Flathub as a Flatpak repository.

The environment setup script (`setup-system.sh`) performs various configurations and installs necessary packages for the Fedora KDE environment:

1. [Install IME](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB).
2. [Localize user directories to English](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#%E3%83%A6%E3%83%BC%E3%82%B6%E3%83%BC%E3%83%BB%E3%83%87%E3%82%A3%E3%83%AC%E3%82%AF%E3%83%88%E3%83%AA%E5%90%8D%E3%81%AE%E8%8B%B1%E8%AA%9E%E5%8C%96), migrate files from Japanese directories, and delete unnecessary Japanese directories.
3. For Fedora Kinoite only: [Install Flatpak Firefox](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#flatpak%E7%89%88firefox%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB).
4. For FMV LIFEBOOK U9311 only (vendor FUJITSU, 11th gen Intel CPU): [Apply ACPI patch](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/050-u9311-acpi-patch).
5. [Determine swap file size](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/060-zswap) assuming 32GB total virtual memory.
6. [Create a swap file](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/070-enable-hibernate).
7. [Disable zram and enable zswap](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/075-enable-zswap).
8. For FMV LIFEBOOK U9311 only (vendor FUJITSU, 11th gen Intel CPU): [Install fingerprint reader driver](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/090-fingerprint-reader).
9. [Configure password manager](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden).
   - Install Bitwarden Flatpak.
   - [Configure SSH_AUTH_SOCK](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92ssh%E3%82%A8%E3%83%BC%E3%82%B8%E3%82%A7%E3%83%B3%E3%83%88%E3%81%A8%E3%81%97%E3%81%A6%E4%BD%BF%E3%81%86) to use the desktop version as SSH agent.
   - [Set up system policy](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B) for fingerprint authentication on the desktop version.
   - [Create communication channel](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#firefox%E6%8B%A1%E5%BC%B5%E6%A9%9F%E8%83%BD%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B) for fingerprint authentication on the Firefox extension.
10. [Install Visual Studio Code](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode).
11. [Install Tailscale](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale).
12. For FMV LIFEBOOK U9311 only (vendor FUJITSU, 11th gen Intel CPU): [Set charge limit threshold](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/820-appendix-auto-charge-threshold).
13. For Fedora 45 only: [Configure GRUB timeout](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/830-appendix-grub-timeout).

## What the scripts don't do

The following settings are not automatically configured by the scripts:

- Basic settings
  - [Configure input devices](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#%E5%85%A5%E5%8A%9B%E3%83%87%E3%83%90%E3%82%A4%E3%82%B9%E3%81%AE%E8%A8%AD%E5%AE%9A)
  - [Auto-start IME](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB)
  - [Configure IME](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/040-basic-settings#ime%E3%81%AE%E8%A8%AD%E5%AE%9A)
- Bitwarden app configuration (scripts only set environment variables and directories)
  - [Enable SSH agent on desktop version](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92ssh%E3%82%A8%E3%83%BC%E3%82%B8%E3%82%A7%E3%83%B3%E3%83%88%E3%81%A8%E3%81%97%E3%81%A6%E4%BD%BF%E3%81%86)
  - [Enable fingerprint authentication on desktop version](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)
  - [Enable fingerprint authentication on Firefox extension](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/100-bitwarden#firefox%E6%8B%A1%E5%BC%B5%E6%A9%9F%E8%83%BD%E7%89%88%E3%82%92%E6%8C%87%E7%B4%8B%E8%AA%8D%E8%A8%BC%E5%AF%BE%E5%BF%9C%E3%81%AB%E3%81%99%E3%82%8B)
- Visual Studio Code configuration
  - [Configure key bindings](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#%E3%82%AD%E3%83%BC%E3%83%90%E3%82%A4%E3%83%B3%E3%83%89%E3%81%AE%E8%A8%AD%E5%AE%9A)
  - [Configure containers](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A%E3%81%AE%E8%A8%AD%E5%AE%9A)
  - [Handle SE Linux warnings](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/130-vscode#se-linux%E3%81%AE%E8%AD%A6%E5%91%8A%E3%81%B8%E3%81%AE%E5%AF%BE%E5%BF%9C)
- Tailscale configuration
  - [Tab completion](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale#%E3%82%BF%E3%83%96%E3%83%BB%E3%82%B3%E3%83%B3%E3%83%97%E3%83%AA%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3)
  - [Use without sudo](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/810-appendix-tailscale#sudo%E3%81%AA%E3%81%97%E3%81%A7%E5%88%A9%E7%94%A8%E3%81%A7%E3%81%8D%E3%82%8B%E3%82%88%E3%81%86%E3%81%AB%E3%81%99%E3%82%8B)
- [Unlock encrypted disk with TPM2](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/110-luks-by-tpm)
- [Change encrypted disk passphrase](https://zenn.dev/seiichihorie/books/20260714-practical-fedora/viewer/120-change-luks-passphrase)

## Customization

### Total virtual memory size

By default, the swap size is determined assuming 32GB of total virtual memory. This can be changed as needed.

Modify the `SIZE_VIRTUAL_MEMORY` variable at the beginning of `setup-system.sh` to change the total virtual memory size:

```sh
SIZE_VIRTUAL_MEMORY=32
```

The unit is GB.

### Exclude unnecessary installations

To exclude unnecessary installations, set the corresponding environment variables in `setup-system.sh` to `false`:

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

## License

This repository is provided under the MIT License. See the [LICENSE](LICENSE) file for details.