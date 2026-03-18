#!/usr/bin/env bash
# validate-hitos.sh — Validates frontmatter fields in all data/hitos/*.md files
# Usage: bash tools/validate-hitos.sh
# Dependencies: bash, grep (standard). No yq required.

set -euo pipefail

HITOS_DIR="$(dirname "$0")/../data/hitos"
errors=0
warnings=0
files_checked=0

# Required fields for all tipos
REQUIRED_FIELDS=("id" "tipo" "fecha_inicio" "titulo" "tags" "relevancia")

# Conditionally required: organizacion for professional/academic/training
# Conditionally required: fecha_fin for professional/academic/project/training
# Conditionally required: tecnologias for professional/project

VALID_TIPOS="professional academic training project publication skill award volunteering board gap"
VALID_RELEVANCIA="alta media baja"

log_error() {
  echo "  ❌ $1"
  ((errors++)) || true
}

log_warning() {
  echo "  ⚠️  $1"
  ((warnings++)) || true
}

for file in "$HITOS_DIR"/*.md; do
  [ -f "$file" ] || continue
  ((files_checked++)) || true
  filename=$(basename "$file")
  has_issue=false

  # Check file has frontmatter
  first_line=$(head -1 "$file")
  if [ "$first_line" != "---" ]; then
    echo "❌ $filename: Missing YAML frontmatter (file must start with ---)"
    ((errors++)) || true
    continue
  fi

  # Extract values
  id=$(grep -m1 '^id:' "$file" | sed 's/id: *//;s/"//g;s/^ *//;s/ *$//') || true
  tipo=$(grep -m1 '^tipo:' "$file" | sed 's/tipo: *//;s/"//g;s/^ *//;s/ *$//') || true
  titulo=$(grep -m1 '^titulo:' "$file" | sed 's/titulo: *//;s/"//g;s/^ *//;s/ *$//') || true
  fecha_inicio=$(grep -m1 '^fecha_inicio:' "$file" | sed 's/fecha_inicio: *//;s/"//g;s/^ *//;s/ *$//') || true
  fecha_fin=$(grep -m1 '^fecha_fin:' "$file" | sed 's/fecha_fin: *//;s/"//g;s/^ *//;s/ *$//') || true
  tags=$(grep -m1 '^tags:' "$file" | sed 's/tags: *//;s/\[//;s/\]//;s/"//g;s/^ *//;s/ *$//') || true
  relevancia=$(grep -m1 '^relevancia:' "$file" | sed 's/relevancia: *//;s/"//g;s/^ *//;s/ *$//') || true
  organizacion=$(grep -m1 '^organizacion:' "$file" | sed 's/organizacion: *//;s/"//g;s/^ *//;s/ *$//') || true
  tecnologias=$(grep -m1 '^tecnologias:' "$file" | sed 's/tecnologias: *//;s/\[//;s/\]//;s/"//g;s/^ *//;s/ *$//') || true

  echo "🔍 $filename"

  # Check required fields
  [ -z "$id" ]           && log_error "Missing required field: 'id'" && has_issue=true
  [ -z "$tipo" ]         && log_error "Missing required field: 'tipo'" && has_issue=true
  [ -z "$titulo" ]       && log_error "Missing required field: 'titulo'" && has_issue=true
  [ -z "$fecha_inicio" ] && log_error "Missing required field: 'fecha_inicio'" && has_issue=true
  [ -z "$tags" ]         && log_error "Missing required field: 'tags'" && has_issue=true
  [ -z "$relevancia" ]   && log_error "Missing required field: 'relevancia'" && has_issue=true

  # Validate tipo enum
  if [ -n "$tipo" ] && ! echo "$VALID_TIPOS" | grep -qw "$tipo"; then
    log_error "Invalid 'tipo': '${tipo}'. Must be one of: ${VALID_TIPOS}"
    has_issue=true
  fi

  # Validate relevancia enum
  if [ -n "$relevancia" ] && ! echo "$VALID_RELEVANCIA" | grep -qw "$relevancia"; then
    log_error "Invalid 'relevancia': '${relevancia}'. Must be one of: alta, media, baja"
    has_issue=true
  fi

  # Validate fecha_inicio format (YYYY-MM)
  if [ -n "$fecha_inicio" ] && ! echo "$fecha_inicio" | grep -qE '^[0-9]{4}-[0-9]{2}$'; then
    log_error "Invalid 'fecha_inicio' format: '${fecha_inicio}'. Must be YYYY-MM"
    has_issue=true
  fi

  # Validate fecha_fin format if present
  if [ -n "$fecha_fin" ] && [ "$fecha_fin" != "present" ] && ! echo "$fecha_fin" | grep -qE '^[0-9]{4}-[0-9]{2}$'; then
    log_error "Invalid 'fecha_fin' format: '${fecha_fin}'. Must be YYYY-MM or 'present'"
    has_issue=true
  fi

  # Conditional: organizacion required for professional/academic/training
  if echo "professional academic training volunteering" | grep -qw "$tipo" && [ -z "$organizacion" ]; then
    log_error "Missing 'organizacion' (required when tipo=${tipo})"
    has_issue=true
  fi

  # Conditional: organizacion_tipo and sector recommended for professional
  if [ "$tipo" = "professional" ]; then
    org_tipo=$(grep -m1 '^organizacion_tipo:' "$file" | sed 's/organizacion_tipo: *//;s/"//g;s/^ *//;s/ *$//') || true
    [ -z "$org_tipo" ] && log_warning "Missing 'organizacion_tipo' (recommended when tipo=professional)"
    
    file_sector=$(grep -m1 '^sector:' "$file" | sed 's/sector: *//;s/"//g;s/^ *//;s/ *$//') || true
    [ -z "$file_sector" ] && log_warning "Missing 'sector' (recommended when tipo=professional)"
  fi

  # Conditional: fecha_fin required for professional/academic/project/training
  if echo "professional academic project training" | grep -qw "$tipo" && [ -z "$fecha_fin" ]; then
    log_warning "Missing 'fecha_fin' (expected when tipo=${tipo})"
    has_issue=true
  fi

  # Conditional: tecnologias recommended for professional/project
  if echo "professional project" | grep -qw "$tipo" && [ -z "$tecnologias" ]; then
    log_warning "Missing 'tecnologias' (recommended when tipo=${tipo})"
    has_issue=true
  fi

  # Check id naming convention (YYYY-MM_slug)
  if [ -n "$id" ] && ! echo "$id" | grep -qE '^[0-9]{4}-[0-9]{2}_[a-z0-9-]+$'; then
    log_warning "Non-standard 'id' format: '${id}'. Recommended: YYYY-MM_slug (lowercase, hyphens)"
  fi

  $has_issue || echo "  ✅ OK"
  echo ""
done

echo "========================================"
echo "Validation complete"
echo "  Files checked: ${files_checked}"
echo "  Errors: ${errors}"
echo "  Warnings: ${warnings}"

if [ "$errors" -gt 0 ]; then
  exit 1
else
  exit 0
fi
