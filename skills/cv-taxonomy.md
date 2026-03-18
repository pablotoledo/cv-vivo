# CV Taxonomy

> **Version:** 2.0.0
> **Role:** Reference knowledge for **Interviewer**, **Explorer**, and **Cataloger** agents.
> **Last updated:** 2025-02
> **Compatibility:** Claude Opus/Sonnet, GPT-4o, Gemini Pro

---

## 1. Milestone Types & Subtypes

| Type | Subtypes | Notes |
|------|----------|-------|
| `professional` | `employment`, `freelance`, `consulting`, `interim`, `part-time` | Core career history |
| `academic` | `bachelor`, `master`, `phd`, `postdoc`, `exchange`, `mooc` | Formal education |
| `training` | `certification`, `bootcamp`, `workshop`, `course`, `internal` | Non-degree learning |
| `project` | `open-source`, `side-project`, `client`, `internal`, `research` | Discrete deliverables |
| `publication` | `article`, `book`, `chapter`, `talk`, `podcast`, `whitepaper` | Intellectual output |
| `skill` | `technical`, `language`, `soft`, `domain` | Standalone competency record |
| `award` | `competition`, `recognition`, `grant`, `fellowship`, `scholarship` | External validation |
| `volunteering` | `mentor`, `ngo`, `community`, `board-advisor`, `open-source-community` | Non-paid contribution |
| `board` | `advisory`, `nonprofit`, `steering-committee`, `jury` | Governance roles |
| `gap` | `parental`, `health`, `education`, `sabbatical`, `caregiving`, `relocation` | Career interruptions |

---

## 2. Milestone Schema (Frontmatter Fields)

### Required

| Field | Type | Description |
|-------|------|-------------|
| `id` | `string` | Unique slug, e.g. `2021-03_staff-eng-stripe` |
| `tipo` | `string` | One of the 10 types above |
| `fecha_inicio` | `YYYY-MM` | Start of the milestone |
| `titulo` | `string` | Display title (role, degree name, project name) |
| `tags` | `string[]` | Skills, domains, technologies involved |
| `relevancia` | `alta \| media \| baja` | Importance for the current profile target. Mapping: `alta` ≈ 4-5, `media` ≈ 3, `baja` ≈ 1-2. |

### Conditional (required when applicable)

| Field | Condition | Type |
|-------|-----------|------|
| `fecha_fin` | All completed milestones | `YYYY-MM` or `"present"` |
| `organizacion` | `professional`, `academic`, `training` | `string` |
| `tecnologias` | `project`, `skill` | `string[]` |

### Optional

| Field | Type | Description |
|-------|------|-------------|
| `subtipo` | `string` | Subtype from §1 |
| `organizacion_tipo` | `startup \| scaleup \| enterprise \| ngo \| public \| academic` | Org category |
| `organizacion_tamanio` | `1-10 \| 11-50 \| 51-200 \| 201-1000 \| 1000+` | Headcount |
| `ubicacion` | `string` | City or `remote` |
| `sector` | `string` | Industry vertical, e.g. `fintech`, `healthtech` |
| `metodologias` | `string[]` | Agile, TDD, DDD, etc. |
| `fuente` | `linkedin \| manual \| import` | Data origin |
| `obsoleto` | `boolean` | Set by Cataloger when skill/cert is flagged stale |
| `linkedin_sync` | `YYYY-MM-DD` | Last LinkedIn sync timestamp |

---

## 3. Frontmatter Template

```yaml
---
id: "YYYY-MM_short-slug"
tipo: "professional"
subtipo: "employment"
fecha_inicio: "YYYY-MM"
fecha_fin: "YYYY-MM"          # or "present"
titulo: "Role Title"
organizacion: "Company Name"
organizacion_tipo: "startup"
organizacion_tamanio: "51-200"
ubicacion: "Barcelona, Spain"
sector: "fintech"
tags:
  - python
  - aws
  - team-leadership
tecnologias:
  - python
  - postgresql
  - kubernetes
metodologias:
  - agile
  - tdd
relevancia: alta
fuente: "linkedin"
obsoleto: false
linkedin_sync: "2025-02-01"
---
```

---

## 4. Technical Skills: Dreyfus Scale (5 Levels)

