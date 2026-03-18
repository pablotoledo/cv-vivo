# Profile Schema & Configuration

> **Role**: Reference for all agents. Defines `config/profile.yaml` structure.  
> **Version:** 1.0.0 | **Updated:** 2025-02  
> **Used by:** Orchestrator, CV Builder, PDF Renderer, LinkedIn Editor, Interviewer  

---

## Objective

Define the complete contract for `config/profile.yaml` — the single source of truth for user identity, professional context, and CV preferences in the CV Vivo multiagent system. Every agent reads from this file; no agent writes to it (except the Setup Wizard on first run).

## When to Use This Skill

- Bootstrapping a new CV Vivo installation
- Validating an existing `profile.yaml` before running any agent
- Onboarding a new agent that needs to read user data
- Debugging inconsistencies between agent outputs

## When NOT to Use This Skill

- For milestone/experience data → use `milestones/` schema
- For per-CV customization → use `cv_config.yaml`
- For agent-specific settings → use each agent's own config block

---

## Field Reference

### Block 1: Identity (`identity`)

| Field | Type | Required | Description | Used By |
|-------|------|----------|-------------|---------|
| `nombre_completo` | string | ✅ Required | Full legal name, exactly as it should appear on the CV | CV Builder, PDF Renderer |
| `email` | string | ✅ Required | Professional email address; must be valid format | CV Builder, PDF Renderer, LinkedIn Editor |
| `telefono` | string | ✅ Required | Phone number in E.164 format: `+XX XXX XXX XXXX` | CV Builder, PDF Renderer |
| `ubicacion_ciudad` | string | ✅ Required | City of residence (e.g., `Madrid`) | CV Builder, PDF Renderer |
| `ubicacion_pais` | string | ✅ Required | Country of residence, ISO 3166-1 alpha-2 preferred (e.g., `ES`) | CV Builder, Interviewer |

**Orchestrator behavior:** If any Identity field is empty, halt session and prompt user to complete it. These fields are non-negotiable — no CV can be rendered without them.

---

### Block 2: Online Presence (`online`)

| Field | Type | Required | Description | Used By |
|-------|------|----------|-------------|---------|
| `linkedin_url` | string | ✅ Required | Full LinkedIn profile URL | CV Builder, LinkedIn Editor |
| `github_url` | string | ⚪ Optional | GitHub profile URL | CV Builder (tech template only) |
| `portfolio_url` | string | ⚪ Optional | Personal website or portfolio URL | CV Builder, PDF Renderer |
| `twitter_url` | string | ⚪ Optional | X/Twitter profile URL (include only if professionally active) | CV Builder |

**Orchestrator behavior:** If `linkedin_url` is missing, warn user and skip LinkedIn Editor agent for the session. Optional fields that are empty are silently omitted from CV output.

---

### Block 3: Professional Context (`professional`)

| Field | Type | Required | Allowed Values | Description | Used By |
|-------|------|----------|----------------|-------------|---------|
| `titulo_actual` | string | ✅ Required | Free text | Current job title as it appears on LinkedIn (e.g., `Senior Backend Engineer`) | CV Builder, Orchestrator |
| `seniority` | enum | ✅ Required | `junior` `mid` `senior` `lead` `staff` `principal` `director` `vp` `c-level` | Career level used to calibrate CV tone and Interviewer question depth | Orchestrator, Interviewer, CV Builder |
| `sector_principal` | string | ✅ Required | Free text (e.g., `fintech`, `healthtech`, `saas`) | Primary industry sector; drives keyword selection in CV Builder | CV Builder, LinkedIn Editor, Interviewer |
| `sector_secundario` | string | ⚪ Optional | Free text | Secondary sector for cross-industry profiles | CV Builder |
| `mercado_principal` | enum | ✅ Required | `ES` `US` `UK` `DE` `LATAM` `EU` `global` | Target job market; affects CV language register, date formats, and salary expectations | CV Builder, PDF Renderer, Interviewer |
| `mercado_secundario` | enum | ⚪ Optional | Same as `mercado_principal` | Secondary target market | CV Builder |
| `años_experiencia` | integer | ✅ Required | Positive integer | Total years of professional experience; used by Interviewer to calibrate difficulty | Interviewer, CV Builder |

**Orchestrator behavior:** If `seniority` or `mercado_principal` are missing, apply safe defaults (`senior` and `global` respectively) and log a warning. If `sector_principal` is missing, prompt user — it critically affects keyword optimization.

---

### Block 4: Languages (`idiomas`)

