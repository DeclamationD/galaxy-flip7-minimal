#!/bin/bash
# Galaxy Z Flip 7 Debloat Script - Round 3
# Section 8: Knox Enterprise (all)
# Section 9: S-Pen Features (all)
# Section 10: Redundant Google Apps (partial)
# Section 11: Pre-installed Third-Party Bloat (all)
#
# Generated: 2026-02-01

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check ADB connection
echo -e "${YELLOW}Checking ADB connection...${NC}"
if ! adb get-state &> /dev/null; then
    echo -e "${RED}ERROR: No device connected. Please connect your phone and enable USB debugging.${NC}"
    exit 1
fi
echo -e "${GREEN}Device connected!${NC}"
echo ""

# Function to disable a package
disable_package() {
    local pkg=$1
    local desc=$2
    echo -n "Disabling $pkg ($desc)... "
    if adb shell pm uninstall -k --user 0 "$pkg" 2>/dev/null | grep -q "Success"; then
        echo -e "${GREEN}OK${NC}"
        return 0
    else
        echo -e "${YELLOW}SKIPPED (not found or already disabled)${NC}"
        return 1
    fi
}

echo "=========================================="
echo " SECTION 8: KNOX ENTERPRISE"
echo "=========================================="
echo ""

disable_package "com.samsung.android.knox.app.networkfilter" "Knox network filtering"
disable_package "com.samsung.android.knox.attestation" "Knox security attestation"
disable_package "com.samsung.android.knox.er" "Knox Enrollment"
disable_package "com.samsung.android.knox.kfbp" "Knox KFBP"
disable_package "com.samsung.android.knox.knnr" "Knox KNNR"
disable_package "com.samsung.android.knox.kpecore" "Knox Platform Enterprise core"
disable_package "com.samsung.android.knox.mpos" "Knox Mobile POS"
disable_package "com.samsung.android.knox.pushmanager" "Knox Push"
disable_package "com.samsung.android.knox.sandbox" "Knox Sandbox"
disable_package "com.samsung.android.mdm" "Mobile Device Management"
disable_package "com.samsung.klmsagent" "Knox License Management"
disable_package "com.sec.enterprise.knox.cloudmdm.smdms" "Cloud MDM"
disable_package "com.knox.vpn.proxyhandler" "Knox VPN proxy"

echo ""
echo "=========================================="
echo " SECTION 9: S-PEN FEATURES"
echo "=========================================="
echo ""

disable_package "com.samsung.android.aircommandmanager" "Air Command (S-Pen menu)"

echo ""
echo "=========================================="
echo " SECTION 10: REDUNDANT GOOGLE APPS"
echo "=========================================="
echo ""

disable_package "com.google.android.apps.turbo" "Device Health Services (redundant)"
disable_package "com.google.android.healthconnect.controller" "Health Connect"
disable_package "com.google.android.health.connect.backuprestore" "Health Connect backup"
disable_package "com.google.android.printservice.recommendation" "Print recommendations"
disable_package "com.google.android.apps.carrier.carrierwifi" "Carrier WiFi auto-connect"

echo ""
echo "=========================================="
echo " SECTION 11: THIRD-PARTY BLOAT"
echo "=========================================="
echo ""

disable_package "com.hiya.star" "Hiya Caller ID (carrier bloat)"
disable_package "com.microsoft.appmanager" "Microsoft App Manager"
disable_package "com.osp.app.signin" "Partner sign-in service"
disable_package "com.wssyncmldm" "Carrier sync/device management"

echo ""
echo "=========================================="
echo -e "${GREEN} ROUND 3 COMPLETE!${NC}"
echo "=========================================="
echo ""