| Level | Label | Behavioral Indicators | CV Signal |
|-------|-------|----------------------|-----------|
| 1 | Novice | Follows rules rigidly; needs supervision | "Familiar with" |
| 2 | Advanced Beginner | Recognizes patterns; limited contextual judgment | "Working knowledge of" |
| 3 | Competent | Plans; handles complex tasks independently | "Proficient in" |
| 4 | Proficient | Sees situations holistically; deviates from rules when needed | "Advanced in" |
| 5 | Expert | Intuitive; recognized externally (talks, OSS, publications) | "Expert in" / just list it |

**Cataloger rule:** Only include skills at level 3+ in a target CV. Level 1–2 skills may appear in the full profile but not in exported resumes unless specifically requested.

---

## 5. Skills Taxonomy for Grouping

| Group | Examples |
|-------|---------|
| Languages | Python, TypeScript, Go, Java, Rust, SQL |
| Frameworks & Libraries | React, FastAPI, Spring Boot, Django, Next.js |
| Cloud & Infrastructure | AWS, GCP, Azure, Kubernetes, Terraform |
| Data & AI | Spark, dbt, PyTorch, LangChain, Airflow |
| DevOps & Tooling | Docker, GitHub Actions, Datadog, Grafana |
| Methodologies | Agile, Scrum, TDD, DDD, DevSecOps |
| Soft Skills | Leadership, Mentoring, Stakeholder Mgmt, Public Speaking |
| Spoken Languages | English (C2), Spanish (Native), French (B1) |

---

## 6. Skills Currency Model (Vigencia)

### 6.1 Status Definitions

| Status | Condition | CV Treatment |
|--------|-----------|--------------|
| `active` | Used in last 18 months | Always include |
| `recent` | 18–48 months ago | Include unless superseded by better skill |
| `stale` | 4–8 years ago with no use | Include only if relevant to target role |
| `dormant` | 8+ years ago | Usually omit; mention only if historically significant |
| `evergreen` | Core language/platform with 10+ year stability | Always include regardless of last use |
| `obsolete` | Technology officially EOL or industry-abandoned | Flag and exclude; see §6.4 |

### 6.2 Decay Rates by Skill Category

Research basis: IBM (2.5-yr tech half-life), WEF Future of Jobs, IEEE Transactions on Education, BCG skills reports.

| Category | Annual Decay Rate | Effective Half-Life | Notes & Exceptions |
|----------|------------------|--------------------|--------------------|
| **Specific SaaS/Tools** (Jira, Figma, Salesforce) | ~25–35% | 2–3 years | Version changes can reset relevance; Figma vs Sketch example |
| **CI/CD Tools** (Jenkins, CircleCI, GitHub Actions) | ~20–30% | 2.5–3.5 years | Jenkins: slower decay due to enterprise lock-in |
| **Frontend Frameworks** (React, Vue, Angular, Svelte) | ~15–25% | 3–5 years | Major version breaks (AngularJS→Angular) can hard-reset to 0 |
| **Backend Frameworks** (Django, Spring Boot, FastAPI) | ~10–18% | 4–7 years | Mature frameworks decay slower; FastAPI faster than Django |
| **Programming Languages** (Python, Go, TypeScript) | ~5–10% | 7–15 years | Python/Java/JS: evergreen; COBOL/Fortran: legacy-niche |
| **Cloud Platforms** (AWS, GCP, Azure) | ~12–18% on specifics | 4–6 years (services) | Platform knowledge = evergreen; specific services decay faster |
| **Cloud Services** (EC2, Lambda, BigQuery) | ~20–30% | 2.5–4 years | Service names/APIs change; fundamentals persist |
| **Databases** (PostgreSQL, MongoDB, Redis) | ~8–12% | 6–10 years | SQL skills = near-evergreen; NoSQL specifics decay faster |
| **Data/ML Frameworks** (PyTorch, TensorFlow, Spark) | ~15–25% | 3–5 years | AI tooling decays fastest; foundational ML knowledge = stable |
| **LLM/GenAI Tools** (LangChain, OpenAI API, RAG) | ~40–50% | 1.5–2 years | Fastest-decaying category as of 2025 |
| **DevOps/IaC** (Terraform, Ansible, Kubernetes) | ~12–18% | 4–6 years | K8s slower decay due to CNCF standardization |
| **Methodologies** (Scrum, TDD, DDD, DevSecOps) | ~5–8% | 9–15 years | Conceptual methodologies are semi-durable |
| **Security** (OWASP, pen-testing, zero-trust) | ~10–15% | 5–8 years | Threat landscape shifts; fundamentals stable |
| **Domain Knowledge** (fintech compliance, HIPAA) | ~5–8% | 10–15 years | Regulatory frameworks persist; tooling changes |
| **Soft Skills** (leadership, communication, coaching) | ~0–3% | 20–40 years | Durable; value **increases** with demonstrated experience |
| **Spoken Languages** | ~0% | Evergreen | Accent/fluency improves over time |

