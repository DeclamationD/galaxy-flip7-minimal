#!/bin/bash
# Galaxy Z Flip 7 Debloat Script
# Removes bloatware via ADB (disables for current user)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APPS_DIR="$SCRIPT_DIR/../apps"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=========================================${NC}"
echo -e "${CYAN}  Galaxy Z Flip 7 Debloat Script${NC}"
echo -e "${CYAN}=========================================${NC}"
echo ""

# Check ADB is installed
if ! command -v adb &> /dev/null; then
    echo -e "${RED}Error: ADB is not installed${NC}"
    exit 1
fi

# Check ADB connection
if ! adb devices | grep -q "device$"; then
    echo -e "${RED}Error: No device connected or USB debugging not enabled${NC}"
    echo ""
    echo "Setup steps:"
    echo "1. Enable Developer Options (tap Build Number 7 times in Settings > About)"
    echo "2. Enable USB Debugging in Developer Options"
    echo "3. Connect phone via USB and authorize the connection"
    exit 1
fi

DEVICE=$(adb devices | grep "device$" | cut -f1)
echo -e "${GREEN}Device connected:${NC} $DEVICE"
echo ""

remove_apps() {
    local file=$1
    local category=$2
    local removed=0
    local skipped=0

    if [[ ! -f "$file" ]]; then
        echo -e "${YELLOW}Warning: $file not found, skipping${NC}"
        return
    fi

    echo -e "${CYAN}----------------------------------------${NC}"
    echo -e "${CYAN}$category${NC}"
    echo -e "${CYAN}----------------------------------------${NC}"

    while IFS= read -r line || [[ -n "$line" ]]; do
        # Skip empty lines and comments
        [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue

        # Trim whitespace
        package=$(echo "$line" | xargs)

        printf "  %-50s " "$package"

        result=$(adb shell pm uninstall -k --user 0 "$package" 2>&1)
        if echo "$result" | grep -q "Success"; then
            echo -e "${GREEN}removed${NC}"
            ((removed++))
        else
            echo -e "${YELLOW}skipped${NC}"
            ((skipped++))
        fi
    done < "$file"

    echo ""
    echo -e "  ${GREEN}Removed: $removed${NC} | ${YELLOW}Skipped: $skipped${NC}"
    echo ""
}

# Count packages
samsung_count=$(grep -v '^#' "$APPS_DIR/remove-samsung.txt" 2>/dev/null | grep -v '^$' | wc -l)
google_count=$(grep -v '^#' "$APPS_DIR/remove-google.txt" 2>/dev/null | grep -v '^$' | wc -l)
total=$((samsung_count + google_count))

echo "This will disable $total apps for your user account:"
echo "  - Samsung: $samsung_count packages"
echo "  - Google:  $google_count packages"
echo ""
echo "Apps are disabled, not deleted. They can be restored later."
echo ""
read -p "Continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

echo ""

# Remove Samsung bloatware
remove_apps "$APPS_DIR/remove-samsung.txt" "Samsung Apps"

# Remove Google bloatware
remove_apps "$APPS_DIR/remove-google.txt" "Google Apps"

echo -e "${CYAN}=========================================${NC}"
echo -e "${GREEN}Debloat complete!${NC}"
echo -e "${CYAN}=========================================${NC}"
echo ""
echo "Restart your phone for changes to take full effect."
echo ""
echo "To restore apps later:"
echo "  ./restore.sh <package.name>    # restore one app"
echo "  ./restore.sh --list            # see disabled apps"
echo "  ./restore.sh --all             # restore everything"
