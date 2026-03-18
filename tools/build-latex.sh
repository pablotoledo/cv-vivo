#!/usr/bin/env bash
# build-latex.sh — Converts a markdown CV to LaTeX using moderncv template
# Usage: bash tools/build-latex.sh <path-to-cv.md> [template]
# Templates: base (default), tecnico, ejecutivo
# Output: .tex file in output/ with same base name
# Dependencies: bash (standard). The PDF Renderer agent handles the actual conversion logic.

set -euo pipefail

SCRIPT_DIR="$(dirname "$0")"
TEMPLATES_DIR="${SCRIPT_DIR}/../templates/latex"
OUTPUT_DIR="${SCRIPT_DIR}/../output"

if [ $# -lt 1 ]; then
  echo "Usage: bash tools/build-latex.sh <path-to-cv.md> [template]"
  echo ""
  echo "Templates available:"
  echo "  base      — General purpose (moderncv banking, default)"
  echo "  tecnico   — Technical / Engineering (skills-first)"
  echo "  ejecutivo — Executive / C-level (strategic summary)"
  echo ""
  echo "Example: bash tools/build-latex.sh output/technical-cv_backend_2026-02-26.md tecnico"
  echo ""
  echo "Note: This script copies the selected LaTeX template as a starting point."
  echo "      The PDF Renderer agent handles the full markdown-to-LaTeX conversion."
  exit 1
fi

INPUT_FILE="$1"
TEMPLATE="${2:-base}"
DATE=$(date +%Y-%m-%d)

if [ ! -f "$INPUT_FILE" ]; then
  echo "Error: Input file not found: $INPUT_FILE"
  exit 1
fi

TEMPLATE_FILE="${TEMPLATES_DIR}/${TEMPLATE}.tex"
if [ ! -f "$TEMPLATE_FILE" ]; then
  echo "Error: Template not found: $TEMPLATE_FILE"
  echo "Available templates: base, tecnico, ejecutivo"
  exit 1
fi

# Determine output filename
BASENAME=$(basename "$INPUT_FILE" .md)
OUTPUT_FILE="${OUTPUT_DIR}/${BASENAME}.tex"

# Avoid overwriting
if [ -f "$OUTPUT_FILE" ]; then
  TIMESTAMP=$(date +%H%M%S)
  OUTPUT_FILE="${OUTPUT_DIR}/${BASENAME}_${TIMESTAMP}.tex"
fi

# Copy template as starting point
cp "$TEMPLATE_FILE" "$OUTPUT_FILE"

echo "LaTeX template copied: ${OUTPUT_FILE}"
echo "  Source markdown: ${INPUT_FILE}"
echo "  Template: ${TEMPLATE} (${TEMPLATE_FILE})"
echo ""
echo "Next steps:"
echo "  1. Use the pdf-renderer agent to populate the .tex with CV content"
echo "  2. Or manually edit ${OUTPUT_FILE}"
echo "  3. Compile: xelatex ${OUTPUT_FILE}"
echo "  4. Or upload to Overleaf (see docs/overleaf-setup.md)"