An **array** of language objects. At least one entry is required.

```yaml
idiomas:
  - idioma: string     # Language name in English (e.g., "Spanish", "English")
    nivel: enum        # native | C2 | C1 | B2 | B1 | A2
```

| Field | Type | Required | Description | Used By |
|-------|------|----------|-------------|---------|
| `idioma` | string | ✅ Required (per entry) | Language name | CV Builder, Interviewer |
| `nivel` | enum | ✅ Required (per entry) | CEFR level or `native` | CV Builder, PDF Renderer |

**Orchestrator behavior:** If the array is empty or missing, halt and prompt user. CV Builder requires at least one language to populate the Languages section correctly.

---

### Block 5: CV Preferences (`cv_preferences`)

| Field | Type | Required | Allowed Values | Default | Description | Used By |
|-------|------|----------|----------------|---------|-------------|---------|
| `foto_disponible` | boolean | ⚪ Optional | `true` / `false` | `false` | Whether a professional photo is available in `assets/` | PDF Renderer |
| `formato_preferido` | enum | ⚪ Optional | `pdf` `markdown` `both` | `pdf` | Output format for generated CVs | CV Builder, PDF Renderer |
| `template_preferido` | enum | ⚪ Optional | `base` `tecnico` `ejecutivo` `auto` | `auto` | CV template. `auto` selects based on `seniority` and `sector_principal` | CV Builder, PDF Renderer |
| `longitud_preferida` | enum | ⚪ Optional | `1-page` `2-page` `auto` | `auto` | Target CV length. `auto` = 1 page for <5 years exp, 2 pages otherwise | CV Builder |

**Orchestrator behavior:** All CV Preference fields have sensible defaults. Missing values are silently substituted — no session halt required.

---

### Block 6: Meta (`meta`)

| Field | Type | Required | Description | Used By |
|-------|------|----------|-------------|---------|
| `fecha_creacion` | date | ✅ Required | ISO 8601 date when profile was first created (e.g., `2025-02-01`) | Orchestrator |
| `ultima_actualizacion` | date | ✅ Required | ISO 8601 date of last manual update | Orchestrator |
| `version_sistema` | string | ✅ Required | CV Vivo semver at time of profile creation (e.g., `1.0.0`) | Orchestrator |

---

## Orchestrator Startup Protocol

When the Orchestrator reads `profile.yaml`, it must execute this validation sequence:

```
1. CHECK file exists at config/profile.yaml
   → If missing: run Setup Wizard, then halt until complete.

2. VALIDATE all Required fields are non-empty strings/values
   → Critical halt fields: identity.*, professional.titulo_actual,
     professional.seniority, professional.mercado_principal,
     idiomas (non-empty array)
   → Warning-only fields: professional.sector_principal,
     online.linkedin_url

3. APPLY defaults for all Optional + missing CV Preference fields

4. INJECT context into session: "User is a {seniority} {titulo_actual}
   in {sector_principal}, targeting {mercado_principal} market,
   with {años_experiencia} years of experience."

5. LOG any warnings but proceed if no critical fields are missing.
```

---

## Complete Template: `config/profile.yaml.template`

