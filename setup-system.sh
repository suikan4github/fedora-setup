#!/bin/sh

# Required total virtual memory (GiB)
SIZE_VIRTUAL_MEMORY=32


# Install and configure necessary software and system settings for Fujitsu with 11th Gen Intel CPU.
# - Install and configure Fcitx5, Mozc.
# - Install Firefox for Fedora Atomic Desktop (Kinoite).
# - Install bitwarden for Fujitsu with 11th Gen Intel CPU.
# - Apply ACPI patch for Fujitsu with 11th Gen Intel CPU.
# - Install fingerprint driver for Fujitsu with 11th Gen Intel CPU.
# - Setup swap file.
# - Configure zswap.
# - Disable zram.
# - Install bitwarden.
#  - Allow bitwarden to unlock by fingerprint.
#  - Allow bitwarden to communication with Mozilla.
# - Change home directory from Japanese to English.
# - Extend GRUB timeout.
# - Install charge limit service.
# - Install VS Code.
# - Install tailscale.

# Script configuration.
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

# Define the log file path.
# This log file path will be used by the functions defined in configure-fedora-functions.sh.
LOG_FILE=$(pwd -P) || {
    echo "Failed to locate the current directory" >&2
    exit 1
}
LOG_FILE=${LOG_FILE%/}/log.txt
export LOG_FILE


# Obtain the main memory size in GiB from /proc/meminfo.
# MemTotal is reported in KiB; the swap calculation uses GiB.
SIZE_MAIN_MEMORY=$(LC_ALL=C awk '
    $1 == "MemTotal:" && $2 ~ /^[0-9]+$/ && $2 > 0 && $3 == "kB" {
        printf "%.6f\n", $2 / 1048576
        found = 1
        exit
    }
    END { if (!found) exit 1 }
' /proc/meminfo) || {
    echo "Failed to read MemTotal from /proc/meminfo" >&2
    exit 1
}

if [ "$SWAPFILE_ENABLED" = true ] && ! LC_ALL=C awk \
    -v sv="$SIZE_VIRTUAL_MEMORY" -v sm="$SIZE_MAIN_MEMORY" \
    'BEGIN { exit !(sprintf("%.0f", (sv - 1.4 * sm) * 1024) + 0 > 0) }'; then
    echo "Calculated swapfile size is not positive; increase SIZE_VIRTUAL_MEMORY or disable swapfile setup" >&2
    exit 1
fi

# Configure the script directory and load necessary functions
# The function file is located in the 'lib' subdirectory of the script directory.
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P) || {
    echo "Failed to locate the script directory" >&2
    exit 1
}
if [ ! -r "$SCRIPT_DIR/lib/configure-fedora-functions.sh" ]; then
    echo "Cannot read $SCRIPT_DIR/lib/configure-fedora-functions.sh" >&2
    exit 1
fi
. "$SCRIPT_DIR/lib/configure-fedora-functions.sh"

# Input sudo password for the script
sudo -v

# For every 60 seconds, refresh the sudo timestamp to keep it active
while true; do
    sudo -n true
    sleep 60
    kill -0 "$$" || exit
done 2>/dev/null &
SUDO_KEEP_PID=$!

# Ensure the loop is stopped when the script exits (normal, error, or interruption)
trap 'kill "$SUDO_KEEP_PID" 2>/dev/null' EXIT


# Clean up log file.
echo "" > "$LOG_FILE" || {
    echo "Failed to initialize log file: $LOG_FILE" >&2
    exit 1
}

# A variable to detect Fujitsu with 11th Gen Intel CPU
# If this variable is true, the system is a Fujitsu machine with an 11th Gen Intel CPU.
FUJITSU_11TH_GEN_INTEL=$(cat /sys/devices/virtual/dmi/id/board_vendor | grep -q "FUJITSU" && lscpu | grep 'Model name' | grep -q '11th Gen Intel' )
if [ $? -eq 0 ]; then
    FUJITSU_11TH_GEN_INTEL=true
    echo "Detected Fujitsu with 11th Gen Intel CPU" >> "$LOG_FILE"
else
    FUJITSU_11TH_GEN_INTEL=false
    echo "Fujitsu with 11th Gen Intel CPU not detected" >> "$LOG_FILE"
fi

echo "Machine memory size: $SIZE_MAIN_MEMORY GiB" >> "$LOG_FILE"
echo "Required virtual memory: $SIZE_VIRTUAL_MEMORY GiB" >> "$LOG_FILE"

