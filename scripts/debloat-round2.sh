#!/bin/bash
# Galaxy Z Flip 7 Debloat Script - Round 2
# Section 5 ONLY: Samsung Bloatware
#
# Keeping per user request:
#   - com.samsung.android.app.dofviewer (3D/Depth photo viewer)
#   - com.samsung.android.motionphoto.app (Motion Photo viewer)
#   - com.samsung.android.smartmirroring (Smart View/Screen casting)
#   - com.samsung.android.hdmapp (HDMI/DEX output)
#   - com.samsung.android.settingshelper (Settings Helper)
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
echo " SECTION 5: SAMSUNG BLOATWARE"
echo "=========================================="
echo ""

disable_package "com.samsung.android.tvplus" "Samsung TV Plus (ad-supported streaming)"
disable_package "com.samsung.android.dynamiclock" "Dynamic Lock Screen (rotating ad wallpapers)"
disable_package "com.samsung.android.themecenter" "Theme Center (download themes)"
disable_package "com.samsung.android.forest" "Samsung Digital Wellbeing (redundant)"
disable_package "com.samsung.android.game.gos" "Game Optimizing Service (throttles games)"
disable_package "com.samsung.android.app.watchmanager" "Galaxy Wearable (for watches/buds)"
disable_package "com.samsung.android.app.watchmanagerstub" "Galaxy Wearable stub"
disable_package "com.samsung.accessory.budsunitemgr" "Galaxy Buds manager"
disable_package "com.samsung.android.app.updatecenter" "Galaxy Store update manager"
disable_package "com.samsung.android.mobileservice" "Samsung Account service"
disable_package "com.samsung.android.app.find" "Samsung Find (device locator)"
disable_package "com.samsung.android.fmm" "Find My Mobile (remote lock/wipe)"
disable_package "com.samsung.android.video" "Samsung Video Player"
disable_package "com.samsung.android.app.notes" "Samsung Notes"
disable_package "com.samsung.android.app.reminder" "Samsung Reminder"
disable_package "com.samsung.android.app.sketchbook" "Penup/Sketchbook drawing"
disable_package "com.samsung.android.inputshare" "Multi-device keyboard sharing"
disable_package "com.samsung.android.mdx" "Multi-Device Experience framework"
disable_package "com.samsung.android.mdx.kit" "MDX kit"
disable_package "com.samsung.android.mcfserver" "Multi-device communication server"
disable_package "com.samsung.android.mcfds" "MCF data sync"
disable_package "com.samsung.android.allshare.service.mediashare" "Media sharing service"
disable_package "com.samsung.android.smartswitchassistant" "Smart Switch Assistant"
disable_package "com.sec.android.easyMover.Agent" "Smart Switch Agent"
disable_package "com.samsung.android.easysetup" "Easy Setup helper"
disable_package "com.samsung.android.carkey" "Digital Car Key"
disable_package "com.samsung.android.coldwalletservice" "Crypto Wallet"
disable_package "com.samsung.android.ledcasesuit" "LED Case support"
disable_package "com.samsung.android.app.parentalcare" "Parental Controls"
disable_package "com.samsung.android.widget.pictureframe" "Picture Frame widget"
disable_package "com.samsung.android.app.moments" "Story/Moments auto-albums"
disable_package "com.samsung.storyservice" "Story Service backend"
disable_package "com.samsung.mediasearch" "Media Search"
disable_package "com.samsung.mfcontents" "MF Contents"

# KEEPING these per user request:
# com.samsung.android.app.dofviewer - 3D/Depth photo viewer
# com.samsung.android.motionphoto.app - Motion Photo viewer
# com.samsung.android.smartmirroring - Smart View/Screen casting
# com.samsung.android.hdmapp - HDMI/DEX output
# com.samsung.android.settingshelper - Settings Helper

echo ""
echo "=========================================="
echo -e "${GREEN} SECTION 5 COMPLETE!${NC}"
echo "=========================================="
echo ""
echo "Don't forget to set VLC as your default video player!"
echo "Settings > Apps > Default apps > Video player app > VLC"
echo ""
