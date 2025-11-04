# PPT to PDF Converter for macOS

Convert PowerPoint files (PPT/PPTX) to PDF directly from Finder's right-click menu. The converted PDF **replaces** the original file in the same location.

<img width="729" height="568" alt="Screenshot 2025-11-04 at 8 37 23 AM" src="https://github.com/user-attachments/assets/97def2ae-c5e2-456a-9818-cb7670709910" />


## ✨ Features

- 🖱️ **Right-click conversion** - Convert PPT files directly from Finder
- 🔄 **Automatic replacement** - Original file is replaced with PDF (no duplicates)
- 📱 **macOS notifications** - Get notified when conversion completes
- 🎯 **Works with both formats** - Supports `.ppt` and `.pptx` files
- 🚀 **Command-line support** - Also available as standalone scripts

## 🚀 Quick Installation (For Non-Technical Users)

### Easiest Method: Double-Click Installer

1. **Double-click `INSTALL.sh`** in this folder
   - If you see a security warning, right-click → "Open" → "Open"
   - This automatically installs the Quick Action

2. **Enable the Quick Action:**
   - Open **System Settings** → **Extensions** → **Finder Extensions**
   - Find **"Convert PPT to PDF"** and toggle it **ON** ✅

3. **Use it!**
   - Right-click any `.ppt` or `.pptx` file in Finder
   - Select **Quick Actions** → **Convert PPT to PDF**
   - Done! The file is now a PDF

### Alternative: Install Workflow Directly

1. **Double-click `Convert PPT to PDF.workflow`**
2. **Enable in System Settings** → **Extensions** → **Finder Extensions**

See [INSTALL-README.md](INSTALL-README.md) for detailed installation instructions.

## 📋 Requirements

- macOS (tested on macOS 26+, works on older versions too)
- LibreOffice (for PDF conversion)

### Installing LibreOffice

**Using Homebrew (recommended):**
```bash
brew install --cask libreoffice
```

