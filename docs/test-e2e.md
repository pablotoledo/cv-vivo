# CV Vivo — E2E Test Scenarios

**Version**: v0.4  
**Purpose**: Validate end-to-end flows across all subagents before use with real data.

---

## Prerequisites

Before running these tests:
1. Copy `config/profile.yaml.template` to `config/profile.yaml` and fill in your details
2. Ensure `data/hitos/` contains at least the 3 example milestones (shipped with the repo)
3. Ensure `tools/*.sh` scripts are executable (`chmod +x tools/*.sh`)

---

## Scenario 1: Add a Single Milestone (Interviewer)

**Trigger phrase**: "I worked as a Backend Developer at FinTech Corp from 2020 to 2023"

**Expected flow**:
1. Orchestrator routes to `interviewer` agent
2. Interviewer asks follow-up questions (company details, achievements, technologies)
3. Interviewer presents proposed milestone in full frontmatter format
4. User confirms
5. File created at `data/hitos/2020-01_backend-developer-fintech-corp.md` (exact slug may vary)
6. Hook fires: `build-index.sh` regenerates `data/index.md`
7. Hook fires: `validate-hitos.sh` reports no errors
8. Interviewer asks "Is there anything else from this period?"

**Verify**:
- [ ] File exists in `data/hitos/` with correct frontmatter
- [ ] `data/index.md` includes the new milestone
- [ ] Frontmatter has all required fields per `cv-taxonomy` skill
- [ ] Narrative body includes at least one quantified achievement

---

## Scenario 2: Multi-Hito Intake Session (Interviewer)

**Trigger phrase**: "I want to add my last 3 jobs"

**Expected flow**:
1. Orchestrator routes to `interviewer` agent
2. Interviewer acknowledges multi-hito mode: "Let's do a full intake session"
3. Interviewer works through each job one at a time, most recent first
4. After each milestone is saved, session progress tracker is shown
5. After all 3 are done, full session summary is presented

**Verify**:
- [ ] 3 files created in `data/hitos/`
- [ ] Session progress tracker was displayed after each save
- [ ] Milestones were processed most-recent-first
- [ ] `data/index.md` includes all 3 new milestones
- [ ] Each milestone has quantified achievements (CAR formula applied)

---

## Scenario 3: Generate a Technical CV with Job Description (CV Builder)

**Trigger phrase**: "Generate a CV for this role" + paste a job description for a Senior Backend Engineer position

**Expected flow**:
1. Orchestrator routes to `cv-builder` agent
2. CV Builder asks clarifying questions (type, market) — user says "technical, US market"
3. CV Builder reads `config/profile.yaml` for contact details
4. **JD Sub-Flow activates**:
   - Parses JD into must-haves, nice-to-haves, keywords
   - Scores each milestone in `data/index.md` against the JD
   - Presents match analysis with scores and gap analysis
5. CV Builder proposes milestone selection (with match scores)
6. User confirms selection
7. CV Builder generates markdown CV with keyword mirroring applied
8. Output saved to `output/technical-cv_{context}_{date}.md`
9. 20 Golden Rules check is run and reported
10. CV Builder asks "What would you like to change?"

**Verify**:
- [ ] JD was parsed correctly (must-haves vs nice-to-haves separated)
- [ ] Match scores were displayed for each milestone
- [ ] Gap analysis identified missing skills
- [ ] Output file exists in `output/` with correct naming convention
- [ ] Summary section mirrors JD's job title and key themes
- [ ] Bullets use strong verbs + quantified results
- [ ] Golden Rules report was shown (passed N/20)
- [ ] Geographic adaptations applied (US: no photo, city+country only)

---

## Scenario 4: Convert CV to LaTeX (PDF Renderer)

**Trigger phrase**: "Convert my latest CV to PDF" or "Generate LaTeX for my CV"

**Prerequisite**: Scenario 3 completed — a markdown CV exists in `output/`

**Expected flow**:
1. Orchestrator routes to `pdf-renderer` agent
2. PDF Renderer lists available markdown CVs in `output/`
3. User selects one (or it auto-selects the most recent)
4. PDF Renderer asks which template: base, tecnico, or ejecutivo
5. PDF Renderer reads the markdown CV and converts to LaTeX
6. Output saved as `.tex` file in `output/` alongside the `.md`
7. PDF Renderer provides Overleaf instructions:
   - How to push the .tex to Overleaf
   - How to compile
   - ATS compatibility notes

