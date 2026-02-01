#!/bin/bash
# Galaxy Z Flip 7 Debloat Script - Round 1
# Sections: 1 (Google AI/Search), 2 (Google Privacy), 3 (Samsung AI - partial),
#           4 (Samsung Telemetry), 6 (AR Emoji/Stickers), 7 (Samsung TTS)
#
# Generated: 2026-02-01
# User reviewed and approved these removals

set -e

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
echo " SECTION 1: GOOGLE AI & SEARCH"
echo "=========================================="
echo ""

disable_package "com.google.android.aicore" "Google AI Core runtime"
disable_package "com.google.android.apps.bard" "Google Gemini AI chatbot"
disable_package "com.google.android.apps.aiwallpapers" "AI Wallpaper generator"
disable_package "com.google.android.googlequicksearchbox" "Google Search/Assistant app"
disable_package "com.google.android.as" "Android System Intelligence (smart features)"
disable_package "com.google.android.as.oss" "Private Compute Services (on-device ML)"
disable_package "com.google.audio.hearing.visualization.accessibility.scribe" "Live Transcribe"
disable_package "com.google.android.apps.accessibility.voiceaccess" "Voice Access"
disable_package "com.android.hotwordenrollment.okgoogle" "OK Google hotword detection"
disable_package "com.android.hotwordenrollment.xgoogle" "Extended Google hotword"

echo ""
echo "=========================================="
echo " SECTION 2: GOOGLE PRIVACY/TELEMETRY"
echo "=========================================="
echo ""

disable_package "com.google.android.adservices.api" "Google Ad Services (ad tracking)"
disable_package "com.google.mainline.adservices" "Mainline Ad Services"
disable_package "com.google.mainline.telemetry" "Google Telemetry"
disable_package "com.google.android.federatedcompute" "Federated Learning (ML training)"
disable_package "com.google.android.ondevicepersonalization.services" "Personalization/ad profiling"
disable_package "com.google.android.gms.location.history" "Location History tracking"
disable_package "com.google.android.feedback" "Google Feedback"

echo ""
echo "=========================================="
echo " SECTION 3: SAMSUNG AI (partial)"
echo " Keeping: interpreter, cloudcore, vision.model, smartcallprovider"
echo "=========================================="
echo ""

disable_package "com.samsung.android.aicore" "Samsung AI Core runtime"
disable_package "com.samsung.android.mhs.ai" "Samsung AI service"
disable_package "com.samsung.android.rubin.app" "Customization Service (usage learning)"
disable_package "com.samsung.android.intellivoiceservice" "Voice intelligence service"
disable_package "com.samsung.android.offline.languagemodel" "Offline language model"
disable_package "com.samsung.android.bixby.ondevice.enus" "Bixby English offline model"
disable_package "com.samsung.android.bixby.ondevice.esus" "Bixby Spanish offline model"
disable_package "com.samsung.android.nmt.apps.t2t.languagepack.enesus" "Translation pack EN-ES"
disable_package "com.samsung.android.callassistant" "AI Call Assistant"

# KEEPING these per user request:
# com.samsung.android.app.interpreter - Real-time translator
# com.samsung.android.visual.cloudcore - Camera cloud AI
# com.samsung.android.vision.model - Camera vision model
# com.samsung.android.smartcallprovider - Caller ID/spam protection

echo ""
echo "=========================================="
echo " SECTION 4: SAMSUNG TELEMETRY/TRACKING"
echo "=========================================="
echo ""

disable_package "com.samsung.android.da.daagent" "Device Analytics Agent"
disable_package "com.samsung.android.dqagent" "Device Quality Agent"
disable_package "com.samsung.android.gru" "Samsung GRU telemetry"
disable_package "com.samsung.sait.sohservice" "Samsung AI Technology service"
disable_package "com.samsung.android.beaconmanager" "Bluetooth beacon tracking"
disable_package "com.samsung.android.ipsgeofence" "Indoor positioning geofencing"

echo ""
echo "=========================================="
echo " SECTION 6: AR EMOJI & STICKERS"
echo "=========================================="
echo ""

disable_package "com.samsung.android.app.camera.sticker.facearavatar.preload" "AR Emoji face stickers"
disable_package "com.samsung.android.aremojieditor" "AR Emoji Editor"
disable_package "com.sec.android.mimage.avatarstickers" "Avatar stickers"
disable_package "com.samsung.android.liveeffectservice" "Live camera effects"
disable_package "com.sec.android.autodoodle.service" "Auto Doodle service"

echo ""
echo "=========================================="
echo " SECTION 7: SAMSUNG TTS (redundant)"
echo "=========================================="
echo ""

disable_package "com.samsung.SMT" "Samsung Text-to-Speech engine"
disable_package "com.samsung.SMT.lang_en_us_l03" "Samsung TTS English (US)"
disable_package "com.samsung.SMT.lang_es_mx_f00" "Samsung TTS Spanish (Mexico)"
disable_package "com.samsung.SMT.lang_es_us_l01" "Samsung TTS Spanish (US)"
disable_package "com.samsung.SMT.lang_pt_br_l01" "Samsung TTS Portuguese (Brazil)"

echo ""
echo "=========================================="
echo -e "${GREEN} ROUND 1 COMPLETE!${NC}"
echo "=========================================="
echo ""
echo "Packages were disabled for your user profile only."
echo "They can be restored with: adb shell cmd package install-existing <package>"
echo ""
echo "Waiting for Section 5 (Samsung Bloatware) review..."
echo ""