echo "----------------------------------------" >> "$LOG_FILE"
# Check whether flathub is added as source. 
# If not, add flathub as a source
echo "Checking for Flathub remote..." >> "$LOG_FILE"
if ! flatpak remotes | grep -q flathub; then
    echo "Flathub remote not found. Adding Flathub..." >> "$LOG_FILE"
    flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    if [ $? -eq 0 ]; then
        echo "Flathub remote added successfully" >> "$LOG_FILE"
    else
        echo "Failed to add Flathub remote" >> "$LOG_FILE"
        echo "Please check your network connection and try again." >> "$LOG_FILE"
        echo "Aborting script." >> "$LOG_FILE"
        exit 1
    fi
    echo "----------------------------------------" >> "$LOG_FILE"
fi

# Install Fcitx5 and Mozc
if [ "$FCITX5_ENABLED" = true ]; then
    install_fcitx5_and_mozc
fi

# Install Firefox for Fedora Atomic Desktop (Kinoite)
if [ "$FIREFOX_ENABLED" = true ]; then
    install_firefox_for_kinoite
fi

# Set up swap and zswap
if [ "$SWAPFILE_ENABLED" = true ]; then
    setup_swapfile_with_zswap
fi

# Install bitwarden from flatpak.
if [ "$BITWARDEN_ENABLED" = "true" ]; then
    echo "Installing and configuring Bitwarden..." >> "$LOG_FILE"
    install_and_configure_bitwarden
    if [ $? -eq 0 ]; then
        echo "Bitwarden installation and configuration completed successfully" >> "$LOG_FILE"
    else
        echo "Bitwarden installation and configuration failed" >> "$LOG_FILE"
    fi

    echo "----------------------------------------" >> "$LOG_FILE"
fi

# Install the Visual studio code.
if [ "$VS_CODE_ENABLED" = "true" ]; then
    echo "Installing Visual Studio Code..." >> "$LOG_FILE"
    install_vscode
    if [ $? -eq 0 ]; then
        echo "Visual Studio Code installation completed successfully" >> "$LOG_FILE"
    else
        echo "Visual Studio Code installation failed" >> "$LOG_FILE"
    fi
    echo "----------------------------------------" >> "$LOG_FILE"
fi

if [ "$TAILSCALE_ENABLED" = "true" ]; then
    echo "Installing Tailscale..." >> "$LOG_FILE"
    install_tailscale
    if [ $? -eq 0 ]; then
        echo "Tailscale installation completed successfully" >> "$LOG_FILE"
    else
        echo "Tailscale installation failed" >> "$LOG_FILE"
    fi
    echo "----------------------------------------" >> "$LOG_FILE"
fi

if [ "$UPDATE_USER_DIRECTORY" = "true" ]; then
    # Update user directories
    echo "Updating user directories..." >> "$LOG_FILE"
    LANG=C xdg-user-dirs-update --force
    echo "User directories updated from Japanese to English" >> "$LOG_FILE"

    echo "Modifying Dolphin user places..." >> "$LOG_FILE"

    user_places_failed=false
    modify_user_places "デスクトップ" "Desktop" || user_places_failed=true
    modify_user_places "ダウンロード" "Downloads" || user_places_failed=true
    modify_user_places "ドキュメント" "Documents" || user_places_failed=true
    modify_user_places "テンプレート" "Templates" true || user_places_failed=true
    modify_user_places "プロジェクト" "Projects" true || user_places_failed=true
    modify_user_places "公開" "Public" true || user_places_failed=true
    modify_user_places "音楽" "Music" || user_places_failed=true
    modify_user_places "画像" "Pictures" || user_places_failed=true
    modify_user_places "ビデオ" "Videos" || user_places_failed=true

    if [ "$user_places_failed" = true ]; then
        echo "Some user directory migrations or Dolphin user places modifications failed" >> "$LOG_FILE"
    else
        echo "Dolphin user places modification completed" >> "$LOG_FILE"
    fi
    echo "----------------------------------------" >> "$LOG_FILE"
fi

if [ "$EXTEND_GRUB_TIMEOUT" = true ]; then
    extend_grub_timeout
fi

# Install charge limit service
if [ "$CHARGE_LIMIT_SERVICE_ENABLED" = true ]; then
    install_charge_limit_service
fi

if [ "$FINGERPRINT_DRIVER_ENABLED" = true ]; then
    install_fingerprint
fi

if [ "$ACPI_PATCH_ENABLED" = true ]; then
    apply_acpi_patch
fi
echo "All installation and modification steps completed" >> "$LOG_FILE"
echo "All installation and modification steps completed"
echo "logs can be found in $LOG_FILE"
echo "System will be automatically restart."
for i in {10..1}; do printf "\r%2d" $i; sleep 1 ;done
echo 
echo 'Do "systemctl reboot" to apply all changes'
