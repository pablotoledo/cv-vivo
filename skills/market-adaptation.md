# Market Adaptation

> **Role**: Reference knowledge for **CV Builder** agent.  
> Read this file when generating CVs for specific markets, sectors, or role types.  
> **Version:** 2.0.0 | **Updated:** 2025-02

---

## 1. Keyword Mirroring for Specific Job Descriptions

When a user provides a job description, follow this 6-step process:

1. **Extract** — Identify all keywords: job title, required skills (hard + soft), tools/technologies, certifications, and action verbs used by the employer.
2. **Classify** — Sort into: (a) must-have qualifiers, (b) preferred qualifiers, (c) culture/values language.
3. **Audit** — Map each keyword against the candidate's actual experience.
4. **Inject** — Embed verified keywords naturally into bullets, summary, and skills section. Never fabricate experience.
5. **Title-match** — Mirror the exact job title in the summary line (e.g., "Senior Product Manager" not "product person"). Jobscan data shows title-matching increases interview callbacks by 10.6×.
6. **Density-check** — Core keywords should appear 2–3× across the document. Avoid keyword stuffing; modern ATS (Greenhouse, iCIMS) use semantic matching and flag manipulation.

**ATS Parsing Rules (applies globally):**
- No tables, text boxes, columns, or graphics containing text — they break parsing on Taleo, Workday, and SuccessFactors.
- Use standard section headers: `Work Experience`, `Education`, `Skills`, `Certifications` — not creative labels.
- Date format: `MM/YYYY` or `Month YYYY` — Workday is strict on date formats.
- File format: PDF preferred for modern ATS (Greenhouse, Lever); .docx safer for legacy Taleo.

---

## 2. CV Type Variations

### 2.1 Technical / Engineering

| Dimension | Value |
|---|---|
| **Length** | 1 page (0–5 yrs exp); 2 pages (5+ yrs) |
| **Section order** | Summary → Skills/Tech Stack → Work Experience → Projects → Education |
| **Section #1 priority** | Skills/Tech Stack (language, frameworks, cloud, tools) |
| **Metrics that impress** | "Reduced latency by 40%", "99.98% uptime SLA", "Migrated 3M records with zero downtime", "Reduced CI/CD build time from 18m → 4m" |
| **Links expected** | GitHub (mandatory), LinkedIn, personal site/portfolio |
| **Tone** | Precise, technical, action-verb-driven. "Architected", "Implemented", "Optimized", "Automated" |
| **NEVER include** | Hobbies, photo, objective statements, references, GPA (unless < 2 yrs exp) |
| **ATS system likely** | Greenhouse (tech startups), Workday (big tech), Lever (scale-ups) |

### 2.2 Executive / C-Level

| Dimension | Value |
|---|---|
| **Length** | 2 pages strictly; 3 only for board bios |
| **Section order** | Executive Summary (4–5 lines) → Core Competencies → Career Highlights → Work Experience → Education |
| **Section #1 priority** | Executive Summary — must answer: what P&L owned, what transformation led, what scale |
| **Metrics that impress** | "Led $120M ARR business", "Managed 2,400-person org across 14 countries", "Delivered 3-year digital transformation reducing OpEx by $18M" |
| **Links expected** | LinkedIn (fully built out), board memberships |
| **Tone** | Strategic, visionary. "Spearheaded", "Transformed", "Scaled", "Orchestrated" |
| **NEVER include** | Detailed task lists, references to "assisting" or "supporting", skills ratings/bars |
| **ATS system likely** | Executive searches often bypass ATS; but Workday/SuccessFactors used at Fortune 500 |

### 2.3 Academic / Research

| Dimension | Value |
|---|---|
| **Length** | 3–10+ pages (full CV format, not resume) |
| **Section order** | Education → Publications → Research Experience → Teaching → Grants/Awards → Presentations → Work Experience |
| **Section #1 priority** | Education (institution, degree, advisor name, dissertation title) |
| **Metrics that impress** | H-index, citation count, IF of journals, grant amounts ("PI on €450K ERC grant"), student mentorship numbers |
| **Links expected** | ORCID (mandatory), Google Scholar, ResearchGate, institutional page |
| **Tone** | Formal, third-person optional. Passive voice acceptable. |
| **NEVER include** | Skills bars, "objective" statements; keep design minimal (plain LaTeX/Word) |
| **ATS system likely** | Usually bypassed; applications go directly to department committees |

### 2.4 Consulting