**Cataloger Decision Rules:**
- If `last_used` > half-life of the category → flag as `stale`
- If `last_used` > 2× half-life → flag as `dormant`; exclude from default export
- If technology appears in §6.4 EOL list → override to `obsolete` regardless of `last_used`
- Evergreen skills (Python, SQL, Java, JavaScript/TypeScript) → never auto-flag as stale

### 6.3 Certification Validity Table

| Certification | Valid For | Renewal Method | Knowledge Persists? |
|---------------|-----------|----------------|---------------------|
| AWS (all levels) | 3 years | Exam or free recertification assessment | Yes — concepts remain after expiry |
| GCP Professional | 2 years | Recertification exam | Yes |
| GCP Associate / Foundational | 3 years | Recertification exam | Yes |
| Azure role-based & specialty | 1 year | Free online assessment (Microsoft Learn) | Yes |
| Azure Fundamentals (AZ-900) | Never expires | — | — |
| CISSP | 3 years + CPE | 120 CPE credits per cycle | Yes |
| CISM | 3 years + CPE | 120 CPE credits per cycle | Yes |
| CEH | 3 years | ECE credits | Yes |
| PMP | 3 years | 60 PDU credits | Yes |
| PMI-ACP | 3 years | 30 PDU credits | Yes |
| CSM (Scrum Alliance) | 2 years | SEU credits (light) | Yes |
| PSM (Scrum.org) | Never expires | — | — |
| CKA/CKAD (Linux Foundation) | 3 years | Retake exam | Yes |
| Terraform Associate (HashiCorp) | 2 years | Retake exam | Yes |
| Google Data Engineer | 2 years | Recertification exam | Yes |
| University/Academic degrees | Never expire | — | — |
| Coursera/edX verified certs | Never expire (platform) | — | May become stale contextually |

**CV Tagging Rule for Expired Certifications:**  
Include expired certification IF: (a) the underlying technology is still current AND (b) expiry was <3 years ago. Tag as `[Exp. YYYY-MM]`. Omit if technology is also obsolete.

### 6.4 Technologies Officially EOL — Always Mark `obsoleto: true`

| Technology | EOL / Abandoned Date | Successor |
|------------|---------------------|-----------|
| Adobe Flash | Dec 31, 2020 | Web standards (HTML5, Canvas, WebGL) |
| Microsoft Silverlight | Oct 12, 2021 | Blazor, modern web |
| AngularJS 1.x | Dec 31, 2021 | Angular (2+), React, Vue |
| jQuery Mobile | ~2019 (unmaintained) | Native responsive frameworks |
| CoffeeScript | ~2017 (ecosystem abandoned) | TypeScript |
| Backbone.js | ~2018 (major decline) | React, Vue |
| Windows Phone / WinRT development | Jul 2019 (MS Store closed) | (platform dead) |
| Internet Explorer | Jun 15, 2022 | Edge, Chrome |
| Python 2.x | Jan 1, 2020 | Python 3.x |
| Java 8 (Oracle extended support) | Mar 2025 | Java 17 / 21 LTS |
| Ruby on Rails < 5.x | ~2018 | Rails 7+ |
| Perl (mainstream use) | ~2015 (niche: still alive) | Python, Go |
| SOAP/XML-RPC (exclusive focus) | ~2015 | REST, GraphQL, gRPC |
| Cordova/PhoneGap | ~2020 (Adobe killed PhoneGap) | React Native, Flutter |
| Xamarin (Forms) | May 1, 2024 | .NET MAUI |
| Heroku Free Tier | Nov 28, 2022 (free tier gone) | Railway, Render, Fly.io |

