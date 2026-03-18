# CV Generation

> **Role**: Reference knowledge for **CV Builder** agent.
> Read this file to understand how to technically assemble and output a CV.

---

## 1. Current Output Format: Markdown

CVs are generated as **structured Markdown files** in `output/`. This ensures:
- Human-readable and editable by the user
- Version-controllable in Git
- Easy to paste into Google Docs, Word, or Notion for final polish
- Can be future-converted to PDF via Typst, LaTeX/Overleaf, or Pandoc

### Output File Naming Convention
```
output/{type}-cv_{context}_{YYYY-MM-DD}.md

Examples:
output/technical-cv_tech-lead-fintech_2026-02-21.md
output/executive-cv_cto-role_2026-02-21.md
output/general-cv_2026-02-21.md
```

---

## 2. CV Markdown Structure

The generated CV follows this markdown structure:

```markdown
# [Full Name]

**[Current Role / Professional Headline]**  
📍 [Location] | 📧 [email] | 🔗 [LinkedIn] | 💻 [GitHub/Web]

---

## Summary

[2-4 sentences tailored to the specific context/role]

---

## Work Experience

### [Job Title] — [Company Name]
**[Start Date] – [End Date]** | [Location] | [Company Type, Size, Sector if relevant]

- [Strong verb] + [what] + [quantified result]
- [Strong verb] + [what] + [quantified result]
- [Strong verb] + [what] + [quantified result]

### [Previous Role] — [Company]
**[Date] – [Date]** | [Location]

- [Bullet]
- [Bullet]

---

## Skills

### Languages & Frameworks
Python (Expert), Go (Proficient), TypeScript (Competent)

### Cloud & Infrastructure
AWS (Expert: EC2, EKS, RDS, Lambda), Terraform (Proficient), Kubernetes (Proficient)

### Methodologies
Scrum, TDD, CI/CD, Domain-Driven Design

---

## Education

### [Degree] in [Field] — [University]
**[Year]** | [Location]

---

## Certifications

- **[Cert Name]** — [Issuer] | [Month YYYY]

---

## Projects *(optional)*

### [Project Name]
[1-2 lines description + impact/tech]

---

## Publications & Talks *(optional)*

- **[Title]** — [Venue/Publication], [Year]

---

## Languages

- English: Native / C2
- Spanish: Native
```

---

## 3. CV Assembly Pipeline

```
1. Receive context from user (purpose, target role, sector, market)
2. Read relevant skills: cv-best-practices.md + market-adaptation.md
3. Load data/index.md → scan available milestones
4. Filter milestones:
   - relevancia: alta (always include)
   - relevancia: media (include if space + relevant tags)
   - obsoleto: false
   - Apply currency model from cv-taxonomy.md
5. If job description provided → apply keyword mirroring
6. Select template from templates/ based on CV type
7. Write Summary tailored to context
8. Order bullets by impact (most impactful first per role)
9. Assemble markdown in output/
10. Validate against 20 Golden Rules (cv-best-practices.md §7)
11. Present to user for feedback
```

---

## 4. Future PDF Generation (Planned)

When PDF output is needed, the recommended pipeline is:

### Option A: Typst (Recommended)
- Sub-second compilation (~350ms)
- Lightweight binary (~30MB)
- Professional typographic control
- ATS-friendly templates available (basic-resume, NeatCV)
- Built-in scripting for conditional sections
- `block(breakable: false)` to prevent splitting milestones across pages
- Fonts embedded automatically

```bash
typst compile cv-template.typ output/cv.pdf
```

### Option B: Pandoc + LaTeX → Overleaf
- Markdown → LaTeX via Pandoc
- Upload to Overleaf for visual refinement
- Full typographic control, academic-grade output

```bash
pandoc cv.md -o cv.tex --template=moderncv
```

### Option C: WeasyPrint (HTML/CSS → PDF)
- No additional installation if Python available
- Less typographic control than Typst/LaTeX
- Good for quick prototypes

```bash
weasyprint cv.html output/cv.pdf
```

### ATS Safety Checklist for PDF
- [ ] Text-based PDF (not image scan)
- [ ] Single column layout
- [ ] No text in headers/footers (ATS often skips them)
- [ ] No tables for core content
- [ ] Standard fonts only
- [ ] Validate with Jobscan or Resume Worded before sending

---

## 5. Template Selection Logic

| Context | Template |
|---------|---------|
| Engineering role, technical skills emphasis | `templates/tecnico.md` |
| Management, C-level, P&L ownership | `templates/ejecutivo.md` |
| No specific context or general application | `templates/base.md` |
| Academic role, research position | Extend `templates/base.md` with Publications first |

---

## 6. Keyword Mirroring (for Specific Job Descriptions)

When the user pastes a job description:

1. **Extract key nouns**: technologies, methodologies, certifications, soft skills mentioned
2. **Map to milestones**: find hitos with matching tags or content
3. **Mirror exact phrasing**: if JD says "cross-functional teams" and you'd write "multi-disciplinary", use their term instead
4. **Prioritize matching bullets**: reorder bullets within each role to surface the most JD-relevant first
5. **Boost matching skills**: move matching skills to the top of the Skills section
6. **Summary rewrite**: open with the exact job title from the JD

> Do not fabricate experience. Mirroring applies only to truthful reframing of existing milestones.
