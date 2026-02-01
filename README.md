# Galaxy Z Flip 7 Minimal Setup

Minimal daily driver configuration for Samsung Galaxy Z Flip 7 - removing bloatware, telemetry, and unnecessary Samsung/Google apps while preserving essential functionality including **cover screen features**.

## Current Status

- **Original packages:** 521
- **Current packages:** 439
- **Removed:** 82 packages (16%)
- **Last updated:** 2026-02-01

## What Was Removed

### Google (22 packages)
- AI/Search: Gemini, AI Core, Google Assistant, System Intelligence, Live Transcribe
- Privacy/Telemetry: Ad Services, Telemetry, Federated Learning, Location History
- Redundant: Device Health Services, Health Connect, Print recommendations

### Samsung (55+ packages)
- AI: Samsung AI Core, Bixby offline models, voice intelligence (kept camera AI)
- Telemetry: Analytics agents, beacon tracking, geofencing
- Bloatware: TV Plus, Game Optimizer, AR Emoji, Samsung Notes, wearable apps
- Enterprise: Knox packages (not work-managed phone)
- Redundant: Samsung TTS, S-Pen features (no S-Pen on Flip 7)

### Third-Party Bloatware
- Hiya Caller ID, Microsoft App Manager, carrier sync

## What Was Kept

### Critical for Cover Screen
These packages are **required** for cover screen functionality:
- `com.samsung.android.app.aodservice` - Cover screen service
- `com.samsung.android.app.dressroom` - Cover screen wallpapers/styles (**required for "Add new"**)
- `com.sec.android.app.samsungapps` - Galaxy Store (download widgets)
- `com.samsung.android.mobileservice` - Samsung Account (authentication)
- `com.samsung.android.themestore` - Themes
- `com.samsung.android.app.routines` - Automation

### User Preferences
- Google apps: Messages (SMS), Maps, Gmail, Calendar, Keep, Drive, Translate, Meet
- Samsung features: Caller ID, Interpreter, camera AI, screen mirroring, DEX
- Camera: All camera-related AI and features preserved

## Prerequisites

- ADB installed on your computer
- USB debugging enabled on the phone
- Phone connected via USB

## Quick Start

```bash
# Connect phone and verify
adb devices

# Run the debloat scripts (in order)
./scripts/debloat-round1.sh  # Google AI, Privacy, Samsung AI, Telemetry
./scripts/debloat-round2.sh  # Samsung Bloatware
./scripts/debloat-round3.sh  # Knox, S-Pen, extras
```

## Structure

```
apps/
  remove-google.txt   - Google apps to remove
  remove-samsung.txt  - Samsung apps to remove
  keep.txt            - Apps to keep (reference)

scripts/
  debloat.sh          - Original combined script
  debloat-round1.sh   - Google AI/Privacy, Samsung AI/Telemetry
  debloat-round2.sh   - Samsung Bloatware
  debloat-round3.sh   - Knox, S-Pen, extras
  restore.sh          - Restore removed apps
  list-packages.sh    - List installed packages

EVALUATION.md         - Detailed package analysis
```

## Restoring Apps

Apps are disabled for the current user, not fully uninstalled. They can be restored:

```bash
# Restore a specific app
adb shell cmd package install-existing <package.name>

# Example: restore cover screen wallpapers
adb shell cmd package install-existing com.samsung.android.app.dressroom

# Or run the restore script
./scripts/restore.sh --list        # see what can be restored
./scripts/restore.sh <package>     # restore one app
./scripts/restore.sh --all         # restore everything
```

## Troubleshooting

### Cover screen "Add new" crashes
The cover screen widget picker requires these packages:
```bash
adb shell cmd package install-existing com.samsung.android.app.dressroom
adb shell cmd package install-existing com.sec.android.app.samsungapps
adb shell cmd package install-existing com.samsung.android.mobileservice
```

### Check crash logs
```bash
adb logcat -d | grep -E "FATAL|crash|died" | tail -20
```

### List currently installed packages
```bash
adb shell pm list packages | wc -l
```

## Notes

- Apps are disabled for current user only, not system-wide
- System apps cannot be permanently removed without root
- Some apps may reappear after system updates
- Set VLC as default video player after removing Samsung Video

## Post-Setup

1. Set VLC as default video player:
   **Settings > Apps > Default apps > Video player app > VLC**

2. Verify cover screen works:
   **Settings > Cover screen > Add new**

3. Configure Google Messages as default SMS:
   **Settings > Apps > Default apps > SMS app > Messages**
