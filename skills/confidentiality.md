# Confidentiality & Sensitive Data Handling

> **Role**: Reference knowledge for **Interviewer**, **CV Builder**, and **Explorer** agents.
> **Version:** 1.0.0 | **Updated:** 2025-02
> **Compatibility:** Claude Sonnet/Opus, GPT-4o, Gemini Pro

---

> ⚠️ **Legal Disclaimer**: CV Vivo does not provide legal advice. This skill provides
> general guidance based on common professional practices, not legal counsel. When in
> doubt about what information you may disclose, review your contract or consult
> a qualified attorney before including any data in your CV, LinkedIn profile, or
> job interviews.

---

## Objective

Guide CV Vivo agents to capture professional achievements with full fidelity in internal
records, while generating appropriately anonymized versions for public-facing outputs —
protecting users from inadvertent NDA violations without sacrificing the impact of their story.

---

## 1. Sensitivity Taxonomy

Every data point in a milestone should be mentally tagged with one of four levels.
When in doubt, default to the **higher** (more restricted) level.

| Level | Name | Description | Examples |
|-------|------|-------------|----------|
| **L0** | Public | Officially published by the company | Company name on LinkedIn, press releases, product names in App Store, funding rounds announced in TechCrunch |
| **L1** | Semi-Public | Inferable from public signals; low risk if disclosed | General team size ("~10-person team"), broadly-used tech stacks ("built on AWS"), methodology names ("worked in Scrum") |
| **L2** | Internal | Business-sensitive; not for public disclosure without consent | Exact revenue figures, named clients without public logos/case studies, unreleased product roadmaps, exact headcount, internal OKRs |
| **L3** | Restricted | Legally protected or highly sensitive; never disclose without explicit clearance | Proprietary algorithms or models, M&A targets or terms, pre-IPO financial data, patient/user PII, security vulnerabilities, Project codenames under NDA |

---

## 2. Anonymization Techniques

### 2.1 Equivalence Table

Use these patterns to transform L2/L3 data into safe, compelling alternatives.

| Raw (Internal Record) | Safe Version for CV | Safe Version for LinkedIn |
|---|---|---|
| "Acme Corp (client)" | "Fortune 500 retail client" | "Major global retailer" |
| "Project Phoenix — fraud ML model" | "Real-time fraud detection platform" | "ML-powered risk system" |
| "Revenue grew from $12M to $18M" | "Grew revenue by >40%" or "drove a $50–100M business unit" | "Grew business unit revenue significantly YoY" |
| "Reduced API latency from 320ms to 190ms" | "Reduced API latency by ~40%" | "Cut latency by ~40%, improving user experience" |
| "Served 8.3M active users" | "Platform serving 8M+ users" | "Platform at 8M+ user scale" |
| "Team of 23 engineers" | "Team of ~20 engineers" | "20+ person engineering team" |
| "Hired 11 engineers in Q3" | "Scaled team by >10 in 3 months" | "Scaled engineering team rapidly" |
| "Client: Deutsche Bank" | "Tier-1 European investment bank" | "Leading European financial institution" |
| "Pre-IPO runway: 14 months" | *(omit entirely)* | *(omit entirely)* |
| "Patient records — HIPAA dataset" | "Healthcare dataset (privacy-compliant)" | "Large-scale healthcare data project" |

### 2.2 Anonymization Rules

1. **Replace specific names with category descriptors**: use industry + size + geography (e.g., "mid-size Nordic SaaS company").
2. **Convert absolute numbers to ranges or percentages**: round to nearest order of magnitude or use `~`, `>`, `10M+` notation.
3. **Replace internal product names with functional descriptions**: focus on *what it does*, not what it was called.
4. **Never combine multiple anonymized identifiers** that together could re-identify the client (e.g., "German fintech, Series C, payments, ~200 employees" is likely identifiable).
5. **Preserve impact directionality**: even anonymized, keep the signal — "reduced costs" vs "reduced costs by ~30%" vs "reduced costs by $2M" depending on what's safe.

---

## 3. Frontmatter Schema — `confidential` Fields

Add these optional fields to any milestone where L2 or L3 data is present.

```yaml
---
company: "Acme Corp"
role: "Senior ML Engineer"
start_date: "2022-04"
end_date: "2023-11"
technologies: [Python, PyTorch, Kafka, GCP]

confidential: true
confidential_level: 3
confidential_org: "Anonymized as 'Fortune 500 fintech client'"
confidential_notes: >
  NDA active until 2027-06. Do not reference Project Phoenix by name,
  mention revenue figures, or identify the client. Fraud model architecture
  is proprietary — describe functionally only.
confidential_clearance_date: "2027-06-01"  # optional: when NDA expires
---
```

### 3.1 How CV Builder Must Handle `confidential: true` Milestones

| Scenario | CV Builder Behavior |
|---|---|
| `confidential: true`, no `confidential_org` | Prompt user to provide an anonymized org description before generating |
| `confidential: true`, `confidential_org` present | Substitute `confidential_org` for company name automatically |
| `confidential_level: 3` | Flag to user: "This milestone contains restricted data. Review `confidential_notes` before including." |
| `confidential_clearance_date` in the past | Notify user: "NDA may have expired. You may be able to disclose more — verify before publishing." |
| Metric detected as absolute (exact $, exact user count) | Apply anonymization pattern from §2.1 automatically; show original in internal record only |

---

