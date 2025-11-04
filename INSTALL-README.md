# Easy Installation Guide

## For Non-Technical Users

### Method 1: Double-Click Installer (Easiest! ⭐)

1. **Double-click `INSTALL.sh`**
   - If you see a security warning, right-click the file
   - Select "Open" → "Open"
   - This installs the Quick Action automatically

2. **Enable the Quick Action:**
   - System Settings → Extensions → Finder Extensions
   - Toggle ON "Convert PPT to PDF"

3. **Done!** Right-click any PPT file → Quick Actions → Convert PPT to PDF

### Method 2: Install Workflow Directly

1. **Double-click `Convert PPT to PDF.workflow`**
   - This will install it automatically

2. **Enable in System Settings:**
   - System Settings → Extensions → Finder Extensions
   - Toggle ON "Convert PPT to PDF"

### Method 3: Manual Installation (If above don't work)

1. Open **Terminal** (Applications → Utilities → Terminal)
2. Navigate to this folder:
   ```bash
   cd ~/Downloads/PPT-to-PDF-on-MacOS
   ```
3. Run the installer:
   ```bash
   bash INSTALL.sh
   ```
4. Follow the prompts

## Requirements

- macOS (any recent version)
- LibreOffice installed ([Download here](https://www.libreoffice.org/download/))

## Troubleshooting

**Can't double-click .sh file?**
- Right-click → Open With → Terminal
- Or open Terminal and type: `bash INSTALL.sh`

**Quick Action doesn't appear?**
- Make sure it's enabled in System Settings → Extensions → Finder Extensions
- Restart Finder (hold Option, right-click Finder → Relaunch)