---

## 7. Inclusion/Exclusion Rules by Age

### 7.1 Default Inclusion by Age Band

| Age Band | Default Rule | Override Condition |
|----------|-------------|-------------------|
| < 3 years | Always include, full detail | — |
| 3–5 years | Always include, standard detail | — |
| 5–8 years | Include if relevancia: alta or media | Include regardless if org is top-tier (FAANG, unicorn) or role was leadership/founding |
| 8–12 years | Include only if: (a) highest-relevance role of career, or (b) org is marquee, or (c) tech skills from this period are still current | Omit internships, junior roles, short-lived positions (<6 months) |
| 12–15 years | Major roles only (1–2 bullets max) | Include if: PhD, C-level, IPO/acquisition involvement, founding role |
| > 15 years | Usually omit; show in "early career" single-line summary | Exception: Nobel, Turing, Fields Medal, IPO as founder |

### 7.2 Decision Matrix — Edge Cases

| Scenario | Decision | Rationale |
|----------|----------|-----------|
| Role 12 years ago at Google/FAANG | **Include** — brief (1–2 bullets) | Brand recognition still signals quality |
| Internship 8 years ago, generic company | **Omit** | Superseded by senior experience |
| Internship 8 years ago at top-tier company | **Include** — 1 bullet max | Brand value retained |
| 20+ freelance projects (short-term) | **Group** into one `professional/freelance` milestone | Avoid clutter; show pattern not volume |
| 3 roles at same company (promotions) | **Separate** milestones with same `organizacion` | Shows growth trajectory — high CV value |
| 2 roles at same company (lateral) | **Consider grouping** if same domain/responsibilities | Reduces noise |
| MOOC without certificate, 2 years ago | **Include** only if: (a) applied in a project, (b) level 3+ Dreyfus, (c) tech is currently hot | Never include for passive/unfinished MOOCs |
| Expired certification, tech still current | **Include** with `[Exp. YYYY-MM]` tag | Shows structured learning; honest signaling |
| Expired certification, tech is EOL | **Omit** | Double stale signal |
| Gap of <3 months | **Omit** | Below perception threshold |
| Gap of 3–12 months | **Include** as `gap` milestone with brief framing | Proactively frames narrative |
| Gap of >12 months | **Always include** as `gap` with clear reason | Unexplained long gaps raise red flags |
| Volunteer role, <3 months | **Include** only if high-signal (conference, OSS project) | Low-signal volunteering adds clutter |
| Publication in peer-reviewed venue | **Always include**, no age limit | Intellectual contribution is permanent |
| Talk at major conference (JSConf, PyCon) | **Include** up to 10 years | Brand of conference = evergreen signal |
| Talk at internal/local meetup | **Include** only within 5 years | Lower signal, age out |
| Award/competition win | **Include** up to 10 years if nationally/internationally recognized | Include indefinitely if it's the field's top prize |

### 7.3 Condensation Rules — Reducing Bullet Depth by Age

As milestones age, reduce detail progressively:

| Milestone Age | Detail Level | Keep | Drop |
|---------------|-------------|------|------|
| 0–3 years | Full (5–7 bullets) | Responsibilities, achievements, metrics, tech stack, team size | Nothing |
| 3–6 years | Standard (3–4 bullets) | Top 2–3 achievements with metrics, key tech, scope | Day-to-day responsibilities, minor achievements |
| 6–10 years | Condensed (1–2 bullets) | Single strongest achievement + role scope | All supporting detail, tech stack (list in skills section) |
| 10–15 years | Single line | Role title + company + years + one differentiator phrase | Everything else |
| > 15 years | Summary entry | Appear only in "Early Career Summary" section: "2005–2009 · Software Engineer roles at Accenture and IBM" | All individual entries |

**Condensation Priority — what survives compression:**
1. Quantified impact (revenue, users, uptime, team size)
2. Scope signals (budget managed, reports, geographic reach)
3. Tech stack (only if still current)
4. Organizational context (company stage, team size)
5. Soft-skill demonstrations (only if exceptional)

---

## 8. Career Gaps

