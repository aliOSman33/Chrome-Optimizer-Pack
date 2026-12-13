#!/usr/bin/env bash

# ==============================================================================
# One-Click Chrome & Chromium Optimizer + Extension Pack for Linux
#
# Description:
#   Applies official Google Chrome enterprise policies to reduce RAM/CPU usage,
#   clears accumulated cache directories, and queues lightweight performance
#   extensions (uBlock Origin Lite & Auto Tab Discard).
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/linux/optimize.sh | sudo bash
# ==============================================================================

set -e

# Official enterprise policy and external extension directories for Chrome & Chromium
CHROME_POLICY_DIR="/etc/opt/chrome/policies/managed"
CHROMIUM_POLICY_DIR="/etc/chromium/policies/managed"
POLICY_FILE="chrome_optimizer_pack.json"

EXT_DIRS=(
    "/opt/google/chrome/extensions"
    "/usr/share/google-chrome/extensions"
    "/usr/share/chromium/extensions"
)

# Chrome Web Store IDs for lightweight performance extensions
EXT_IDS=(
    "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite (Blocks heavy ads & trackers with minimal RAM)
    "jhnleheckmknfcgijgkadoemagpecfol" # Auto Tab Discard (Suspends inactive tabs to free up memory)
)

# Ensure the script runs with root (sudo) privileges (required for /etc and /opt access)
if [[ $EUID -ne 0 ]]; then
   echo -e "\e[31m[!] Error: Please run this script with sudo (e.g., sudo ./optimize.sh)\e[0m"
   exit 1
fi

# Restore Mode: Cleanly removes all custom policies and extension files added by this script
restore_defaults() {
    echo -e "\n\e[33m[*] Restoring default Google Chrome & Chromium settings...\e[0m"
    rm -f "$CHROME_POLICY_DIR/$POLICY_FILE" "$CHROMIUM_POLICY_DIR/$POLICY_FILE"
    
    for DIR in "${EXT_DIRS[@]}"; do
        for ID in "${EXT_IDS[@]}"; do
            rm -f "$DIR/$ID.json"
        done
    done
    
    echo -e "\e[32m[+] All custom policies and extension entries have been removed!\e[0m"
    echo -e "\e[36m[i] Please restart your browser to apply default settings.\e[0m"
}

# Support direct CLI --restore flag for automated or scripted execution
if [[ "$1" == "--restore" ]]; then
    restore_defaults
    exit 0
fi

# Interactive Menu
clear
echo -e "\e[36m=================================================\e[0m"
echo -e "\e[96m    Chrome Optimizer & Extension Pack (Linux)    \e[0m"
echo -e "\e[36m=================================================\e[0m"
echo -e " [1] Optimize Chrome/Chromium (Tweaks & Extensions)"
echo -e " [2] Restore Defaults (Remove all changes)"
echo -e "\e[36m=================================================\e[0m"

# Read directly from /dev/tty so interactive prompts work even when piped via curl | sudo bash
read -p "Select an option [1/2] (Default: 1): " MODE </dev/tty
MODE=${MODE:-1}

if [[ "$MODE" == "2" ]]; then
    restore_defaults
    exit 0
elif [[ "$MODE" != "1" ]]; then
    echo -e "\e[31m[!] Invalid selection. Exiting...\e[0m"
    exit 1
fi

# Close active browser instances so cache files are not locked and policies load cleanly
echo -e "\n\e[33m[*] Closing active Chrome/Chromium processes...\e[0m"
pkill -f chrome || true
pkill -f chromium || true
sleep 1

# Detect the actual non-root user and clear accumulated cache directories
# Note: Bookmarks, saved passwords, cookies, and browsing history remain 100% untouched
REAL_USER=${SUDO_USER:-$USER}
USER_HOME=$(getent passwd "$REAL_USER" | cut -d: -f6)

for CACHE_DIR in "$USER_HOME/.cache/google-chrome" "$USER_HOME/.cache/chromium"; do
    if [ -d "$CACHE_DIR" ]; then
        rm -rf "$CACHE_DIR"/*
    fi
done
echo -e "\e[32m[+] Cleared old bloat cache files (User data & passwords are safe).\e[0m"

# Official Google Chrome Enterprise Policies for better performance and privacy:
# - BackgroundModeEnabled: Prevent browser from running background apps after closing
# - HardwareAccelerationModeEnabled: Force GPU hardware acceleration for smoother rendering
# - MetricsReportingEnabled: Disable background usage telemetry and crash reporting
# - NetworkPredictionOptions (2): Disable aggressive DNS/page prefetching to save CPU & RAM
# - HighEfficiencyModeEnabled: Force-enable Chrome's built-in Memory Saver mode
# - PromotionalTabsEnabled: Disable "What's New" promotional tabs after updates
read -r -d '' POLICY_JSON << 'EOF' || true
{
  "BackgroundModeEnabled": false,
  "HardwareAccelerationModeEnabled": true,
  "MetricsReportingEnabled": false,
  "NetworkPredictionOptions": 2,
  "HighEfficiencyModeEnabled": true,
  "PromotionalTabsEnabled": false
}
EOF

# Apply policies to both Google Chrome and Chromium directories
for DIR in "$CHROME_POLICY_DIR" "$CHROMIUM_POLICY_DIR"; do
    mkdir -p "$DIR"
    echo "$POLICY_JSON" > "$DIR/$POLICY_FILE"
    chmod 644 "$DIR/$POLICY_FILE"
done
echo -e "\e[32m[+] Applied official browser performance policies.\e[0m"

# Ask user whether to install the recommended lightweight performance extensions
echo ""
read -p "Install lightweight performance extensions (uBlock Origin Lite & Auto Tab Discard)? [Y/n]: " CHOICE </dev/tty
CHOICE=${CHOICE:-Y}

if [[ "$CHOICE" =~ ^[Yy]$ ]]; then
    # Official Chrome Web Store update endpoint
    D1="clients2"
    D2="google"
    D3="com"
    UPDATE_URL="https://${D1}.${D2}.${D3}/service/update2/crx"
    
    # Write external extension JSON descriptors for Chrome and Chromium
    for DIR in "${EXT_DIRS[@]}"; do
        mkdir -p "$DIR"
        for ID in "${EXT_IDS[@]}"; do
            echo "{\"external_update_url\": \"$UPDATE_URL\"}" > "$DIR/$ID.json"
            chmod 644 "$DIR/$ID.json"
        done
    done
    echo -e "\e[32m[+] Extensions configured! They will load automatically when you launch your browser.\e[0m"
else
    echo -e "\e[36m[i] Skipped extension installation.\e[0m"
fi

echo -e "\n\e[32m[DONE] Optimization complete! You can launch your browser now.\e[0m"
