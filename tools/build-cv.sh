#!/usr/bin/env bash
# build-cv.sh — Assembles a CV from a composed markdown file
# Usage: bash tools/build-cv.sh <path-to-composed-cv.md>
# Output: Copies the markdown CV to output/ with proper naming
# For PDF/LaTeX generation, use tools/build-latex.sh or the pdf-renderer subagent
# Dependencies: bash (standard)

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: bash tools/build-cv.sh <path-to-composed-cv.md>"
  echo ""
  echo "The CV Builder agent will have already composed a markdown CV."
  echo "This script finalizes naming and places it in output/."
  exit 1
fi

INPUT_FILE="$1"
OUTPUT_DIR="$(dirname "$0")/../output"
DATE=$(date +%Y-%m-%d)

if [ ! -f "$INPUT_FILE" ]; then
  echo "❌ Error: Input file not found: $INPUT_FILE"
  exit 1
fi

# Determine output filename from input or use default
BASENAME=$(basename "$INPUT_FILE" .md)
OUTPUT_FILE="${OUTPUT_DIR}/${BASENAME}.md"

# Avoid overwriting
if [ -f "$OUTPUT_FILE" ]; then
  TIMESTAMP=$(date +%H%M%S)
  OUTPUT_FILE="${OUTPUT_DIR}/${BASENAME}_${TIMESTAMP}.md"
fi

cp "$INPUT_FILE" "$OUTPUT_FILE"
echo "✅ CV saved to: ${OUTPUT_FILE}"

echo ""
echo "📄 Format: Markdown (.md)"
echo "💡 To generate PDF: use 'bash tools/build-latex.sh ${OUTPUT_FILE}' or the pdf-renderer subagent"
