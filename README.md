# Galaxy Z Flip 7 Minimal Setup

Minimal daily driver configuration for Samsung Galaxy Z Flip 7 - removing bloatware and unnecessary Samsung/Google apps.

## Prerequisites

- ADB installed on your computer
- USB debugging enabled on the phone
- Phone connected via USB

## Quick Start

```bash
# Connect phone and verify
adb devices

# Run the debloat script
./scripts/debloat.sh
```

## Structure

- `apps/remove-samsung.txt` - Samsung apps to remove
- `apps/remove-google.txt` - Google apps to remove
- `apps/keep.txt` - Apps to keep (reference)
- `scripts/debloat.sh` - Main removal script
- `scripts/restore.sh` - Restore removed apps if needed

## Notes

- Apps are disabled for the current user, not fully uninstalled (can be restored)
- System apps cannot be permanently removed without root
- Some apps may reappear after system updates

## Restoring Apps

```bash
# Restore a specific app
adb shell cmd package install-existing <package.name>

# Or run the restore script
./scripts/restore.sh
```
