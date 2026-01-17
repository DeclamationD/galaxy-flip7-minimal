#!/bin/bash
# List installed packages on device
# Useful for finding additional bloatware

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m'

show_help() {
    echo "Usage: ./list-packages.sh [filter]"
    echo ""
    echo "Options:"
    echo "  (no args)     List Samsung and Google packages"
    echo "  <filter>      Search for packages matching filter"
    echo "  --all         List all packages"
    echo "  --third       List third-party (user installed) apps"
    echo "  --system      List system apps only"
    echo "  --help        Show this help"
    echo ""
    echo "Examples:"
    echo "  ./list-packages.sh              # Samsung + Google packages"
    echo "  ./list-packages.sh facebook     # Search for 'facebook'"
    echo "  ./list-packages.sh --third      # User installed apps"
}

if [[ "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# Check ADB connection
if ! adb devices | grep -q "device$"; then
    echo -e "${RED}Error: No device connected${NC}"
    exit 1
fi

if [[ "$1" == "--all" ]]; then
    echo -e "${CYAN}All packages:${NC}"
    echo ""
    adb shell pm list packages | sed 's/package://' | sort
    exit 0
fi

if [[ "$1" == "--third" ]]; then
    echo -e "${CYAN}Third-party (user installed) apps:${NC}"
    echo ""
    adb shell pm list packages -3 | sed 's/package://' | sort
    exit 0
fi

if [[ "$1" == "--system" ]]; then
    echo -e "${CYAN}System apps:${NC}"
    echo ""
    adb shell pm list packages -s | sed 's/package://' | sort
    exit 0
fi

if [[ -n "$1" ]]; then
    echo -e "${CYAN}Packages matching '$1':${NC}"
    echo ""
    adb shell pm list packages | grep -i "$1" | sed 's/package://' | sort
    exit 0
fi

# Default: show Samsung and Google
echo -e "${CYAN}Samsung packages:${NC}"
echo ""
adb shell pm list packages | grep -i samsung | sed 's/package://' | sort
echo ""

echo -e "${CYAN}Google packages:${NC}"
echo ""
adb shell pm list packages | grep -i google | sed 's/package://' | sort
echo ""

echo -e "${CYAN}Tip:${NC} Use './list-packages.sh <filter>' to search"
