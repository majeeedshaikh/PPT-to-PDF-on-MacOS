#!/usr/bin/env python3
"""
Simple PPT to PDF converter for Mac
Usage: python3 ppt-to-pdf.py <file.ppt> or python3 ppt-to-pdf.py <file.pptx>
"""

import sys
import os
import subprocess
from pathlib import Path

def main():
    # Check if a file was provided
    if len(sys.argv) < 2:
        print("❌ Error: Please provide a PowerPoint file")
        print("Usage: python3 ppt-to-pdf.py <file.ppt> or python3 ppt-to-pdf.py <file.pptx>")
        sys.exit(1)
    
    input_file = sys.argv[1]
    
    # Check if file exists
    if not os.path.isfile(input_file):
        print(f"❌ Error: File '{input_file}' not found")
        sys.exit(1)
    
    # Check if LibreOffice is installed (try both libreoffice and soffice commands)
    libreoffice_cmd = None
    for cmd in ['libreoffice', 'soffice']:
        try:
            subprocess.run([cmd, '--version'], 
                          capture_output=True, 
                          check=True)
            libreoffice_cmd = cmd
            break
        except (subprocess.CalledProcessError, FileNotFoundError):
            continue
    
    if libreoffice_cmd is None:
        print("❌ Error: LibreOffice is not installed")
        print("")
        print("Please install LibreOffice first:")
        print("  brew install --cask libreoffice")
        print("")
        print("Or download from: https://www.libreoffice.org/download/")
        sys.exit(1)
    
    # Get the directory and filename
    input_path = Path(input_file)
    directory = input_path.parent
    filename = input_path.stem
    
    # Convert to PDF
    print(f"🔄 Converting '{input_path.name}' to PDF...")
    
    try:
        subprocess.run([
            libreoffice_cmd,
            '--headless',
            '--convert-to', 'pdf',
            '--outdir', str(directory),
            str(input_path)
        ], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        
        pdf_path = directory / f"{filename}.pdf"
        if pdf_path.exists():
            # Replace original file with PDF
            print(f"✅ Success! PDF created: {pdf_path}")
            print(f"🗑️  Removing original file: {input_path.name}")
            os.remove(input_path)
            
            # Rename PDF to have the same base name (but with .pdf extension)
            # This ensures it appears in the same location
            final_pdf_path = directory / f"{filename}.pdf"
            if final_pdf_path != pdf_path:
                os.rename(pdf_path, final_pdf_path)
            
            print(f"✅ Complete! Original file replaced with PDF: {final_pdf_path}")
        else:
            print("❌ Error: PDF file was not created")
            sys.exit(1)
            
    except subprocess.CalledProcessError:
        print("❌ Error: Conversion failed")
        sys.exit(1)
    except Exception as e:
        print(f"❌ Error: {str(e)}")
        sys.exit(1)

if __name__ == "__main__":
    main()

