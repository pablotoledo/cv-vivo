# LinkedIn Profile Best Practices

> **Role**: Reference knowledge for **LinkedIn Editor** agent.
> Read this file entirely before analyzing, proposing changes to, or editing a LinkedIn profile.

---

## 1. LinkedIn Data Structure (17 Sections)

| Section | Character Limit | Priority |
|---------|----------------|---------|
| **Headline** | 220 chars | 🔴 Critical |
| **About (Summary)** | 2,600 chars | 🔴 Critical |
| **Experience** | 2,000 chars/entry | 🔴 Critical |
| **Education** | 1,000 chars/entry | 🟡 High |
| **Skills** | Max 50, 3 pinned | 🔴 Critical |
| **Featured** | Variable | 🟡 High |
| **Certifications** | Unlimited entries | 🟡 High |
| **Recommendations** | Unlimited | 🟢 Medium |
| **Projects** | 2,000 chars/entry | 🟢 Medium |
| **Publications** | 2,000 chars/entry | 🟢 Medium |
| **Courses** | Unlimited | 🟢 Medium |
| **Honors & Awards** | Unlimited | 🟢 Medium |
| **Languages** | Unlimited | 🟢 Medium |
| **Volunteer Experience** | 2,000 chars/entry | 🔵 Low |
| **Organizations** | Unlimited | 🔵 Low |
| **Patents** | Unlimited | 🔵 Low |
| **Open to Work / Hiring** | Banner | 🟡 High |

---

## 2. Section-by-Section Best Practices

### 2.1 Headline (220 chars)

**Formula**: `[Current Title] | [Specialization] | [Value Proposition]`

Examples:
- ✅ `Senior Backend Engineer | Distributed Systems & Cloud | Building reliable platforms at scale`
- ✅ `Engineering Director | Fintech & Payments | Leading 50+ engineers from seed to Series B`
- ❌ `Software Developer at ACME Corp` (no differentiation, wasted space)
- ❌ `Looking for new opportunities` (signals desperation, no value)

**Rules**:
- Include keywords recruiters search for (exact job titles)
- Avoid: generic terms ("professional", "expert"), emojis overuse, vague claims
- Update immediately when role changes — headline is the most indexed field

### 2.2 About / Summary (2,600 chars)

**Structure** (use all 2,600 chars):
```
[Hook — 1-2 sentences that grab attention]

[Trayectory — 2-3 sentences of career narrative]

[Core skills & what you're known for — 3-5 areas]

[What you're looking for / What you offer — 1-2 sentences]

[CTA — invite to connect, message, or review work]
```

**Rules**:
- Write in **first person** (LinkedIn tone is more personal than CV)
- No wall of text — use line breaks liberally
- Front-load keywords in the first 300 chars (visible without "See more" click)
- Include 5-8 relevant keywords naturally (not keyword stuffing)
- End with a specific CTA

### 2.3 Experience

**Format per entry**:
```
[Job Title] — [Company Name]
[Dates] | [Location]

[2-3 sentence company context if not well-known]

• [Achievement with quantified impact]
• [Achievement with quantified impact]
• [Achievement with quantified impact]
```

**Rules**:
- 3-5 bullets per role (same as CV)
- Bullets start with strong verbs
- More conversational tone than CV is acceptable — but still impact-focused
- Include company context if not a household name (size, sector, what they do)
- Add media: screenshots, links, presentations to strengthen entries

### 2.4 Skills (Max 50, Top 3 Pinned)

**Selection rules**:
1. Add skills that appear in job descriptions for your target roles
2. Pin the 3 skills most central to your professional identity (they show prominently)
3. Remove skills you wouldn't want to be tested on in an interview
4. Order unpinned skills: most relevant → least relevant (recruiters filter by skills)

**Skill endorsements**: Request endorsements only for skills you genuinely have. Mismatched endorsements signal inauthenticity.

### 2.5 Featured

What to feature (in priority order):
1. Portfolio / personal website
2. Case study or technical article demonstrating expertise
3. LinkedIn article you wrote that got engagement
4. An impressive project with visual demo
5. A talk recording from a conference

Avoid featuring: company press releases unless they quote you, generic news articles.

### 2.6 Certifications

Include:
- Valid or recently expired certifications (within 5 years for most)
- Issuer, issue date, expiry date (if applicable)
- Certification ID / verification link when available

---

## 3. LinkedIn vs CV: Key Differences

