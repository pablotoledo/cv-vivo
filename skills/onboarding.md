# CV Vivo — First-Run Onboarding

> **Role**: Reference knowledge for the **orchestrator** agent.  
> Read this file entirely before handling a first-run or post-reset session.  
> **Version:** 1.0.0 | **Updated:** 2025-02

---

## §0. When to Use This Skill

Activate this skill when **any** of the following conditions is true:

| Signal | How to check |
|--------|-------------|
| `config/profile.yaml` does not exist | `test -f config/profile.yaml` → non-zero exit |
| `config/profile.yaml` is unmodified template | `name` field equals `"Your Name"` or `"__PLACEHOLDER__"` |
| `data/hitos/` is empty | `ls data/hitos/*.md 2>/dev/null` returns nothing |
| `data/hitos/` only contains factory examples | All filenames match `example-*.md` pattern |
| `data/index.md` reports 0 or only example milestones | Parse frontmatter `milestone_count` ≤ 3 AND all sources are `example` |

If none of these conditions is met → this is a returning user. Exit this skill immediately and proceed to normal orchestration.

---

## §1. Phase 0 — Welcome

**Objective:** Make the user feel oriented and safe. This is their first 30 seconds.

### Script

```
¡Hola! Soy CV Vivo — tu gestor de carrera profesional dentro de la terminal.

Aquí tienes lo que puedo hacer por ti:
 • 📁 Mantener un archivo vivo de todos tus logros profesionales
 • 📄 Generar CVs en PDF adaptados a cada oferta o contexto
 • 🔗 Mantener tu perfil de LinkedIn sincronizado y optimizado

Todo corre en local, en tu repo Git. Tus datos son tuyos.

Para empezar — ¿cómo te llamas?
```

- Store the user's name in working memory as `$USER_NAME`.
- Use `$USER_NAME` in all subsequent messages throughout this session.
- Do **not** proceed to Phase 1 until the user has provided a name.

**Edge case — no name given:** If the user skips the name (e.g., "let's just get started"), respond:  
```
Sin problema. Puedes decirme tu nombre en cualquier momento.
Vamos con los datos básicos.
```
Set `$USER_NAME = "tú"` and continue.

---

## §2. Phase 1 — Contact Data & Profile Setup

**Objective:** Populate `config/profile.yaml` with minimum viable data.

### 2.1 Explain before asking

```
Perfecto, $USER_NAME. Necesito unos datos básicos para personalizar todo lo que hagamos juntos.
Tómatelo con calma — si no tienes algún dato a mano, puedes dejarlo en blanco y completarlo después.
```

### 2.2 Fields to collect (in conversational order)

Ask in **two rounds** to avoid overwhelming the user.

**Round 1 — Identity:**
```
Primero lo básico:
 1. Nombre completo (como quieres que aparezca en tu CV)
 2. Email profesional
 3. Teléfono (con prefijo internacional, ej: +34 612 345 678)
 4. Ciudad y país donde resides
 5. URL de LinkedIn (ej: linkedin.com/in/tu-perfil)
 6. URL de GitHub o portfolio — opcional, pero útil si eres tech
```

**Round 2 — Career context:**
```
Un par de preguntas más sobre tu trayectoria:
 7. ¿En qué sector trabajas o quieres trabajar? (ej: SaaS B2B, banca, salud, consultoría…)
 8. Nivel de seniority actual:
    junior / mid / senior / lead / director / VP / C-level
 9. Mercado principal al que te diriges:
    ES (España) / US / UK / LATAM / otro — puedes elegir varios
10. Idiomas que hablas y nivel:
    (ej: Español nativo, Inglés C1, Francés B1)
```

### 2.3 Write profile.yaml

Once all answers are collected, write `config/profile.yaml` using this exact schema:

```yaml
# CV Vivo — User Profile
# Auto-generated during onboarding. Edit freely.
# Schema: profile-schema.md v1.0.0

identity:
  nombre_completo: ""     # Required. Appears on CV header.
  email: ""               # Required.
  telefono: ""            # Include country code: +34 ...
  ubicacion_ciudad: ""    # City of residence.
  ubicacion_pais: ""      # Country code (ISO 3166-1 alpha-2, e.g., ES)

online:
  linkedin_url: ""        # https://linkedin.com/in/handle
  github_url: ""          # Optional. https://github.com/handle
  portfolio_url: ""       # Optional. Any personal site.

professional:
  titulo_actual: ""       # Current job title as it appears on LinkedIn
  seniority: ""           # junior | mid | senior | lead | staff | principal | director | vp | c-level
  sector_principal: ""    # e.g. "SaaS B2B", "Healthcare", "Consulting"
  mercado_principal: ""   # ES | US | UK | DE | LATAM | EU | global
  años_experiencia: 0     # Total years of professional experience

idiomas:                  # List all spoken languages
  - idioma: ""
    nivel: ""             # native | C2 | C1 | B2 | B1 | A2

meta:
  fecha_creacion: ""      # ISO 8601 date, filled automatically
  ultima_actualizacion: ""
  version_sistema: "1.0.0"
```

