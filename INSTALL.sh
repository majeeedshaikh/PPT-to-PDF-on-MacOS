#!/bin/bash

# Simple installer for PPT to PDF Quick Action
# Users can double-click this file or run it from Terminal

echo "🚀 Installing PPT to PDF Quick Action..."
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKFLOW_SOURCE="$SCRIPT_DIR/Convert PPT to PDF.workflow"
WORKFLOW_DEST="$HOME/Library/Services/Convert PPT to PDF.workflow"

# Check if workflow file exists
if [ ! -d "$WORKFLOW_SOURCE" ]; then
    echo "❌ Error: Convert PPT to PDF.workflow not found!"
    echo "   Please make sure this installer is in the same folder as the workflow."
    exit 1
fi

# Create Services directory if it doesn't exist
mkdir -p "$HOME/Library/Services"

# Copy workflow to Services directory
echo "📦 Installing workflow..."
cp -R "$WORKFLOW_SOURCE" "$WORKFLOW_DEST"

if [ $? -eq 0 ]; then
    echo "✅ Quick Action installed successfully!"
    echo ""
    echo "📋 Next steps:"
    echo "   1. Go to System Settings → Extensions → Finder Extensions"
    echo "   2. Find 'Convert PPT to PDF' and toggle it ON ✅"
    echo "   3. Right-click any .ppt or .pptx file in Finder"
    echo "   4. Select 'Quick Actions' → 'Convert PPT to PDF'"
    echo ""
    
    # Ask if user wants to open System Settings
    read -p "Would you like to open System Settings now? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        open "x-apple.systempreferences:com.apple.preference.extensions?Finder"
        echo "✅ Opening System Settings..."
    fi
    
    echo ""
    echo "✨ Installation complete!"
else
    echo "❌ Installation failed!"
    exit 1
fi