| Dimension | Value |
|---|---|
| **Length** | 1 page strictly (MBB rule: 1 page, no exceptions); 2 pages for industry hire at Big 4 |
| **Section order** | Education (top if target school) → Experience → Skills/Certifications |
| **Section #1 priority** | Education if Ivy/target school; Work Experience if experienced hire |
| **Metrics that impress** | "Delivered $2.3M cost reduction for F500 client", "Led 4-person team across 3-month engagement", "Identified 12% revenue leakage through process audit" |
| **Links expected** | LinkedIn only |
| **Tone** | Crisp, problem-action-impact bullets. "Analyzed", "Synthesized", "Recommended", "Facilitated" |
| **MBB vs Big 4 vs Boutique** | MBB: 1 page, brand names, GPA mandatory if <3 yrs exp, case-solving language. Big 4: 1–2 pages, certifications matter (CPA, CFA, CISA), methodology language (Agile, ITIL). Boutique: domain expertise over firm pedigree. |
| **NEVER include** | Photo, generic bullets ("responsible for"), buzzwords without substance |
| **ATS system likely** | Greenhouse (MBB tech-forward offices), Workday (Big 4 enterprise) |

### 2.5 Career Pivot

| Dimension | Value |
|---|---|
| **Length** | 1–2 pages |
| **Section order** | Strong Summary (bridge narrative) → Transferable Skills → Work Experience (reframed) → Education/Certifications (new field) |
| **Section #1 priority** | Summary — must explicitly bridge old field to new in 3 sentences |
| **Metrics that impress** | Any metrics from old field reframed in new-field language; new certifications/courses |
| **Links expected** | LinkedIn (updated headline), portfolio if applicable |
| **Tone** | Confident, forward-looking. Avoid "I'm transitioning from…" — frame as "Cross-functional background in X now applied to Y" |
| **NEVER include** | Irrelevant old-role details that signal you're stuck in the past |

### 2.6 Creative / Design

| Dimension | Value |
|---|---|
| **Length** | 1 page + portfolio link (portfolio does the heavy lifting) |
| **Section order** | Summary → Portfolio link (prominent) → Selected Work → Skills → Work Experience → Education |
| **Section #1 priority** | Portfolio URL — must be above the fold, clickable |
| **Metrics that impress** | "Redesigned checkout flow → 22% conversion uplift", "Built brand system used by 40M users", "Reduced user task completion time by 35%" |
| **Links expected** | Behance, Dribbble, personal site (mandatory), LinkedIn |
| **Tone** | Creative but professional. Brief, distinctive. |
| **NEVER include** | Skill percentage bars (subjective and ATS-hostile), dense text blocks |
| **ATS system likely** | Greenhouse, Lever (agencies/tech companies); portfolio review usually replaces ATS |

### 2.7 Sales / Business Development

| Dimension | Value |
|---|---|
| **Length** | 1–2 pages |
| **Section order** | Summary (quota attainment front-loaded) → Core Competencies → Work Experience → Education |
| **Section #1 priority** | Summary — lead with biggest quota achievement: "AE consistently at 130–160% quota, specializing in enterprise SaaS deals >$250K ACV" |
| **Metrics that impress** | "Closed $3.2M in new ARR in FY24 (147% of quota)", "Expanded key account from $80K → $420K ARR", "Built pipeline from $0 → $8M in 18 months" |
| **Links expected** | LinkedIn (with recommendations from buyers), personal site optional |
| **Tone** | Results-forward, numbers everywhere, energetic. "Prospected", "Closed", "Expanded", "Negotiated" |
| **NEVER include** | Vague bullets ("helped grow sales"), outputs without quota context |
| **ATS system likely** | Salesforce-integrated ATS common; Workday, Greenhouse |

---

## 3. Geographic Adaptations

### 3.1 Quick-Reference Table