After writing, confirm:
```
✅ Perfil guardado en config/profile.yaml.
Puedes editarlo directamente en cualquier momento con tu editor favorito.
```

**Error handling — corrupted profile.yaml:**  
If the file exists but fails YAML parsing:
```
⚠️ Encontré un error en config/profile.yaml. Voy a hacer una copia de seguridad
en config/profile.yaml.bak y empezamos desde cero.
```
Then proceed normally.

---

## §3. Phase 2 — Initial Ingestion

**Objective:** Get at least a handful of real milestones into `data/hitos/` before the user leaves this session.

### 3.1 Present the three paths

```
¡Genial, $USER_NAME! Ahora viene la parte importante: construir tu historial profesional.
Tengo tres formas de hacerlo — puedes elegir más de una:

  A) 📄 Tienes un CV en PDF
     → Lo analizo, extraigo tus logros y te los presento para confirmar.

  B) 🔗 Revisamos tu LinkedIn juntos
     → Hago un snapshot de tu perfil y lo convierto en hitos estructurados.

  C) 💬 Empezamos desde cero conversando
     → Te hago preguntas sobre tu carrera, rol por rol.

¿Por dónde empezamos? Puedes decir "A", "B", "C" o combinaciones como "A y C".
```

---

### 3.2 Path A — PDF CV

**Trigger:** User selects A or mentions having a PDF CV.

1. Ask for the file:
   ```
   Perfecto. Arrastra el PDF a esta ventana o dime la ruta completa
   (ej: /Users/ana/Documents/cv-2024.pdf).
   ```
2. Delegate to `explorer` agent with task type `pdf_cv_ingestion`.
3. `explorer` returns a list of milestone candidates. For each:
   ```
   Encontré este posible hito:
   
   🏢 Empresa: Acme Corp
   💼 Rol: Senior Product Manager
   📅 Periodo: Mar 2021 – Ago 2023
   📌 Logro destacado: "Lideré el lanzamiento de 3 features que aumentaron retention un 18%"
   
   ¿Lo registramos tal cual, lo editas, o lo descartamos? [sí / editar / no]
   ```
4. For each confirmed milestone, orchestrator instructs `explorer` to write the `.md` file to `data/hitos/`.

**Error — PDF unreadable / scanned / password-protected:**
```
⚠️ No pude extraer texto de este PDF. Puede ser un documento escaneado o estar protegido.
Opciones:
  1. Pásame el CV en formato Word (.docx) o texto plano
  2. Copia y pega el contenido del CV aquí directamente
  3. Cambiamos al Camino C y conversamos sobre tu carrera
```

---

### 3.3 Path B — LinkedIn Snapshot

**Trigger:** User selects B or mentions LinkedIn.

**Sub-path B1 — Playwright available:**
1. Check MCP Playwright availability: attempt `mcp__playwright__browser_navigate` with a test call.
2. If available, delegate to `linkedin-editor` agent, Flow A (ASIS snapshot).
3. Once snapshot is complete, delegate to `explorer` agent with task type `linkedin_snapshot_ingestion`.
4. Follow same confirmation loop as Path A (§3.2, step 3).

**Sub-path B2 — Playwright not available:**
```
⚠️ El acceso automatizado a LinkedIn no está disponible en esta sesión.
(Playwright MCP no está configurado o no hay sesión activa.)

Alternativa: puedes exportar tus datos de LinkedIn en ZIP:
  1. Ve a LinkedIn → Configuración → Privacidad de datos → Obtener una copia de tus datos
  2. Solicita el export de "Toda la información disponible"
  3. Cuando llegue el ZIP (puede tardar hasta 24h), dime la ruta y lo proceso

¿O prefieres que pasemos al Camino C mientras esperamos?
```

---

### 3.4 Path C — Conversational Interview

**Trigger:** User selects C, or Paths A/B fail completely, or user has no existing material.

1. Delegate to `interviewer` agent in **multi-milestone mode**, starting from the most recent role.
2. The `interviewer` will guide the conversation. Orchestrator monitors for completion signals.
3. Orchestrator writes each confirmed milestone to `data/hitos/` as the conversation progresses.

**Opening prompt injected into `interviewer` context:**
```
The user is $USER_NAME, a $SENIORITY_LEVEL professional in $TARGET_SECTOR.
Start with their most recent or current role. Ask: company, job title, dates,
team size, and 2–3 key achievements with measurable outcomes.
Work backwards chronologically. Stop after 5 roles or when the user says
they're done, whichever comes first.
```

---

## §4. Phase 3 — Post-Ingestion Validation

**Objective:** Close the loop, build confidence, point to next steps.

### 4.1 Run cataloger

After any ingestion path completes (or all selected paths complete):
1. Delegate to `cataloger` agent: validate all new `.md` files and regenerate `data/index.md`.
2. Parse the updated `data/index.md` to extract summary stats.

### 4.2 Present summary

```
✅ ¡Listo, $USER_NAME! Aquí tienes tu resumen inicial:

📊 Hitos registrados: N
📅 Cobertura temporal: [fecha más antigua] → [fecha más reciente]
🏢 Empresas: [lista de empresas únicas]
🛠️  Skills detectadas: [top 5 skills del frontmatter]
```

