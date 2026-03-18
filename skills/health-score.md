# Profile Health Score

> **Role**: Reference for **Cataloger** agent and **Orchestrator**.
> **Version:** 1.0.0 | **Updated:** 2026-02
> **Compatibility:** Claude Sonnet/Opus, GPT-4o
> **Triggered by:** Cataloger agent — runs automatically after every ingestion hook.

---

## Objective

Define a deterministic, reproducible scoring system (0–100) that the **Cataloger** computes proactively after each ingestion and persists to `data/health.json`. The **Orchestrator** reads this file at session start to surface prioritized recommendations without waiting for the user to ask.

## When This Skill Activates

- Automatically: after every successful ingestion hook (Cataloger pipeline).
- On demand: when the user asks "how is my profile?", "what's my health score?", or any semantically equivalent query.
- On demand: when the Orchestrator detects `score < 50` at session start.

## When NOT to Use

- Do not recompute mid-conversation unless the user triggers a new ingestion.
- Do not surface score unprompted if `score > 75`.
- Do not block ingestion if `data/health.json` cannot be written — log a warning and continue.

---

## Domain Context

`data/hitos/*.md` contains professional milestones with YAML frontmatter validated by the Cataloger. `data/index.md` is a chronological index of all milestones. `cv-taxonomy.md` defines skill currency states (`active`, `recent`, `stale`, `dormant`) and milestone types (`professional`, `academic`, `training`, `project`, `volunteering`, `publication`). The health score aggregates six dimensions into a weighted composite, generating actionable recommendations that reference specific agents (`interviewer`, `reflection`) for remediation.

---

## Score Architecture

### Composite Formula

```
health_score = round(
  (timeline_coverage.raw  * 0.20) +
  (content_quality.raw    * 0.25) +
  (type_diversity.raw     * 0.10) +
  (freshness.raw          * 0.20) +
  (metadata_completeness.raw * 0.15) +
  (skill_currency.raw     * 0.10)
)
```

All `raw` values are integers in [0, 100]. The composite is also an integer in [0, 100].

---

## Dimension Definitions & Formulas

### D1 — Timeline Coverage `weight: 0.20`

**What it measures:** Continuity of the professional timeline. Unexplained gaps of more than 6 months are penalised.

**Variables:**
- `career_start`: date of the earliest hito in `data/index.md` (field `fecha_inicio`).
- `career_end`: `max(fecha_fin)` across all hitos, or `today` if any hito has `fecha_fin: present`.
- `total_months`: months between `career_start` and `career_end` (inclusive).
- `gap_list`: list of gaps where consecutive hitos have more than 6 months between `fecha_fin[n]` and `fecha_inicio[n+1]`, AND no hito of `tipo: gap` exists that covers the gap period.
- `penalised_months`: sum of months in `gap_list` that exceed 6 months per gap (i.e. `gap_months - 6` per gap).

**Formula:**
```
covered_months = total_months - penalised_months
timeline_coverage.raw = round((covered_months / total_months) * 100)
timeline_coverage.raw = max(0, min(100, timeline_coverage.raw))
```

**Calculation example:**
```
career_start = 2010-03, career_end = 2026-02 → total_months = 192
gap_list = [{ "2015-03 → 2016-01", months: 10 }]
penalised_months = 10 - 6 = 4
covered_months = 192 - 4 = 188
raw = round((188 / 192) * 100) = 98
```

**Detail string format:** `"N gaps: YYYY-MM to YYYY-MM (M months each)"` or `"No gaps detected"`.

---

### D2 — Content Quality `weight: 0.25`

**What it measures:** Percentage of `tipo: professional` hitos that contain at least one quantified achievement — a numeric metric (number, percentage, or currency) found in the **markdown body** below the frontmatter (i.e., the narrative content after the closing `---`).

**Variables:**
- `professional_hitos`: count of hitos where `tipo == "professional"`.
- `quantified_hitos`: count of professional hitos where the markdown body (content after the closing `---` of frontmatter) contains at least one match for the regex `\d[\d,\.]*\s*(%|x|€|\$|USD|hrs?|ms|pts?|users?|clients?|M|K)`.

**Formula:**
```
if professional_hitos == 0:
    content_quality.raw = 50   # neutral; no professional hitos yet
else:
    content_quality.raw = round((quantified_hitos / professional_hitos) * 100)
```

**Calculation example:**
```
professional_hitos = 5
quantified_hitos = 3  (e.g. "Reduced latency by 40%", "Onboarded 12 clients")
raw = round((3/5)*100) = 60
```

**Detail string format:** `"N/M professional hitos have quantified metrics"`.

---

### D3 — Type Diversity `weight: 0.10`

**What it measures:** Whether the profile contains a minimum breadth of milestone types.

**Valid types (from cv-taxonomy.md):** `professional`, `academic`, `training`, `project`, `volunteering`, `publication`.

**Variables:**
- `distinct_types`: count of unique `tipo` values present across all hitos.