| Dimension | CV | LinkedIn |
|-----------|-----|---------|
| **Tone** | Formal, third-person implied | Conversational, first-person |
| **Length** | Strictly limited (1-2 pages) | Optimized for search; use character limits fully |
| **Audience** | ATS + hiring manager (focused) | Everyone: recruiters, peers, clients, press |
| **Updates** | Point-in-time snapshot | Living document, updated continuously |
| **Recommendations** | Not included | Social proof section |
| **Multimedia** | Never | Encouraged (videos, PDFs, links) |
| **SEO** | Not applicable | LinkedIn search algorithm (keyword-driven) |
| **About section** | 2-4 line summary | Full narrative story (use all 2,600 chars) |

---

## 4. LinkedIn ↔ Milestone Mapping

### Mapping CV Milestones to LinkedIn

| Milestone `tipo` | LinkedIn Section |
|-----------------|-----------------|
| `professional` | Experience |
| `academic` | Education |
| `training` (certification) | Certifications |
| `training` (course) | Courses or Certifications |
| `project` | Projects or Featured |
| `publication` (article/book) | Publications |
| `publication` (talk) | Featured (link to recording) |
| `award` | Honors & Awards |
| `volunteering` | Volunteer Experience |
| `board` | Experience (treated as a role) |
| `gap` | Do NOT sync to LinkedIn (omit) |
| `skill` | Skills section |

### Data LinkedIn Has That CVs Don't
- Recommendations (social proof from named professionals)
- Connections count (social signal)
- Profile views / search appearances (engagement data)
- Followers
- Posts and articles published
- Open to Work / Hiring frames

### Data CVs Have That LinkedIn Doesn't
- Precise metrics that feel too "salesy" for LinkedIn narrative
- Confidential project details
- Detailed methodology breakdowns

---

## 5. LinkedIn Search Algorithm (SEO)

LinkedIn's search ranks profiles by:
1. **Keyword match** in headline, about, experience, and skills
2. **Connection degree** (1st > 2nd > 3rd)
3. **Profile completeness** (All-Star status: photo, headline, about, 3 experiences, education, skills, 50+ connections)
4. **Activity** (recent posts, comments, reactions signal an active profile)
5. **Endorsements** for skills

**To rank for "Senior Backend Engineer" searches**:
- Include "Senior Backend Engineer" in headline
- Use it naturally in About and at least 2 Experience entries
- Add "Backend Engineering" as a pinned skill

---

## 6. LinkedIn Data Export (ZIP Format)

When the user provides a LinkedIn data export (Settings → Get a copy of your data):

Key CSV files in the ZIP:
| File | Content |
|------|---------|
| `Profile.csv` | Name, headline, summary, contact info |
| `Positions.csv` | Work experience entries |
| `Education.csv` | Education entries |
| `Skills.csv` | Skills list |
| `Certifications.csv` | Certifications |
| `Recommendations_Received.csv` | Received recommendations text |
| `Projects.csv` | Projects |
| `Publications.csv` | Publications |
| `Honors.csv` | Awards |
| `Languages.csv` | Languages |

**Processing order**: Profile → Positions → Education → Skills → Certifications → rest

---

## 7. ASIS/TO-BE/EDIT Workflow Rules

### ASIS (Analysis)
- Always snapshot before anything else: save to `linkedin/current-snapshot.md`
- Compare snapshot against best practices in §2
- Compare snapshot against `data/hitos/` with `linkedin_sync: true`
- Output a prioritized gap report: 🔴 High / 🟡 Medium / 🔵 Low impact

### TO-BE (Proposal)
- Propose changes in `linkedin/proposed-changes.md`
- For each section: show `[CURRENT]` → `[PROPOSED]` with justification
- Never propose changes the user hasn't approved

### EDIT (Apply)
- Read `linkedin/proposed-changes.md` for approved changes only
- Apply one section at a time via Playwright
- Confirm before each individual change: "About to change your Headline to: [X]. Confirm?"
- Log every change to `linkedin/changelog.md` with timestamp
- Take final snapshot after all edits to verify

---

## 8. Known LinkedIn DOM Patterns (for Playwright)

> ⚠️ LinkedIn frequently changes its DOM. These selectors are reference points, not guaranteed to work.

| Action | Approach |
|--------|---------|
| Edit Headline | Click pencil icon next to headline → find input field |
| Edit About | Click "Add/Edit" in About section → textarea |
| Edit Experience | Click pencil icon on specific experience entry |
| Add Skill | Skills section → "Add skill" button |
| Edit Featured | Featured section → "+" or pencil |

**Resilience strategy**: Use text-based selectors (button text, ARIA labels) over CSS class selectors when possible. LinkedIn's class names are obfuscated and change frequently.

**Rate limiting**: Maximum 5-6 section edits per session. Wait 2-3 seconds between actions.