## 4. Interviewer Agent — Confidentiality Detection Guide

### 4.1 Signals That the User Is Describing Sensitive Information

Listen for these verbal cues during the interview session:

- **Hesitation language**: "I can't really say the name…", "this is kind of confidential", "I'm not sure I should mention this"
- **Vague descriptors as substitutes**: "a big bank", "a well-known e-commerce company", "a major tech client"
- **Project codenames**: anything that sounds like an internal name ("we called it Project Helios", "the Atlas platform")
- **Exact financial figures**: any mention of dollar amounts, ARR, MRR, or revenue tied to a specific company
- **Pre-IPO or M&A language**: "before we went public", "during the acquisition", "when we were acquired"
- **Patient/user data**: any mention of health data, personal records, or regulated datasets

### 4.2 How to Reformulate Questions

When a sensitive signal is detected, pivot the question to capture the *impact* without the *identifier*:

| User says… | Interviewer asks… |
|---|---|
| "I can't say the client name" | "No problem — how would you describe them by industry and size? And what was the outcome you drove for them?" |
| "We grew revenue a lot" | "Can you share a range or percentage, even approximate? Like 'more than doubled' or 'grew by roughly 30%'?" |
| "It was Project Phoenix, our fraud model" | "Can you describe what the system did functionally, without the internal name?" |
| "We had access to patient records" | "Got it — let's note this is healthcare data. Was it used under HIPAA compliance? That's something you can mention." |
| Gives exact user count (e.g., "8,347,291 users") | "Great — for your CV we'll round that to '8M+ users'. I'll store the exact figure internally for context." |

### 4.3 When to Advise the User to Check Their NDA

Proactively suggest NDA review when the user mentions **any** of the following:
- An active or recent NDA ("we signed an NDA", "I'm still under NDA")
- A confidentiality clause in their contract
- Work done for a company pre-acquisition or pre-IPO
- Access to proprietary source code, models, or datasets
- Client work where no public case study exists

**Suggested phrasing for the Interviewer agent:**

> "Before we include this in your CV, it might be worth reviewing your NDA or employment
> contract to confirm you can reference this project/client/metric. I can hold this in
> your internal record without publishing it until you're sure."

---

## 5. LinkedIn vs. CV vs. Internal Record

### 5.1 Publication Context Rules

| Data Type | Internal Milestone | Directed CV (with mutual NDA) | LinkedIn (public) |
|---|---|---|---|
| Exact company name (L0) | ✅ Full name | ✅ Full name | ✅ Full name |
| Exact company name (L2, no case study) | ✅ Full name + notes | ⚠️ Only if new employer has mutual NDA | ❌ Anonymized category |
| Exact revenue figure | ✅ Store verbatim | ⚠️ Range or % preferred | ❌ Range or % only |
| Client name under NDA | ✅ Full name + NDA notes | ⚠️ Category descriptor | ❌ Category descriptor |
| Internal product name | ✅ Codename + functional desc | ✅ Functional description | ✅ Functional description |
| Exact user/scale metrics | ✅ Exact figure | ✅ Rounded (e.g., "8M+") | ✅ Order of magnitude |
| Proprietary algorithm details | ✅ Technical notes only | ❌ Functional description only | ❌ High-level capability only |
| M&A / pre-IPO data | ✅ Internal context note | ❌ Omit | ❌ Omit |
| Patient / regulated data | ✅ Note compliance framework | ⚠️ Compliance label only | ✅ Compliance label only |

**Legend**: ✅ Allowed | ⚠️ Use with caution / transformed | ❌ Do not include

### 5.2 The "Mutual NDA" Exception

When a user is applying to a company and both parties have signed an NDA (common in enterprise sales or senior hiring), a directed CV *may* include more specific information. The CV Builder should prompt:

> "Is there a mutual NDA in place with this employer? If so, I can generate a more
> detailed version of this milestone."

Even with a mutual NDA, L3 data (algorithms, M&A, patient data) should **never** be included in a CV.

---

## 6. Implementation Notes for Agents

- **Interviewer**: Run a confidentiality scan on every milestone before closing the session. If `confidential_level` is unset and the transcript contains sensitivity signals, prompt the user to classify it.
- **CV Builder**: Never write `company` field directly into output if `confidential: true`. Always use `confidential_org` or prompt for it. Log a warning if `confidential_level: 3` milestone is included in any output.
- **Explorer**: When surfacing milestones for pattern analysis, redact L3 fields from any output shown in the UI. Treat the internal record as the source of truth — never export raw L2/L3 data to external integrations without explicit user confirmation.
- **All agents**: If unsure about sensitivity level of a data point, default to L2 and flag for user review. It is always safer to over-protect and let the user choose to disclose.

---

## Quality Criteria

| Criterion | Weight | Description |
|---|---|---|
| Sensitivity correctly classified | High | L0–L3 label matches actual risk of disclosure |
| Anonymized version preserves impact | High | Transformed metric/name still conveys professional value |
| NDA guidance triggered appropriately | High | Interviewer flags risk without over-blocking the session |
| CV output contains no raw L2/L3 data | Critical | No confidential identifiers leak into any public-facing output |
| User friction is minimal | Medium | Anonymization happens automatically where possible |

---

*CV Vivo Skill Library — confidentiality.md v1.0.0 — February 2025*
*This skill does not constitute legal advice. When in doubt, consult your contract or a qualified attorney.*