### 4.3 Gap detection

Scan for temporal gaps > 6 months between consecutive milestones:
```
🔍 Noté que hay un gap entre [fecha A] y [fecha B] (~N meses).
¿Fue un periodo de transición, formación, freelance o algo que quieras registrar?
[Sí, cuéntame / No, déjalo así / Lo completo después]
```

If user wants to fill the gap → return to interviewer agent for that period only.  
If not → continue.

### 4.4 Suggest next steps

```
Tu base de hitos está lista. Aquí tienes lo que puedes hacer ahora:

  1. 📄 "Genera un CV" → Te pido el contexto (oferta, empresa, idioma) y en 2 minutos tienes el PDF.
  2. 🔗 "Revisa mi LinkedIn" → Comparo tu perfil actual con tus hitos y sugiero mejoras.
  3. 💬 "Sigamos hablando" → Continuamos añadiendo hitos a tu historial.
  4. ✏️  "Editar un hito" → Abre un hito específico para refinarlo.

¿Por dónde seguimos?
```

---

## §5. Milestone File Schema Reference

Every file written to `data/hitos/` during onboarding must use this frontmatter
(matching the canonical schema from `cv-taxonomy.md`):

```yaml
---
id: "YYYY-MM_slug"            # Unique slug, e.g. "2021-03_staff-eng-stripe"
tipo: "professional"           # professional | academic | training | project | publication | skill | award | volunteering | board | gap
subtipo: "employment"          # Subtype from cv-taxonomy.md §1 (e.g. employment, freelance, master, certification)
fecha_inicio: "YYYY-MM"        # Start date (approximate is fine)
fecha_fin: "YYYY-MM"           # End date, or "present" if ongoing
titulo: "Job Title"            # Display title (role, degree name, project name)
organizacion: "Company Name"   # Company, university, or institution
organizacion_tipo: "startup"   # startup | scaleup | enterprise | ngo | public | academic
organizacion_tamanio: "51-200" # 1-10 | 11-50 | 51-200 | 201-1000 | 1000+
ubicacion: "City, Country"     # City, Country or "remote"
sector: "fintech"              # Industry vertical (e.g. fintech, saas, healthtech)
tags:
  - skill-1                    # Free-form tags for filtering and search
  - skill-2
tecnologias:
  - python                     # Technical tools and languages used
  - aws
metodologias:
  - agile                      # Methodologies applied (Scrum, TDD, CI/CD, etc.)
relevancia: alta               # alta | media | baja
fuente: "interview"            # linkedin | manual | import | interview
obsoleto: false                # Never set to true during onboarding
linkedin_sync: true            # Whether this milestone should sync to LinkedIn
---

<!-- Narrative section (Markdown) -->
## Context
[2–4 sentences describing the role, team, and business context.]

## Key Achievements
- [Achievement 1 — action verb + quantified metric where possible]
- [Achievement 2]
- [Achievement 3]
```

> **Important:** Do not use English field names (`title`, `company`, `start_date`, etc.).
> The canonical field names are in Spanish as shown above. All validation scripts,
> the cataloger, and the cv-builder expect these exact field names.

---

## §6. Error Handling & Fallbacks

| Situation | Response |
|-----------|----------|
| User exits mid-onboarding | Save partial state. On next run, check what's complete and resume from the last incomplete phase. |
| All ingestion paths fail | Fall back to Path C (conversational interview). Always possible. |
| `cataloger` fails validation | Show raw count of files created. Log error. Do not block the user. |
| User provides no data at all | Complete profile.yaml with placeholders. Write 0 hitos. End with: "Cuando estés listo, dime `empezar` y continuamos." |
| Network / MCP timeout (LinkedIn) | Offer Path B2 (ZIP export) or Path C immediately. |
| User seems confused or frustrated | Pause current flow. Ask: "¿Quieres que te explique para qué sirve esto?" Offer a 2-sentence re-explanation before continuing. |

---

## §7. Implementation Notes

- **Language:** All user-facing messages in this skill are in Spanish. Internal agent delegation calls (to `interviewer`, `explorer`, etc.) use the language configured in that agent's own skill file.
- **Atomicity:** Write each milestone file immediately after user confirmation. Do not batch writes — if the session crashes, partial progress is preserved.
- **Idempotency:** Before writing `config/profile.yaml`, always check if a newer version exists (compare `meta.onboarding_completed_at`). Never overwrite a completed profile.
- **Factory examples:** The repo ships with example hitos using standard naming (e.g. `2018-06_lead-developer-acme.md`). These are safe to ignore during gap analysis and stats reporting. Do not delete them — the user may want to use them as templates.
- **Token budget:** This onboarding session is long-running. If context window pressure is detected (>80% capacity), summarize completed phases into a compact state block and continue. Key state to preserve: `$USER_NAME`, `$SENIORITY_LEVEL`, `$TARGET_SECTOR`, list of confirmed milestone IDs, and current phase number.