- **Type:** `gap`
- **Subtypes:** `parental`, `health`, `education`, `sabbatical`, `caregiving`, `relocation`, `job-search`
- **Tone policy:** Frame gaps as intentional or as context-neutral life events. Never leave a gap > 3 months unexplained.
- **Positive framing examples:**
  - `parental` → "Primary caregiver for newborn; returned to full-time work [date]"
  - `health` → "Medical leave (personal health); fully recovered and returning at [date]" (no diagnosis details)
  - `sabbatical` → "Career sabbatical: solo travel across 12 countries; studied [X]"
  - `education` → Reclassify as `academic` milestone if formal study was pursued

---

## 9. Duplicate Detection Rules

| Rule | Condition | Action |
|------|-----------|--------|
| **Org + Date Overlap + Same Type** | Same `organizacion` + overlapping date range + same `tipo` | Flag for human review; likely one should be sub-role |
| **Title + Date Match** | Same `titulo` + `fecha_inicio` within ±1 month | Auto-merge candidate; Interviewer confirms |
| **Tag Overlap** | Tags >80% overlap + same `organizacion` + `fecha_inicio` ±6 months | Flag as possible duplicate or closely related milestone |
| **Cert + Course** | Same technology + `training/certification` AND `training/course` within 3 months | Keep certification, demote course to note |
| **Freelance Fragmentation** | >5 `professional/freelance` entries with same primary `tags` and overlapping date ranges | Suggest merging into one aggregated freelance period |

---

## 10. Complete Examples by Milestone Type

Naming convention: `YYYY-MM_slug.md`  
All examples are fictional but realistic. Use as copy-paste references.

---

### 10.1 `professional/employment` — Senior role at tech company

**File:** `2020-03_staff-engineer-datastream.md`

```markdown
---
id: "2020-03_staff-engineer-datastream"
tipo: "professional"
subtipo: "employment"
fecha_inicio: "2020-03"
fecha_fin: "2023-11"
titulo: "Staff Software Engineer"
organizacion: "DataStream Inc."
organizacion_tipo: "scaleup"
organizacion_tamanio: "201-1000"
ubicacion: "remote"
sector: "data-infrastructure"
tags:
  - distributed-systems
  - python
  - apache-kafka
  - aws
  - team-leadership
  - staff-engineering
tecnologias:
  - python
  - apache-kafka
  - aws-lambda
  - aws-s3
  - postgresql
  - kubernetes
  - terraform
metodologias:
  - agile
  - tdd
  - incident-management
relevancia: alta
fuente: "manual"
obsoleto: false
---

## Staff Software Engineer — DataStream Inc.

Led the architecture and delivery of a real-time ingestion platform processing over 4 billion events per day across 12 geographic regions. Served as the technical lead for a squad of 8 engineers (3 seniors, 4 mid-level, 1 junior).

### Key Achievements

- **Reduced P99 pipeline latency by 68%** (from 1.4s to 450ms) by redesigning the Kafka consumer topology and introducing partition-level backpressure controls, enabling 3 new enterprise contracts worth $2.1M ARR.
- **Designed and shipped an auto-scaling tier** using AWS Lambda + Kubernetes KEDA that reduced infrastructure costs by $340K/year while maintaining 99.97% availability SLA.
- **Grew the team from 3 to 8 engineers** over 18 months, establishing onboarding runbooks, architecture decision records (ADRs), and a rotating on-call schedule that reduced MTTR from 47 min to 9 min.
- **Represented Engineering in 6 enterprise customer technical reviews**, converting 4 prospects by demonstrating data lineage and compliance features.
- Mentored 2 mid-level engineers who were promoted to Senior during tenure.

### Context

DataStream serves Fortune 500 companies with real-time analytics pipelines in regulated industries (finance, healthcare). The engineering org grew from 40 to 200 during tenure post-Series C.
```

---

### 10.2 `professional/freelance` — Independent consulting

**File:** `2018-06_freelance-ml-consulting.md`

