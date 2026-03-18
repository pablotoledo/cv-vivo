#!/usr/bin/env bash
# backup-hito.sh — Creates a timestamped backup before overwriting a hito
# Usage: bash tools/backup-hito.sh <path-to-hito.md>
# Called automatically by interviewer agent before updating existing milestones.

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: bash tools/backup-hito.sh <path-to-hito.md>"
  exit 1
fi

HITO_FILE="$1"

if [ ! -f "$HITO_FILE" ]; then
  # File doesn't exist yet — nothing to back up (new milestone)
  exit 0
fi

HISTORY_DIR="$(dirname "$HITO_FILE")/.history"
mkdir -p "$HISTORY_DIR"

BASENAME=$(basename "$HITO_FILE" .md)
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${HISTORY_DIR}/${BASENAME}_${TIMESTAMP}.md"

cp "$HITO_FILE" "$BACKUP_FILE"
echo "Backup created: ${BACKUP_FILE}"