**Formula:**
```
score_map = { 1: 10, 2: 50, 3: 80, 4: 90, 5: 95, 6: 100 }
type_diversity.raw = score_map.get(distinct_types, 10)
```

**Rationale for step-function:** the jump from 2→3 types is the most significant signal of a well-rounded profile; marginal gains beyond 4 are smaller.

**Detail string format:** `"N types: type1, type2, ..."`.

---

### D4 — Freshness `weight: 0.20`

**What it measures:** How recently the last hito was recorded. Staleness is penalised progressively.

**Variables:**
- `last_hito_date`: `max(fecha_inicio)` across all hitos (use `fecha_fin` if `fecha_inicio` is absent).
- `months_since_last`: whole months between `last_hito_date` and `today`.

**Formula:**
```
if months_since_last <= 3:
    freshness.raw = 100
elif months_since_last <= 6:
    freshness.raw = 85
elif months_since_last <= 12:
    freshness.raw = round(85 - ((months_since_last - 6) / 6) * 35)
elif months_since_last <= 24:
    freshness.raw = round(50 - ((months_since_last - 12) / 12) * 30)
else:
    freshness.raw = max(0, round(20 - (months_since_last - 24) * 1))
```

**Calculation example:**
```
months_since_last = 4 → raw = 85
months_since_last = 9 → raw = round(85 - (3/6)*35) = round(67.5) = 68
months_since_last = 18 → raw = round(50 - (6/12)*30) = 35
```

**Detail string format:** `"Last hito: N months ago (YYYY-MM)"`.

---

### D5 — Metadata Completeness `weight: 0.15`

**What it measures:** Percentage of hitos that have all conditional frontmatter fields correctly populated for their type.

**Conditional fields per type (from cv-taxonomy.md):**

| tipo | required conditional fields |
|------|----------------------------|
| professional | `organizacion`, `organizacion_tipo`, `sector`, `tecnologias` |
| academic | `organizacion` |
| training | `organizacion` |
| project | `tecnologias` |
| publication | (none) |
| volunteering | `organizacion` |

**Variables:**
- `total_hitos`: count of all hitos.
- `complete_hitos`: count of hitos where all fields required for their `tipo` are non-null and non-empty.

**Formula:**
```
if total_hitos == 0:
    metadata_completeness.raw = 0
else:
    metadata_completeness.raw = round((complete_hitos / total_hitos) * 100)
```

**Detail string format:** `"N hitos missing fields: [hito_id: missing_field, ...]"`.

---

### D6 — Skill Currency `weight: 0.10`

**What it measures:** Ratio of technical skills in `active` or `recent` state versus `stale` or `dormant`, as classified by cv-taxonomy.md.

**Currency states (cv-taxonomy.md definitions):**
- `active`: used in a professional hito within the last 12 months.
- `recent`: used in a professional hito within the last 36 months.
- `stale`: last used 36–60 months ago.
- `dormant`: last used more than 60 months ago, or never linked to a hito.

**Variables:**
- `total_skills`: count of unique skills listed across all hitos' `tecnologias` fields.
- `current_skills`: count of skills with state `active` or `recent`.

**Formula:**
```
if total_skills == 0:
    skill_currency.raw = 50   # neutral
else:
    skill_currency.raw = round((current_skills / total_skills) * 100)
```

**Detail string format:** `"N skills flagged stale/dormant: [skill1, skill2]"`.

---

## Output Schema

The Cataloger writes the following structure to `data/health.json` after each computation:

```json
{
  "score": 78,
  "generated_at": "2026-02-26T14:30:00Z",
  "dimensions": {
    "timeline_coverage": {
      "score": 85,
      "weight": 20,
      "detail": "1 gap: 2015-03 to 2016-01 (10 months)"
    },
    "content_quality": {
      "score": 60,
      "weight": 25,
      "detail": "3/5 professional hitos have quantified metrics"
    },
    "type_diversity": {
      "score": 90,
      "weight": 10,
      "detail": "4 types: professional, academic, training, project"
    },
    "freshness": {
      "score": 70,
      "weight": 20,
      "detail": "Last hito: 4 months ago (2025-10)"
    },
    "metadata_completeness": {
      "score": 82,
      "weight": 15,
      "detail": "2 hitos missing tecnologias: backend-dataco-2022, project-mlops-2021"
    },
    "skill_currency": {
      "score": 75,
      "weight": 10,
      "detail": "2 skills flagged stale: AngularJS, jQuery"
    }
  },
  "top_recommendations": [
    "Add quantified metrics to 'Backend Dev — DataCo' (content_quality)",
    "Fill timeline gap 2015-03 to 2016-01 (timeline_coverage)",
    "Update or renew stale skill: AngularJS (skill_currency)"
  ]
}
```

**Recommendation generation rules:** Sort all triggered alerts (see Thresholds section) by `weight * (100 - dimension_score)` descending. Take the top 3 as `top_recommendations`. Each recommendation must name the specific hito, skill, or date range involved — never generic messages.

---

## Thresholds & Alerts

Each threshold generates a recommendation string and optionally routes to a specific agent.