```markdown
---
id: "2018-06_freelance-ml-consulting"
tipo: "professional"
subtipo: "freelance"
fecha_inicio: "2018-06"
fecha_fin: "2020-02"
titulo: "Independent ML & Data Engineering Consultant"
organizacion: "Self-employed"
organizacion_tipo: "startup"
ubicacion: "Barcelona, Spain / remote"
sector: "consulting"
tags:
  - machine-learning
  - data-engineering
  - python
  - client-management
  - mlops
tecnologias:
  - python
  - scikit-learn
  - apache-airflow
  - gcp
  - bigquery
  - docker
metodologias:
  - lean
  - rapid-prototyping
relevancia: media
fuente: "manual"
obsoleto: false
---

## Independent ML & Data Engineering Consultant

Delivered end-to-end ML and data pipeline projects for 7 clients across fintech, e-commerce, and logistics, working on engagements ranging from 3-week audits to 9-month embedded projects.

### Selected Engagements

- **CrediFácil (fintech, 50–200):** Built a credit-scoring pipeline using GBM models that improved loan approval rate by 12% while holding default rate constant. Stack: Python, BigQuery, Airflow, GCP AI Platform.
- **Boxful (e-commerce, 11–50):** Designed an inventory demand-forecasting system reducing overstock by 23% and stockouts by 17% across 8 warehouses.
- **LogiRoute (logistics, 51–200):** Created an ETL platform migrating 5TB of legacy Oracle data to BigQuery with zero-downtime cutover.

### Operational

Average engagement: 4.5 months. Repeat client rate: 57%. All projects delivered on schedule.
```

---

### 10.3 `academic/master` — University master's degree

**File:** `2015-09_msc-computer-science-upc.md`

```markdown
---
id: "2015-09_msc-computer-science-upc"
tipo: "academic"
subtipo: "master"
fecha_inicio: "2015-09"
fecha_fin: "2017-06"
titulo: "M.Sc. Computer Science — Distributed Systems"
organizacion: "Universitat Politècnica de Catalunya (UPC)"
organizacion_tipo: "academic"
ubicacion: "Barcelona, Spain"
sector: "academia"
tags:
  - distributed-systems
  - algorithms
  - computer-science
  - research
  - thesis
relevancia: alta
fuente: "manual"
obsoleto: false
---

## M.Sc. Computer Science (Distributed Systems) — UPC

Specialized in distributed systems and concurrent programming. Final GPA: 8.7/10.

### Thesis

**"Adaptive Consistency Models in Geo-Distributed Key-Value Stores"**  
Designed and evaluated a novel consistency-switching protocol for multi-region databases under network partitions. Published findings at EuroSys 2017 (poster session).

### Relevant Coursework

Distributed Algorithms · Advanced Databases · Cloud Computing Architectures · Concurrent Programming · Formal Methods in Software Engineering

### Activities

- Teaching Assistant: Data Structures & Algorithms (2 semesters)
- Co-organizer, UPC Systems Reading Group (15 members)
```

---

### 10.4 `training/certification` — Cloud certification

**File:** `2022-11_aws-solutions-architect-professional.md`

```markdown
---
id: "2022-11_aws-solutions-architect-professional"
tipo: "training"
subtipo: "certification"
fecha_inicio: "2022-11"
fecha_fin: "2022-11"
titulo: "AWS Certified Solutions Architect — Professional (SAP-C02)"
organizacion: "Amazon Web Services"
tags:
  - aws
  - cloud-architecture
  - infrastructure
  - certification
tecnologias:
  - aws
  - aws-vpc
  - aws-ec2
  - aws-rds
  - aws-lambda
  - aws-cloudformation
relevancia: alta
fuente: "manual"
obsoleto: false
---

## AWS Certified Solutions Architect — Professional

**Credential ID:** AWS-PSA-2022-8843XX  
**Valid until:** November 2025  
**Score:** 847/1000

Validates expertise in designing and deploying dynamically scalable, highly available, fault-tolerant, and reliable applications on AWS. Professional-level certification requires passing the associate-level exam as prerequisite.

### Preparation

- 120 hours of study over 10 weeks
- Practical labs: designed 3 multi-region architectures for real client scenarios during prep
- Practice exams: 6 full mock exams (avg score 81%)
```

---

### 10.5 `project/open-source` — OSS contribution

**File:** `2021-07_oss-contribution-fastapi-cache.md`