```yaml
# =============================================================================
# CV VIVO — Profile Configuration
# Copy this file to config/profile.yaml and fill in your details.
# Fields marked [REQUIRED] must be filled. [OPTIONAL] fields can be left empty.
# =============================================================================

identity:
  # [REQUIRED] Your full name as it should appear on your CV
  nombre_completo: ""

  # [REQUIRED] Professional email address
  email: ""

  # [REQUIRED] Phone with country code. Format: +XX XXX XXX XXXX
  telefono: ""

  # [REQUIRED] City of residence
  ubicacion_ciudad: ""

  # [REQUIRED] Country code (ISO 3166-1 alpha-2 recommended, e.g., ES, US, DE)
  ubicacion_pais: ""

online:
  # [REQUIRED] Full LinkedIn URL, e.g., https://linkedin.com/in/yourhandle
  linkedin_url: ""

  # [OPTIONAL] GitHub profile URL
  github_url: ""

  # [OPTIONAL] Personal website or portfolio
  portfolio_url: ""

  # [OPTIONAL] X/Twitter — only include if professionally active
  twitter_url: ""

professional:
  # [REQUIRED] Your current job title as it appears on LinkedIn
  titulo_actual: ""

  # [REQUIRED] Career level
  # Options: junior | mid | senior | lead | staff | principal | director | vp | c-level
  seniority: senior

  # [REQUIRED] Primary industry sector (e.g., fintech, healthtech, saas, ecommerce)
  sector_principal: ""

  # [OPTIONAL] Secondary sector for cross-industry profiles
  sector_secundario: ""

  # [REQUIRED] Primary target job market
  # Options: ES | US | UK | DE | LATAM | EU | global
  mercado_principal: global

  # [OPTIONAL] Secondary target market
  mercado_secundario: ""

  # [REQUIRED] Total years of professional experience (integer)
  años_experiencia: 0

idiomas:
  # [REQUIRED] At least one entry. nivel options: native | C2 | C1 | B2 | B1 | A2
  - idioma: ""
    nivel: native
  # Add more languages as needed:
  # - idioma: English
  #   nivel: C1

cv_preferences:
  # [OPTIONAL] Is a professional photo available in assets/photo.jpg?
  foto_disponible: false

  # [OPTIONAL] Output format. Options: pdf | markdown | both
  formato_preferido: pdf

  # [OPTIONAL] CV template. Options: base | tecnico | ejecutivo | auto
  # "auto" selects based on your seniority and sector
  template_preferido: auto

  # [OPTIONAL] Target CV length. Options: 1-page | 2-page | auto
  # "auto" = 1-page if <5 years experience, 2-page otherwise
  longitud_preferida: auto

meta:
  # [REQUIRED] Date this profile was created. Format: YYYY-MM-DD
  fecha_creacion: ""

  # [REQUIRED] Date of last update. Format: YYYY-MM-DD
  ultima_actualizacion: ""

  # [REQUIRED] CV Vivo version when this profile was created
  version_sistema: "1.0.0"
```

---

## Complete Example: Realistic Filled Profile

```yaml
identity:
  nombre_completo: "Laura Martínez Ruiz"
  email: "laura.martinez@protonmail.com"
  telefono: "+34 612 345 678"
  ubicacion_ciudad: "Barcelona"
  ubicacion_pais: "ES"

online:
  linkedin_url: "https://linkedin.com/in/lauramartinezruiz"
  github_url: "https://github.com/lauramdev"
  portfolio_url: "https://lauramartinez.dev"
  twitter_url: ""

professional:
  titulo_actual: "Senior Backend Engineer"
  seniority: senior
  sector_principal: fintech
  sector_secundario: saas
  mercado_principal: EU
  mercado_secundario: US
  años_experiencia: 7

idiomas:
  - idioma: Spanish
    nivel: native
  - idioma: English
    nivel: C1
  - idioma: Catalan
    nivel: native

cv_preferences:
  foto_disponible: true
  formato_preferido: both
  template_preferido: tecnico
  longitud_preferida: 2-page

meta:
  fecha_creacion: "2025-02-01"
  ultima_actualizacion: "2025-02-15"
  version_sistema: "1.0.0"
```

---

## Validation Summary

| Field Group | Criticality | Halt on Missing? |
|-------------|-------------|-----------------|
| `identity.*` | 🔴 Critical | Yes — no CV possible |
| `idiomas` (non-empty) | 🔴 Critical | Yes |
| `professional.seniority` | 🔴 Critical | Yes (default applied + warning) |
| `professional.mercado_principal` | 🔴 Critical | Yes (default applied + warning) |
| `professional.sector_principal` | 🟡 High | Warning only |
| `online.linkedin_url` | 🟡 High | Warning, LinkedIn Editor skipped |
| `professional.titulo_actual` | 🟡 High | Warning only |
| `cv_preferences.*` | 🟢 Low | No — defaults applied silently |
| `online.github_url` etc. | 🟢 Low | No — omitted from output |
| `meta.*` | 🟢 Low | No — auto-populated on first run |

---

## Implementation Notes

- All agents must read `profile.yaml` as **read-only**. Only the Setup Wizard writes to it.
- The Orchestrator should cache parsed profile data for the entire session to avoid repeated file reads.
- Date fields (`fecha_creacion`, `ultima_actualizacion`) must be validated as ISO 8601. Reject informal formats like `02/2025`.
- `telefono` should be validated against E.164 regex: `^\+[1-9]\d{6,14}$`
- `mercado_principal` drives localization: `US`/`UK` → MM/DD/YYYY dates and imperial units; `ES`/`EU`/`DE` → DD/MM/YYYY and metric; `LATAM` → DD/MM/YYYY and Spanish register.
- When `template_preferido: auto`, resolution logic: `c-level | vp | director` → `ejecutivo`; `senior | lead | staff | principal` + `sector != management` → `tecnico`; all others → `base`.