**Verify**:
- [ ] `.tex` file exists in `output/` with correct naming
- [ ] LaTeX compiles without errors (if pdflatex is available locally, test with `pdflatex output/file.tex`)
- [ ] Template structure matches the chosen template (base/tecnico/ejecutivo)
- [ ] Content matches the source markdown CV
- [ ] Overleaf instructions are provided

---

## Scenario 5: Profile Completeness Audit (Cataloger)

**Trigger phrase**: "What's missing from my profile?" or "Audit my milestones"

**Expected flow**:
1. Orchestrator routes to `cataloger` agent
2. Cataloger runs `build-index.sh` to regenerate index
3. Cataloger runs `validate-hitos.sh` and reports any validation issues
4. Cataloger checks for duplicates
5. Cataloger applies currency model (flags stale skills)
6. **Completeness audit activates**:
   - Timeline gaps identified (>6 months unexplained)
   - Category coverage checked (professional, academic, training, project, etc.)
   - Content quality gaps (milestones without quantified achievements, missing tecnologias)
   - Strategic suggestions (missing certifications, skill gaps for sector)
7. Full audit report presented with recommended next steps

**Verify**:
- [ ] Index was regenerated
- [ ] Validation ran and results were reported
- [ ] Timeline gaps were identified with specific date ranges
- [ ] Category coverage table shown with counts per type
- [ ] Content quality issues flagged specific milestones
- [ ] Recommended next steps reference appropriate agents (e.g., "Run Interviewer to fill gap")
- [ ] Final summary line matches expected format

---

## Scenario 6: Onboarding Flow (New User)

**Setup**: Remove or empty `config/profile.yaml` (or start from `profile.yaml.template`)

**Trigger**: Start a new Claude Code session with an empty profile

**Expected flow**:
1. Session Initialization Protocol detects empty `profile.yaml` → state = `ONBOARDING`
2. Orchestrator greets: "Hi! It looks like this is your first time here..."
3. Orchestrator delegates to `interviewer` in onboarding mode
4. Interviewer collects: name, contact info, professional context, industry
5. `config/profile.yaml` is populated with canonical nested schema (identity, contact, professional, preferences)
6. Interviewer transitions to capturing first 1-2 milestones
7. Session ends with populated profile + at least 1 milestone

**Verify**:
- [ ] Empty profile triggers onboarding greeting (not normal greeting)
- [ ] `config/profile.yaml` follows the canonical schema from `profile-schema.md`
- [ ] Fields include `identity.nombre_completo`, `professional.seniority`, `preferences.idioma_principal`
- [ ] At least 1 milestone created in `data/hitos/`
- [ ] `data/index.md` updated after milestone creation

---

## Scenario 7: Reflection Session (Interviewer)

**Trigger phrase**: "Let's catch up" or "Ponte al día conmigo"

**Prerequisite**: Profile has milestones with `fecha_fin: present` older than 6 months

**Expected flow**:
1. Orchestrator reads `data/index.md` for context
2. Orchestrator delegates to `interviewer` in reflection mode
3. Interviewer identifies active milestones (fecha_fin = present)
4. For each active milestone, interviewer asks targeted questions:
   - New responsibilities or scope changes?
   - Recent achievements worth adding?
   - Has the role ended?
5. Updated milestones are saved with new content appended
6. Any new milestones discovered are created as separate files
7. Session summary presented with what changed

**Verify**:
- [ ] Routing correctly identifies "let's catch up" as reflection mode
- [ ] Active milestones are reviewed (not all milestones)
- [ ] Existing milestones are updated in place (not duplicated)
- [ ] New milestones get their own files
- [ ] `data/index.md` updated to reflect changes
- [ ] Session summary lists all modifications made

---

## Scenario 8: Profile Health Score (Cataloger)

**Trigger phrase**: "How's my profile?" or "¿Cómo está mi perfil?"

**Expected flow**:
1. Orchestrator routes to `cataloger` agent
2. Cataloger evaluates profile across multiple dimensions:
   - Timeline coverage (gaps)
   - Category diversity (tipos represented)
   - Content quality (quantified achievements, technologies listed)
   - Freshness (recency of updates)
   - Metadata completeness (frontmatter fields filled)
3. Cataloger computes a score 0-100 per dimension and overall
4. Results saved to `data/health.json`
5. Report presented with top 3 weakest dimensions and actionable recommendations