```markdown
---
id: "2021-07_oss-contribution-fastapi-cache"
tipo: "project"
subtipo: "open-source"
fecha_inicio: "2021-07"
fecha_fin: "2023-04"
titulo: "Core Contributor — fastapi-cache2"
organizacion: "Open Source (GitHub)"
sector: "developer-tools"
tags:
  - python
  - fastapi
  - open-source
  - caching
  - redis
  - open-source-contribution
tecnologias:
  - python
  - fastapi
  - redis
  - aioredis
  - pytest
relevancia: media
fuente: "manual"
obsoleto: false
---

## Core Contributor — fastapi-cache2

[fastapi-cache2](https://github.com/long2ice/fastapi-cache) is a caching extension for FastAPI with 1.1K+ GitHub stars and 3M+ monthly PyPI downloads.

### Contributions

- Implemented **TTL-per-endpoint override support** (PR #89, merged), enabling fine-grained cache control at decorator level — most-requested feature at the time (87 upvotes on issue).
- Added **Redis Cluster backend support** (PR #102), enabling use in production-grade Redis topologies; adopted by 3 enterprise users within 2 months of release.
- Maintained test coverage above 90% across 18 months of contributions; reviewed 34 PRs from other contributors.
- Wrote comprehensive [migration guide v1→v2](https://github.com/...) adopted in official docs.

### Impact

Contributions present in production at companies including Shopify (EU), Bunq, and Glovo per GitHub issue discussions.
```

---

### 10.6 `publication/talk` — Conference talk

**File:** `2023-04_pycon-talk-observability.md`

```markdown
---
id: "2023-04_pycon-talk-observability"
tipo: "publication"
subtipo: "talk"
fecha_inicio: "2023-04"
fecha_fin: "2023-04"
titulo: "\"Observable Python: From Logs to Traces in Production\" — PyCon US 2023"
organizacion: "Python Software Foundation"
ubicacion: "Salt Lake City, UT, USA"
sector: "developer-community"
tags:
  - python
  - observability
  - opentelemetry
  - public-speaking
  - distributed-tracing
relevancia: alta
fuente: "manual"
obsoleto: false
---

## Talk: "Observable Python: From Logs to Traces in Production"  
**PyCon US 2023 · Salt Lake City, UT · April 2023**

35-minute talk in the Infrastructure & Operations track. Audience: ~350 attendees.

### Abstract

Practical guide to instrumenting Python services with OpenTelemetry, connecting traces across async boundaries, and building SLO dashboards with Grafana. Live-coded demo using a FastAPI + Celery + PostgreSQL stack.

### Reception

- 4.6/5.0 audience rating (312 responses)
- Talk recording: 28,000 views on YouTube (as of Jan 2025)
- Invited to repeat at PyBCN (October 2023) and PyData Madrid (February 2024)

### Resources

Slides and sample code: [github.com/mfernandez-dev/observable-python-pycon23](https://github.com/...)
```

---

### 10.7 `skill/technical` — Standalone skill record

**File:** `2016-01_skill-python.md`

```markdown
---
id: "2016-01_skill-python"
tipo: "skill"
subtipo: "technical"
fecha_inicio: "2016-01"
fecha_fin: "present"
titulo: "Python"
tags:
  - python
  - backend
  - scripting
  - data-engineering
  - machine-learning
tecnologias:
  - python
  - fastapi
  - django
  - pydantic
  - pytest
  - asyncio
relevancia: alta
fuente: "manual"
obsoleto: false
---

## Python

**Dreyfus Level:** 5 — Expert  
**Years of active use:** 9  
**Last used:** 2025-02 (current)  
**Status:** active

### Evidence

- Primary language across all professional roles since 2016
- Author of `fastapi-cache2` contributions (3M+ monthly downloads)
- PyCon US talk on Python observability (28K views)
- Teaches Python data engineering in internal onboarding (DataStream)

### Subspecialties

- Async programming (`asyncio`, `aiohttp`, `aioredis`)
- Data engineering (`pandas`, `polars`, `dbt-core` Python models)
- ML pipelines (`scikit-learn`, `PyTorch` inference)
- API design (`FastAPI`, `Pydantic v2`, `OpenAPI`)
```

---

### 10.8 `award/competition` — Hackathon prize

**File:** `2022-10_award-techcrunch-disrupt-hackathon.md`

