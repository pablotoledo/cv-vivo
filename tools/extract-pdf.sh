#!/usr/bin/env bash
# extract-pdf.sh — Extracts text from a PDF file to stdout
# Usage: bash tools/extract-pdf.sh <path-to-pdf>
# Dependencies: pdftotext (poppler-utils: apt install poppler-utils / brew install poppler)

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: bash tools/extract-pdf.sh <path-to-pdf>"
  exit 1
fi

PDF_FILE="$1"

if [ ! -f "$PDF_FILE" ]; then
  echo "❌ Error: File not found: $PDF_FILE"
  exit 1
fi

if ! command -v pdftotext &>/dev/null; then
  echo "❌ Error: 'pdftotext' not found."
  echo "   Install with: sudo apt install poppler-utils (Ubuntu/Debian)"
  echo "   or: brew install poppler (macOS)"
  exit 1
fi

# Extract text preserving layout (-layout flag)
pdftotext -layout "$PDF_FILE" -