**Verify**:
- [ ] `data/health.json` is created/updated with valid JSON
- [ ] Health score is 0-100 overall
- [ ] Individual dimension scores are present
- [ ] Top weak dimensions are highlighted with specific recommendations
- [ ] Recommendations reference appropriate agents (e.g., "Use Interviewer to fill gap X")

---

## Scenario 9: Market Research (Researcher)

**Trigger phrase**: "Search for Senior Backend roles in fintech in Europe"

**Expected flow**:
1. Orchestrator routes to `researcher` agent
2. Researcher clarifies search parameters if needed (seniority, sector, geography)
3. Researcher analyzes market trends for the specified role
4. Report includes:
   - Typical requirements and qualifications
   - Key technologies and skills in demand
   - Salary range indicators (if available)
   - How user's profile compares to market requirements
5. Researcher suggests profile improvements based on findings

**Verify**:
- [ ] Routing correctly identifies market research requests
- [ ] Research parameters are confirmed with user
- [ ] Report covers requirements, technologies, and market context
- [ ] Comparison against user's existing milestones is provided
- [ ] Suggestions are actionable and reference specific profile improvements

---

## Scenario 10: Consensus Protocol (CV Generation)

**Trigger phrase**: "Generate a CV for a PM role at a startup"

**Expected flow**:
1. Orchestrator recognizes this triggers Consensus Protocol (Rule C-1)
2. **Before delegating**, orchestrator presents action plan:
   ```
   To do this I will:
   (1) Use cv-builder
   (2) Starting from [N active milestones]
   (3) Applying [constraints]
   (4) Output: output/pm-cv_YYYY-MM.md
   
   Shall I proceed? [yes / no / change something]
   ```
3. User confirms (or requests changes)
4. Only after confirmation: orchestrator announces delegation (Rule C-2)
5. CV Builder generates the CV
6. After result: orchestrator provides synthesis (Rule C-3):
   - One-paragraph summary
   - Assumptions/gaps noted
   - Asks "Does this look right?"

**Verify**:
- [ ] Action plan is shown BEFORE any subagent runs
- [ ] Plan includes all 4 elements (subagent, inputs, constraints, output)
- [ ] User confirmation is required before proceeding
- [ ] "Change something" re-presents the plan after collecting changes
- [ ] Delegation announcement shown: "Delegating to cv-builder because..."
- [ ] Post-delegation synthesis includes summary + assumptions + follow-up question

---

## Scenario 11: Proactive Suggestions

**Setup**: Ensure test data triggers at least one condition:
- A milestone with `fecha_fin: present` and `fecha_inicio` > 12 months ago (outdated role)
- A gap > 6 months between consecutive milestones (unexplained gap)
- A milestone with low content quality (missing metrics) + user requests CV generation

**Test A — Outdated Role**:
1. During normal conversation, orchestrator detects active role > 12 months old
2. Suggests: "I see you've been at [role] for over a year — has anything changed?"
3. If user declines, suggestion is NOT raised again this session

**Test B — Unexplained Gap**:
1. Orchestrator detects > 6 month gap with no milestone covering it
2. Suggests: "I notice a gap between [date A] and [date B]..."
3. If user declines, suggestion is NOT raised again this session

**Test C — Low Quality Before Generation**:
1. User requests CV generation
2. Orchestrator detects milestone with low content quality
3. **Before proceeding to Consensus Protocol**, asks about improving it
4. User can choose "improve now" or "generate anyway"

**Verify**:
- [ ] Maximum one proactive suggestion per turn
- [ ] Suggestions are phrased as questions, not instructions
- [ ] Declined suggestions are not repeated in the same session
- [ ] Low-quality warning fires before CV/PDF generation (blocking)
- [ ] Suggestions correctly identify the specific milestone/gap

---

## Quick Smoke Test

For a fast validation that the system is wired correctly, run these in order:

1. Ask: "What is an ATS?" — should get a direct answer from the orchestrator (no subagent)
2. Ask: "I got my AWS certification in 2024" — should route to Interviewer
3. Ask: "Let's catch up" — should route to Interviewer (reflection mode)
4. Ask: "Generate a general CV" — should trigger Consensus Protocol, then route to CV Builder
5. Ask: "Audit my milestones" — should route to Cataloger
6. Ask: "How's my profile?" — should route to Cataloger (health score)
7. Ask: "Convert my CV to LaTeX" — should route to PDF Renderer
8. Ask: "Search for DevOps roles in the US" — should route to Researcher

If all 8 route correctly, the orchestrator's routing table is working.
