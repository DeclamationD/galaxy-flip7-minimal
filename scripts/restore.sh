#!/bin/bash
# Restore previously removed apps

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

show_help() {
    echo "Usage: ./restore.sh [option]"
    echo ""
    echo "Options:"
    echo "  <package.name>    Restore a specific app"
    echo "  --list            List all disabled apps"
    echo "  --all             Restore all disabled apps"
    echo "  --help            Show this help"
    echo ""
    echo "Examples:"
    echo "  ./restore.sh com.samsung.android.app.sbrowseredge"
    echo "  ./restore.sh --list"
    echo "  ./restore.sh --all"
}

if [[ -z "$1" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# Check ADB connection
if ! adb devices | grep -q "device$"; then
    echo -e "${RED}Error: No device connected${NC}"
    exit 1
fi

if [[ "$1" == "--list" ]]; then
    echo -e "${CYAN}Disabled apps on device:${NC}"
    echo ""
    disabled=$(adb shell pm list packages -d 2>/dev/null | sed 's/package://' | sort)
    if [[ -z "$disabled" ]]; then
        echo "  (none)"
    else
        echo "$disabled" | while read -r pkg; do
            echo "  $pkg"
        done
        echo ""
        count=$(echo "$disabled" | wc -l)
        echo -e "${CYAN}Total: $count disabled packages${NC}"
    fi
    exit 0
fi

if [[ "$1" == "--all" ]]; then
    echo -e "${CYAN}Restoring all disabled apps...${NC}"
    echo ""

    disabled=$(adb shell pm list packages -d 2>/dev/null | sed 's/package://')

    if [[ -z "$disabled" ]]; then
        echo "No disabled apps to restore."
        exit 0
    fi

    restored=0
    failed=0

    for package in $disabled; do
        printf "  %-50s " "$package"
        if adb shell cmd package install-existing "$package" 2>&1 | grep -q "installed"; then
            echo -e "${GREEN}restored${NC}"
            ((restored++))
        else
            echo -e "${RED}failed${NC}"
            ((failed++))
        fi
    done

    echo ""
    echo -e "${GREEN}Restored: $restored${NC} | ${RED}Failed: $failed${NC}"
    echo ""
    echo "Restart your phone for changes to take effect."
    exit 0
fi

# Restore single package
package="$1"
printf "Restoring %s... " "$package"

result=$(adb shell cmd package install-existing "$package" 2>&1)
if echo "$result" | grep -q "installed"; then
    echo -e "${GREEN}OK${NC}"
    echo ""
    echo "Restart your phone if the app doesn't appear."
else
    echo -e "${RED}Failed${NC}"
    echo ""
    echo "App may not exist or was never disabled."
    echo "Run './restore.sh --list' to see disabled apps."
    exit 1
fi