**Or download manually:**
Download from [LibreOffice website](https://www.libreoffice.org/download/)

## 🔧 Manual Setup (For Advanced Users)

If you prefer to set up the Quick Action manually in Automator:

### Step 1: Open Automator

1. Press `Cmd + Space` (Spotlight)
2. Type "Automator" and press Enter
3. Or go to **Applications** → **Automator**

### Step 2: Create New Quick Action

1. Click **File** → **New**
2. Select **Quick Action** (NOT "Service")
3. Click **Choose**

### Step 3: Configure the Quick Action

- At the top, set:
  - **Workflow receives current:** `files or folders`
  - **in:** `Finder`

### Step 4: Add Shell Script Action

1. In the left sidebar, search for **"Run Shell Script"**
2. Drag it into the workflow area (right side)
3. Set **Shell:** `/bin/bash`
4. Set **Pass input:** `as arguments` (from dropdown)

### Step 5: Add the Script Code

Copy the entire script from `automator-script-inline.sh` in this repository, or paste this:

```bash
INPUT_FILE="$1"

# Check if file was provided
if [ -z "$INPUT_FILE" ]; then
    osascript -e 'display notification "No file selected" with title "PPT to PDF Converter"'
    exit 1
fi

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    osascript -e "display notification \"File not found\" with title \"PPT to PDF Converter\""
    exit 1
fi

# Check if it's a PowerPoint file
if [[ ! "$INPUT_FILE" =~ \.(ppt|pptx)$ ]]; then
    osascript -e 'display notification "Please select a .ppt or .pptx file" with title "PPT to PDF Converter"'
    exit 1
fi

# Check if LibreOffice is installed (use full paths since Automator doesn't have Homebrew PATH)
if [ -f "/opt/homebrew/bin/soffice" ]; then
    LIBREOFFICE_CMD="/opt/homebrew/bin/soffice"
elif [ -f "/Applications/LibreOffice.app/Contents/MacOS/soffice" ]; then
    LIBREOFFICE_CMD="/Applications/LibreOffice.app/Contents/MacOS/soffice"
elif command -v soffice &> /dev/null; then
    LIBREOFFICE_CMD="soffice"
elif command -v libreoffice &> /dev/null; then
    LIBREOFFICE_CMD="libreoffice"
else
    osascript -e 'display notification "LibreOffice is not installed" with title "PPT to PDF Converter"'
    exit 1
fi

# Get directory and filename
DIR=$(dirname "$INPUT_FILE")
FILENAME=$(basename "$INPUT_FILE")
NAME="${FILENAME%.*}"

# Show progress notification
osascript -e "display notification \"Converting $FILENAME to PDF...\" with title \"PPT to PDF Converter\""

# Convert to PDF
$LIBREOFFICE_CMD --headless --convert-to pdf --outdir "$DIR" "$INPUT_FILE" 2>/dev/null

# Check if conversion was successful
PDF_PATH="$DIR/$NAME.pdf"
if [ -f "$PDF_PATH" ]; then
    # Remove original file
    rm "$INPUT_FILE"
    
    # Show success notification
    osascript -e "display notification \"Successfully converted to PDF: $NAME.pdf\" with title \"PPT to PDF Converter\""
else
    osascript -e "display notification \"Conversion failed\" with title \"PPT to PDF Converter\""
    exit 1
fi
```

### Step 6: Save the Workflow

1. Press `Cmd + S` or go to **File** → **Save**
2. Name it: **"Convert PPT to PDF"**
3. It will automatically save to `~/Library/Services/`
4. Click **Save**

### Step 7: Enable the Quick Action

1. Open **System Settings** (or System Preferences on older macOS)
2. Go to **Extensions** → **Finder Extensions**
3. Find **"Convert PPT to PDF"** in the list
4. **Toggle it ON** ✅

## 💻 Command-Line Usage

You can also use the scripts directly from the command line:

### Option 1: Bash Script (Replaces Original)

```bash
# Make executable (first time only)
chmod +x convert-ppt-to-pdf.sh

# Convert a file
./convert-ppt-to-pdf.sh presentation.pptx
# Result: presentation.pdf (original file removed)
```

### Option 2: Python Script (Replaces Original)

```bash
# Make executable (first time only)
chmod +x ppt-to-pdf.py

# Convert a file
python3 ppt-to-pdf.py presentation.pptx
# or
./ppt-to-pdf.py presentation.pptx
```

## 📝 Examples

```bash
# Convert a PPTX file
./convert-ppt-to-pdf.sh my-presentation.pptx
# Result: my-presentation.pdf (original removed)

# Convert a PPT file
./convert-ppt-to-pdf.sh old-presentation.ppt
# Result: old-presentation.pdf (original removed)
```

## ⚠️ Important Notes

- **File Replacement:** The converted PDF **replaces** the original PPT file (same location, same name with `.pdf` extension)
- **Backup First:** If you need to keep the original file, make a backup before converting
- **macOS Notifications:** You'll receive notifications when using the Quick Action
- **File Formats:** Supports both `.ppt` (PowerPoint 97-2003) and `.pptx` (modern PowerPoint) formats

## 🔧 Troubleshooting

### Quick Action doesn't appear in Finder
- Make sure it's enabled in **System Settings** → **Extensions** → **Finder Extensions**
- Restart Finder: Hold `Option` key, right-click Finder icon → "Relaunch"
- Check if "Quick Actions" appears in the right-click menu (may need to click "More..." if it's hidden)

### "LibreOffice is not installed" error
- Install LibreOffice: `brew install --cask libreoffice`
- Or download from [LibreOffice website](https://www.libreoffice.org/download/)
- Verify installation: `which soffice` or check `/Applications/LibreOffice.app`

### "Operation not permitted" error
- Make sure you're using the **inline script** in Automator (not calling an external file)
- The script should be pasted directly into the "Run Shell Script" action

### Can't double-click INSTALL.sh
- Right-click the file → **Open With** → **Terminal**
- Or open Terminal and run: `bash INSTALL.sh`

### Conversion fails
- Check that LibreOffice is properly installed
- Verify the file is a valid `.ppt` or `.pptx` file
- Try converting from the command line first to see detailed error messages

## 📁 Project Structure

```
.
├── README.md                    # This file
├── INSTALL.sh                   # Easy installer script (double-click to install)
├── INSTALL-README.md            # Detailed installation guide
├── Convert PPT to PDF.workflow # Pre-built workflow (double-click to install)
├── convert-ppt-to-pdf.sh       # Bash script for command-line use
├── ppt-to-pdf.py               # Python script for command-line use
└── automator-script-inline.sh  # Script code for Automator Quick Action
```

## 🤝 Contributing

Feel free to submit issues or pull requests if you have improvements!

## 📄 License

This project is open source and available for anyone to use and modify.

---

**Made with ❤️ for macOS users who want quick PPT to PDF conversion**