| Country/Region | Doc name | Photo | Date of birth | Civil status | Nationality | Length | Paper | CV language | Cover letter | Key notes |
|---|---|---|---|---|---|---|---|---|---|---|
| **United States** | Resume | ❌ Never (EEO law) | ❌ Never | ❌ Never | ❌ Never | 1–2 pp | Letter (8.5×11") | English | Optional but expected for non-tech | ATS-heavy (Workday, Taleo, iCIMS, Greenhouse, Lever). Quantify everything. No functional formats. |
| **United Kingdom** | CV | ❌ Strongly discouraged | ❌ No | ❌ No | ❌ No | 2 pp max | A4 | British English | Expected (called "covering letter") | Personal statement (4–6 sentences) replaces US-style summary. List 10–15 yrs experience max. Reverse-chrono standard. |
| **Germany / DACH** | Lebenslauf | ✅ Required (passport-style, professional) | ✅ Required | ✅ Common | ✅ Yes | 2–3 pp | A4 | German (always); English if role specifies | Expected (Anschreiben) — formal, structured | Attach supporting docs (Zeugnisse = certificates/transcripts). Strict chronological gaps are scrutinized. Xing profile relevant. Education listed before experience. |
| **France** | CV | ✅ Common but optional | ✅ Common (year, not full date) | ✅ Optional | Optional | 1–2 pp | A4 | French; English for multinationals | Expected (lettre de motivation) | Bac type matters; grandes écoles pedigree highly weighted. Very design-conscious market. |
| **Spain** | Currículum Vitae | ✅ Still expected (~85% of roles, esp. traditional sectors) — trending ↓ in tech/startups | ❌ No longer standard (drop DNI, DOB, civil status) | ❌ Outdated | ❌ Outdated | 1–2 pp | A4 | Spanish for local firms; English for multinationals and tech | Expected for traditional sectors (carta de presentación); optional in tech | See expanded Spain section below (§3.2). |
| **LATAM (generic)** | Currículum Vitae / Hoja de Vida | ✅ Common | ✅ Common | ✅ Common (some countries) | ✅ Common | 2–3 pp | Letter or A4 | Spanish (Portuguese in Brazil) | Expected | Mexico: 2 pp, foto común. Brazil (Currículo): no foto req., concise 1–2 pp, Portuguese. Argentina: 2 pp, foto optional, titles and certifications highly valued. |
| **Japan** | Rirekisho (履歴書) | ✅ Mandatory (4×3 cm, white background, taken within 3 months) | ✅ Required + age | ✅ Required | ✅ Required | 1–2 pp standardized form | A4/B5 | Japanese; English for foreign firms | Expected (shogansho) | Rirekisho is a standardized form (buy at konbini or download). Handwritten still valued. Separate Shokumu-Keirekisho (職務経歴書) for detailed work history. |
| **China** | 个人简历 (gèrén jiǎnlì) | ✅ Required | ✅ Required | ✅ Common | ✅ Yes | 1–2 pp | A4 | Chinese; bilingual for multinationals | Common | GPA and academic pedigree (985/211 universities) heavily weighted. Include CET-4/6 scores for language. Family situation sometimes included. |
| **India** | Resume / Bio-Data | ✅ Common | ✅ Common | ✅ Common | ✅ Yes | 2–3 pp | A4 | English | Expected | Academic marks (% scores, CGPA) listed prominently. Caste/religion legally prohibited but "Bio-Data" format still used in some conservative sectors. LinkedIn profile increasingly essential. |
| **Nordics** (SE/NO/DK/FI) | CV | ✅ Common but not required | ❌ Usually omit | ❌ Omit | ❌ Usually omit | 1–2 pp | A4 | Local language or English (both common) | Usually expected | Flat culture reflected: downplay hierarchy, emphasize team/collaboration. Sweden: "personligt brev" expected. Finland: concise, factual tone. Denmark: creative CVs acceptable. |
| **Netherlands / Benelux** | CV | ✅ Common but optional | ❌ Usually omit | ❌ Omit | Optional | 1–2 pp | A4 | Dutch or English | Expected | Dutch market is direct — quantified impact valued. Belgium: French or Dutch depending on region (Brussels = bilingual). LinkedIn very heavily used by Dutch recruiters. |
| **Australia / NZ** | Resume | ❌ Not required | ❌ No | ❌ No | Include visa/work rights status | 2–3 pp | A4 | English | Expected | Must state work authorization (visa type/citizenship). Referee section at end (2 refs "available upon request" is fine). NZ: very similar to AU. |

### 3.2 Spain — Extended Detail

**Photo (2025–2026 status):**
- Still expected in roughly 85% of traditional job offers (banking, legal, admin, retail, public sector).
- Trend is shifting: tech companies, startups, multinationals operating in Spain increasingly do **not** expect a photo. Blind CVs ("currículum ciego") are actively promoted for diversity hiring.
- **Rule**: Include photo for traditional/Spanish-local employers; omit for tech, startups, and international companies.
- If included: formal headshot, neutral background, business attire, recent. Never a casual or cropped photo.

**Personal data (what to include vs. exclude):**
| Field | Include? | Notes |
|---|---|---|
| Full name | ✅ Yes | |
| City / Province | ✅ Yes | Full address not needed |
| Phone | ✅ Yes | Spanish mobile (+34 prefix if from abroad) |
| Email | ✅ Yes | Professional address |
| LinkedIn | ✅ Yes | Increasingly checked |
| Date of birth | ❌ No | Outdated practice; omit |
| DNI / NIE | ❌ No | Never on CV |
| Marital status | ❌ No | Obsolete |
| Nationality | ❌ No | Omit unless work permit is relevant |
| Portfolio / GitHub | ✅ If relevant | Creative/tech roles |

**Language of CV:**
- **Spanish** — default for all applications to Spanish companies, public sector, SMEs.
- **English** — use for multinationals, tech companies, international roles. Many Spanish tech companies (Cabify, Typeform, Factorial, Glovo) conduct hiring in English.
- **Bilingual CV** — not standard; submit one language per application.
- **Catalan / Basque / Galician** — relevant in their respective autonomous communities for public sector positions and strongly regional private employers (e.g., a Basque cooperative). For general private sector roles, Spanish is always safe.

**Format preferences:**
- **Length**: 1–2 pages. Junior (< 3 yrs): 1 page. Senior: 2 pages max.
- **Order**: Personal data → Professional profile (perfil profesional, 3–4 lines) → Work experience (reverse-chrono) → Education → Languages → Skills → Optional (certifications, volunteer work).
- **Europass**: Officially still exists but is widely considered outdated and overly bureaucratic. Only recommended for EU mobility programs, Erasmus applications, or explicitly requested by public institutions.
- **File format**: PDF strongly preferred (preserves layout). Many Spanish portals (InfoJobs, LinkedIn, Infojobs) accept both; send PDF directly.
- **Design**: Traditional sectors → classic, minimal, no color. Tech/creative → modern template acceptable.
- **ATS in Spain**: 78% of Spanish companies used ATS in 2025 (primarily Workday, SAP SuccessFactors, LinkedIn Recruiter, InfoJobs algorithms). Avoid tables and graphics.

**Cover letter (Carta de presentación):**
- Expected in traditional sectors (banking, consulting, legal, public admin).
- Optional in tech/startups (many Spanish tech job postings explicitly say "no cover letter required").
- Format: 3–4 paragraphs, formal Spanish, 250–350 words. Not the same as email body — attach as separate PDF.

**Multinational vs. Spanish local employer:**
| Dimension | Spanish local company | Multinational in Spain |
|---|---|---|
| Photo | ✅ Usually expected | ❌ Usually not expected |
| Language | Spanish | English or Spanish (check job ad) |
| Tone | Warm, personal ("me apasiona el sector…") | Achievement-oriented, metric-driven |
| Cover letter | Expected | Optional |
| Format | 1–2 pp, traditional | 1–2 pp, ATS-optimized |
| Pedigree weight | University brand matters (Complutense, UPM, ICADE) | International school/MBA weighted |

---

## 4. Startup vs. Corporation

### 4.1 What They Value

| Dimension | Startup / Scale-up | Corporation / Enterprise |
|---|---|---|
| **Core value** | Ownership, velocity, adaptability | Process, scale, governance, reliability |
| **Bullet emphasis** | Built from scratch, shipped fast, wore many hats | Managed at scale, led cross-functional teams, delivered within governance |
| **Company context** | Name-drop investors, growth stage, user numbers | Division size, P&L ownership, headcount managed |
| **Risk tolerance** | High — show you've shipped imperfect things and iterated | Low — show you reduced risk, ensured compliance, delivered on plan |
| **Format preference** | Clean, modern, 1 page | Professional, conservative, 1–2 pages |
| **Projects section** | Expected (side projects, OSS, hackathons) | Rare; focus on formal experience only |

### 4.2 Startup Keywords (use 6–10 of these)

`0-to-1` · `wore many hats` · `zero-to-one` · `bootstrapped` · `MVP` · `iterate` · `growth hacking` · `scrappy` · `full-stack` · `ownership` · `shipped` · `launched` · `built from scratch` · `early-stage` · `product-market fit` · `Series A/B` · `runway` · `lean` · `high-growth` · `self-starter` · `ambiguity` · `fast-paced` · `founding team` · `individual contributor` · `10x`

### 4.3 Corporate / Enterprise Keywords (use 6–10 of these)

`at scale` · `enterprise` · `governance` · `stakeholder management` · `compliance` · `cross-functional` · `P&L` · `digital transformation` · `change management` · `operating model` · `program management` · `enterprise architecture` · `Center of Excellence` · `risk management` · `KPIs` · `OKRs` · `Six Sigma` · `regulatory` · `audit` · `succession planning` · `workforce planning` · `executive sponsorship` · `ROI` · `TCO`

### 4.4 Metrics That Impress

| Type | Startup example | Corporate example |
|---|---|---|
| Revenue | "Grew ARR from $0 → $2.4M in 18 months" | "Managed $85M P&L across 3 product lines" |
| Team | "First hire; scaled engineering team to 12" | "Led 340-person global engineering org" |
| Efficiency | "Cut infra costs 60% by migrating to serverless" | "Reduced OpEx by $4.2M through process re-engineering" |
| Growth | "Increased DAU 300% in 6 months" | "Delivered 14% YoY revenue growth across EU region" |
| Delivery | "Shipped 3 major features per sprint" | "Delivered $120M ERP migration on time and 8% under budget" |
| Customer | "Grew from 0 → 50K paying users" | "Maintained 97% enterprise customer retention across 200+ accounts" |

### 4.5 ATS Systems by Company Type

| Company type | Common ATS | CV formatting tips |
|---|---|---|
| Early-stage startup (< 50 ppl) | No ATS / Google Forms / Notion | Design can be creative; humans read it first |
| Growth startup / Scale-up | **Lever**, **Greenhouse**, Ashby | Clean PDF, skills section prominent, GitHub/LinkedIn links work |
| Mid-market tech | **Greenhouse**, **Lever**, Ashby | ATS-strict: no tables, standard headers, keyword-dense |
| Large enterprise / Fortune 500 | **Workday**, **Taleo (Oracle)**, **SAP SuccessFactors**, iCIMS | Most restrictive: plain text preferred, .docx safe fallback, exact date formats (MM/YYYY), avoid any special characters |
| Public sector / Government | Often custom or legacy systems | Ultra-conservative format; sometimes plaintext submission |

---

## 5. Industry / Sector Variations

| Sector | Typical length | Tone | Priority sections | Key keywords | Quirks |
|---|---|---|---|---|---|
| **Tech / Software** (startups) | 1 pp | Precise, results-driven | Skills/stack, Work Exp, Projects | CI/CD, Agile, REST API, microservices, cloud (AWS/GCP/Azure), TypeScript, Python, React, LLM, ML | GitHub mandatory. Side projects count. Certifications optional but valued (AWS, GCP). |
| **Tech / Software** (Big Tech / FAANG) | 1–2 pp | Impact-quantified | Summary, Work Exp, Education | System design, distributed systems, scale, latency, SLA, LeetCode-tier skills (for eng) | Brand-name employers & schools carry weight. Every bullet needs a metric. |
| **Finance / Investment Banking** | 1 pp (IB strict) | Formal, metrics-heavy | Education, Work Exp | DCF, LBO, financial modeling, M&A, capital markets, GAAP/IFRS, Bloomberg, FactSet, due diligence, deal flow | GPA and target school are gatekeepers at IB. Certifications (CFA, CPA) listed right after degree. Deal league tables relevant for senior candidates. |
| **Fintech** | 1–2 pp | Hybrid tech + finance | Skills, Work Exp, Products shipped | PSD2, Open Banking, KYC/AML, Stripe, Plaid, regulatory compliance, API, SaaS, product-led growth | Bridge between tech and finance; show both worlds. |
| **Consulting (MBB)** | 1 pp strictly | Crisp, impact-oriented | Education (top), Experience | Problem-solving, hypothesis-driven, client management, MECE, structured analysis, frameworks | 1 page, no photo (in English-speaking offices), prestige school / brand employer logic. |
| **Consulting (Big 4)** | 1–2 pp | Professional, methodology-fluent | Work Exp, Certifications | Agile, ITIL, SAP, Oracle, ERP, audit, assurance, advisory, CPA, CISA, project management, change management | Certifications prominent. Industry specialization matters (FS, healthcare, public sector). |
| **Pharma / Healthcare** | 2–3 pp | Formal, regulatory-aware | Education, Research/Clinical, Certifications | GCP, FDA, EMA, ICH, clinical trials, pharmacovigilance, regulatory affairs, IND/NDA, SOPs, Phase I/II/III | Regulatory body knowledge (FDA vs EMA vs MHRA) must be explicit. Publications count. |
| **Public Sector / Government** | 2–4 pp | Formal, comprehensive | Work Exp, Education, Certifications | Policy, legislation, stakeholder engagement, public procurement, budget management, EU funds, GDPR | Europass acceptable (EU). In Spain: oposiciones (civil service exams) require a specific standard format. Never omit dates or titles. |
| **Legal** | 1–2 pp | Formal, credential-forward | Education (bar admission, LLM), Work Exp | Bar admission, jurisdictions, litigation, M&A, contract drafting, due diligence, regulatory, IP, arbitration | Bar admission status must appear at the top. Law school ranking matters. List publications and bar memberships. |
| **Marketing / Comms / Agencies** | 1–2 pp | Creative but structured | Summary, Work Exp, Portfolio/Links | SEO/SEM, paid social, content strategy, brand management, campaign ROI, CRM, HubSpot, analytics, engagement rate | Portfolio or campaign case studies expected. Metrics (CPC, CTR, ROAS, MQLs) essential. Creative sectors tolerate more design. |
| **Retail / FMCG** | 1–2 pp | Commercial, operational | Work Exp, Achievements | Category management, sell-through, margin, channel management, trade marketing, P&L, shelf space, NPS | Retailer / customer name-dropping valued (Carrefour, Amazon, Tesco). Revenue and volume metrics front-and-center. |
| **Energy / Industrial / Engineering** | 2–3 pp | Technical, safety-conscious | Education, Certifications, Work Exp | HSE, ISO standards, HAZOP, Lean/Six Sigma, CAD, PLC, commissioning, CAPEX, project lifecycle | Certifications (PMP, PE license, ISO Lead Auditor) must be explicitly listed with dates. Gap in safety record is a flag. |

---

## 6. Skills-Based Hiring Trends (2025–2026)

- **Portfolio > Pedigree**: Employers increasingly value demonstrated skills over institution name, especially in tech, marketing, and design. Link to GitHub, Behance, or project case studies where relevant.
- **Micro-credentials**: AWS, Google, Microsoft, HubSpot, Salesforce, Coursera, and similar certifications carry real weight, particularly for career changers. List certification name, issuer, and year.
- **AI screening is default**: As of 2025, 99.7% of recruiters use keyword filters in ATS. Write every bullet with the assumption a machine reads it before a human.
- **Skills section evolving**: Two-column skills sections with star/bar ratings are ATS-hostile and subjective — avoid them. Use a flat, keyword-rich list organized by category (Languages, Frameworks, Tools, Certifications, Languages spoken).
- **AI tools as a skill**: Listing proficiency with LLM tools (ChatGPT, Claude, Copilot, Cursor) and workflow automation is now a positive signal, not a red flag, across most industries (2025 onward).
- **LinkedIn recommendations**: Third-party endorsements increasingly replace traditional reference letters at early screening stages. Advise users to request 2–3 specific, recent recommendations.
- **Blind / anonymized CV trend**: Growing in Spain, UK, Netherlands, and Nordic countries. Design the CV so core competencies are visible even if name/photo block is removed.

---

## 7. Design & Visual Format

**Universal rules:**
- Font: Calibri, Arial, Garamond, or Georgia. Size 10–11pt body, 14–16pt name. Consistent throughout.
- Margins: 1.5–2 cm all around. Never < 1.2 cm.
- Color: 0–1 accent color (dark navy, slate, charcoal). Avoid red, bright orange.
- Bullet length: 1–2 lines max per bullet. Start every bullet with a strong action verb.
- White space: 15–20% of the page should be white. Dense CVs scan poorly.

**For markdown-rendered CVs (CV Builder output):**
- Use `##` for section headers, `**Bold**` for job titles and company names, `*Italic*` for dates.
- Render dates consistently: `Jan 2022 – Mar 2024` or `01/2022 – 03/2024`.
- Bullets with `- ` prefix, not `*` (avoids italic parsing issues).

**For PDF output:**
- Single-column layout is safest for ATS across all systems.
- Two-column acceptable for human-first markets (France, Spain design roles, Netherlands) but risky for US/UK ATS-heavy pipelines.
- Embed all fonts. Verify the PDF is text-selectable (not image-based).
- File name convention: `FirstName_LastName_CV_2025.pdf` — avoid spaces, special characters.

**Photo rules (by market):**
- Required: Germany, Japan, China, India, LATAM, traditional Spain roles.
- Acceptable / optional: France, Netherlands, Nordics, tech-sector Spain.
- Never: US, UK, Canada, Australia, NZ, consulting (MBB).
- Spec when used: professional headshot, business attire, neutral background, 300 dpi, 4×4 cm or 3×4 cm, taken within 12 months.