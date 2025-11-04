#!/bin/bash

# PPT to PDF converter for macOS Finder Quick Action
# This script replaces the original PPT file with a PDF version

# Get the file path from Automator (passed as argument)
INPUT_FILE="$1"

# Check if file was provided
if [ -z "$INPUT_FILE" ]; then
    osascript -e 'display notification "No file selected" with title "PPT to PDF Converter"'
    exit 1
fi

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    osascript -e "display notification \"File not found: $INPUT_FILE\" with title \"PPT to PDF Converter\""
    exit 1
fi

# Check if it's a PowerPoint file
if [[ ! "$INPUT_FILE" =~ \.(ppt|pptx)$ ]]; then
    osascript -e 'display notification "Please select a .ppt or .pptx file" with title "PPT to PDF Converter"'
    exit 1
fi

# Check if LibreOffice is installed (try both libreoffice and soffice commands)
if command -v libreoffice &> /dev/null; then
    LIBREOFFICE_CMD="libreoffice"
elif command -v soffice &> /dev/null; then
    LIBREOFFICE_CMD="soffice"
else
    osascript -e 'display notification "LibreOffice is not installed. Please install it first." with title "PPT to PDF Converter"'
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