| Dimension | Threshold | Recommendation template | Agent |
|-----------|-----------|------------------------|-------|
| `timeline_coverage` | < 60 | `"Use the interviewer to cover the gap [YYYY-MM to YYYY-MM]"` | `interviewer` |
| `timeline_coverage` | 60–79 | `"Fill timeline gap [YYYY-MM to YYYY-MM] (timeline_coverage)"` | `interviewer` |
| `content_quality` | < 50 | `"Use the interviewer to add metrics to '[hito_title]'"` | `interviewer` |
| `content_quality` | 50–74 | `"Add quantified metrics to '[hito_title]' (content_quality)"` | — |
| `type_diversity` | < 80 | `"Add a hito of type [missing_type] to diversify your profile"` | `interviewer` |
| `freshness` | < 40 | `"It's been [N] months since your last hito. Start a reflection session?"` | `reflection` |
| `freshness` | 40–69 | `"[N] months since last hito. Consider logging recent work."` | — |
| `metadata_completeness` | < 70 | `"Fill missing fields in: [hito_id] — [missing_fields]"` | — |
| `skill_currency` | < 60 | `"Update or renew stale skill: [skill_name] (skill_currency)"` | — |

**Alert priority:** An alert is only included in `top_recommendations` if its dimension score is below the threshold AND `weight * (100 - score) > 500` (i.e. materially impactful).

---

## Orchestrator Behaviour

The Orchestrator reads `data/health.json` at session start and applies these rules exactly:

```
if score < 50:
    say: "Your profile needs attention. Top areas: [top_recommendations[0]], [top_recommendations[1]]."
    offer to launch recommended agent.

elif 50 <= score <= 75:
    say: "One thing worth addressing: [top_recommendations[0]]."

elif score > 75:
    # Silent — do not mention score unless user asks.
    pass

# Always respond to direct queries:
if user asks ("how is my profile?", "health score?", "score?", "what's my profile like?"):
    summarise all 6 dimensions + composite score + top_recommendations.
```

---

## Cataloger Implementation Checklist

Before writing `data/health.json`, the Cataloger must:

- [ ] Read all files in `data/hitos/*.md` and parse frontmatter.
- [ ] Read `data/index.md` to verify index is consistent with hito files.
- [ ] Load `cv-taxonomy.md` to classify skill currency states.
- [ ] Compute each dimension independently using the formulas above.
- [ ] Apply the composite formula and round to integer.
- [ ] Generate `top_recommendations` sorted by impact weight.
- [ ] Write the complete JSON structure to `data/health.json` (overwrite).
- [ ] Log: `"[health-score] Score: {score} | Generated: {timestamp}"`.
- [ ] If any dimension cannot be computed (e.g. no hitos exist), set `raw = 0` for that dimension and add `"detail": "No data available"`.

---

## Edge Cases & Graceful Degradation

| Situation | Behaviour |
|-----------|-----------|
| Zero hitos in `data/hitos/` | All dimensions = 0 except D2 and D6 (neutral 50). Composite ≈ 10. |
| Only one hito | D1 = 100 (no gaps possible), D3 = 10 (one type). |
| `fecha_fin: present` on multiple hitos | Use `today` as `career_end`; also as `last_hito_date`. |
| Malformed frontmatter in a hito | Skip that hito for scoring; log warning. Do not abort. |
| `cv-taxonomy.md` unavailable | Set `skill_currency.raw = 50` (neutral) and note in detail. |
| `data/health.json` write fails | Log error, do not crash ingestion pipeline. |

---

## Quality Criteria

| Criterion | Weight | Description |
|-----------|--------|-------------|
| Determinism | High | Same input always produces same score — no LLM interpretation in formulas. |
| Actionability | High | Every recommendation names a specific hito, skill, or date range. |
| Completeness | Medium | All 6 dimensions computed; no silent omissions. |
| Schema compliance | Medium | Output JSON matches the defined schema exactly. |
| Performance | Low | Computation completes in < 2s for profiles with up to 200 hitos. |

---

## Implementation Notes

- **Date arithmetic:** Use ISO 8601 dates. Compute month differences as `(year_end - year_start) * 12 + (month_end - month_start)`. Do not use approximate day-based math.
- **Regex for metrics detection (D2):** Apply to the full markdown body of each professional hito (all text after the closing `---` of frontmatter). Do not look for a `logros` frontmatter field — achievements are written as narrative markdown, not YAML.
- **Skill deduplication (D6):** Normalise skill names to lowercase before counting (e.g. `"React"` and `"react"` are the same skill).
- **Idempotency:** Running the Cataloger twice on unchanged data must produce the exact same `health.json` (same score, same `generated_at` format; timestamp will differ naturally).
- **Versioning:** If the scoring formula changes, increment the skill version and add a `schema_version` field to `health.json` so downstream consumers can detect breaking changes.

---

*Profile Health Score Skill — v1.0.0 — CV Vivo System*
*Designed for deterministic execution by LLM agents without human interpretation of formulas.*