```markdown
---
id: "2022-10_award-techcrunch-disrupt-hackathon"
tipo: "award"
subtipo: "competition"
fecha_inicio: "2022-10"
fecha_fin: "2022-10"
titulo: "1st Place — TechCrunch Disrupt Hackathon 2022 (Health Track)"
organizacion: "TechCrunch"
ubicacion: "San Francisco, CA, USA"
sector: "healthtech"
tags:
  - hackathon
  - award
  - healthtech
  - llm
  - product-development
  - team-collaboration
tecnologias:
  - python
  - openai-api
  - react
  - supabase
relevancia: alta
fuente: "manual"
obsoleto: false
---

## 1st Place — TechCrunch Disrupt Hackathon 2022 (Health Track)

72-hour hackathon with 830 registered teams (47 in Health Track). Judged by partners from a16z, General Catalyst, and UCSF Health.

### Project: MediNote

AI-assisted clinical note summarizer that converts unstructured physician dictations into structured SOAP notes, pre-filled into EHR templates.

**Team:** 4 engineers (2 backend, 1 frontend, 1 ML)  
**My role:** Lead engineer + demo presenter

### Prize

$15,000 cash prize + $50,000 AWS credits + introduction to YC interview (declined to pursue)

### Outcome

Project open-sourced on GitHub (210 stars). Core concept later adopted in a commercial startup (ClearNote Health, YC W23).
```

---

### 10.9 `volunteering/mentor` — Mentoring activity

**File:** `2021-01_volunteering-codepath-mentor.md`

```markdown
---
id: "2021-01_volunteering-codepath-mentor"
tipo: "volunteering"
subtipo: "mentor"
fecha_inicio: "2021-01"
fecha_fin: "2023-06"
titulo: "Technical Mentor — CodePath.org"
organizacion: "CodePath.org"
organizacion_tipo: "ngo"
ubicacion: "remote"
sector: "education"
tags:
  - mentoring
  - education
  - diversity-inclusion
  - backend-development
  - career-coaching
relevancia: media
fuente: "manual"
obsoleto: false
---

## Technical Mentor — CodePath.org

CodePath.org provides tuition-free technical training to underrepresented students at US universities.

### Scope

- Mentored 28 students across 5 cohorts (backend web development track)
- 1:1 biweekly sessions (30–45 min) covering code review, career strategy, interview prep
- Guest lecture: "From CRUD to Production: Deploying Your First API" (3× per year, ~60 students per session)

### Outcomes

- 82% of mentees (23/28) received internship or junior role offers within 6 months
- 4 mentees placed at Google, Meta, Stripe, and Coinbase
- Promoted to Senior Mentor (top 5% volunteer cohort) in 2022

### Motivation

First-generation college graduate; experienced lack of technical mentorship firsthand.
```

---

### 10.10 `gap/sabbatical` — Career gap

**File:** `2019-03_gap-sabbatical.md`

```markdown
---
id: "2019-03_gap-sabbatical"
tipo: "gap"
subtipo: "sabbatical"
fecha_inicio: "2019-03"
fecha_fin: "2019-11"
titulo: "Career Sabbatical — Travel & Independent Study"
tags:
  - career-gap
  - sabbatical
  - self-directed-learning
  - travel
relevancia: baja
fuente: "manual"
obsoleto: false
---

## Career Sabbatical (8 months)

After 4 years of continuous employment, took a planned sabbatical for personal development and recovery from burnout.

### Activities

- **Slow travel:** Backpacked Southeast Asia (Thailand, Vietnam, Cambodia, Indonesia) — 6 months
- **Independent study:** Completed Andrew Ng's Deep Learning Specialization (deeplearning.ai, 5 courses) and built 2 personal ML projects
- **Writing:** Published 4 technical blog posts on distributed systems (avg 2,100 readers each)

### Return to Work

Returned to full-time employment in November 2019 as a Senior Engineer at DataStream Inc. Sabbatical was planned, fully funded from savings, and disclosed proactively during hiring process with positive reception.

### CV Framing Note

Frame positively as intentional investment in growth. Supported by concrete output (coursework completion, published writing). Do not omit — 8-month gap is visible and unexplained gaps raise more concern than explained ones.
```

---

*This document is a living reference. Version 2.0.0 — February 2025.*  
*Built on research from IBM, WEF, BCG, AWS, GCP, Microsoft, and the prompt engineering community.*