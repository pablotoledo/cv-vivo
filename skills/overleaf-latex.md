# Overleaf & LaTeX CV Generation

> **Role**: Reference knowledge for the **PDF Renderer** agent.  
> Read this file entirely before converting any CV markdown to LaTeX.  
> **Version:** 1.0.0 | **Updated:** 2025-02  
> **Compatibility:** XeLaTeX / LuaLaTeX (preferred), pdfLaTeX (fallback)

---

## §1. LaTeX Templates for CVs: Comparative Table

| Template | Visual Style | ATS | Customization | Compiler | Best for |
|---|---|---|---|---|---|
| **moderncv** | Classic/professional, 5 styles (banking, classic, casual, oldstyle, fancy) | ★★★★☆ | High | pdfLaTeX / XeLaTeX | General use, European market |
| **Awesome-CV** | Modern with color, optional sidebar | ★★★☆☆ | Medium | XeLaTeX / LuaLaTeX | Tech profiles, creative sector |
| **AltaCV** | Two columns, FontAwesome5 icons | ★★☆☆☆ | High | XeLaTeX / LuaLaTeX | Design/product, visual CVs |
| **Simple article (ATS)** | Minimalist, single column, no ornaments | ★★★★★ | Medium | pdfLaTeX | Maximum ATS compatibility, US market |
| **Europass** | Official EU format | ★★★★☆ | Low | pdfLaTeX | Applications within the EU |
| **deedy-resume** | Two columns, iOS-era typography | ★★☆☆☆ | Low | XeLaTeX | UX/design roles, portfolios |

### Recommendation by Case Use

- **Critical ATS (massive online applications, US/UK):** Minimalist `article` with `glyphtounicode` + `pdfgentounicode=1`. Single column, no TikZ, no background images.
- **Visual/ATS Balance (general market):** `moderncv` with `banking` or `classic` style. Proven, widely compatible.
- **Technical/Creative CV where visuals matter:** `Awesome-CV` (XeLaTeX). Compiles on Overleaf without issues.
- **European market with photo:** `moderncv` supports header photo with `\photo`.

---

## §2. Minimum `.tex` Document Structure for CV

```latex
% ─── PREAMBLE ───────────────────────────────────────────────────────────────
\documentclass[11pt, a4paper, sans]{moderncv}
\moderncvstyle{banking}   % banking | classic | casual | oldstyle | fancy
\moderncvcolor{blue}      % blue | orange | green | red | purple | grey | black

% Margins
\usepackage[scale=0.82]{geometry}

% Fonts (if compiling with XeLaTeX/LuaLaTeX)
\usepackage{fontspec}
\setmainfont{Source Sans Pro}  % alternatives: Lato, Roboto, EB Garamond

% Encoding (pdfLaTeX only — comment out if using XeLaTeX)
% \usepackage[T1]{fontenc}
% \usepackage[utf8]{inputenc}

% ATS: selectable text in the PDF
\input{glyphtounicode}
\pdfgentounicode=1

% Hyperlinks without visual decoration
\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}

% Personal data
\name{First Name}{Last Name}
\title{Senior Software Engineer}
\phone[mobile]{+34 600 000 000}
\email{name@domain.com}
\social[linkedin]{linkedin-username}
\social[github]{github-username}

% ─── DOCUMENT ───────────────────────────────────────────────────────────────
\begin{document}
\makecvtitle

\section{Professional Summary}
...

\section{Experience}
...

\section{Education}
...

\section{Skills}
...

\end{document}
```

### Recommended Typographic Hierarchy

| Element | Notes |
|---|---|
| Header Name | `\Huge\bfseries` — managed by `\makecvtitle` |
| Section (`\section`) | `\Large\bfseries` |
| Company / Institution | `\normalsize\bfseries` |
| Body | 10pt–11pt (do not go below 10pt) |
| Bullets | `\small` with `enumitem` for fine control |

---

## §3. LaTeX Code for Each Standard Section

### 3.1 Header / Contact Details

```latex
% moderncv handles this automatically with \makecvtitle
% To include photo (EU markets — do NOT include in US/UK):
\photo[64pt][0.4pt]{photo.jpg}   % [size][border thickness]
```

### 3.2 Professional Summary

```latex
\section{Summary}
Software engineer with 8 years of experience in distributed systems
and cloud-native architectures. Specialized in reducing latency and
infrastructure costs in high-availability environments.
```

### 3.3 Work Experience

**Mandatory formula for bullets:** `[Action verb] + [what I did] + [quantified result]`

```latex
\section{Experience}

\begin{samepage}
\cventry{2021 -- present}{Senior Backend Engineer}{Company S.A.}{Madrid, Spain}{}{
  \begin{itemize}
    \item Designed microservices architecture that reduced latency by 40\%.
    \item Led migration to Kubernetes, eliminating 3 hours of weekly downtime.
    \item Mentored 4 junior engineers, accelerating onboarding by 2 weeks.
  \end{itemize}
}
\end{samepage}

\begin{samepage}
\cventry{2018 -- 2021}{Software Engineer}{Startup XYZ}{Barcelona, Spain}{}{
  \begin{itemize}
    \item Implemented CI/CD pipeline that reduced deploy time from 45 to 8 minutes.
  \end{itemize}
}
\end{samepage}
```

### 3.4 Education

```latex
\section{Education}
\cventry{2014 -- 2018}{Bachelor's degree in Computer Engineering}{Polytechnic University}{Madrid}{}{
  Specialization in Distributed Systems. GP: 8.7/10.
}
```

### 3.5 Skills

```latex
\section{Skills}
\cvitem{Languages}{Python, Go, TypeScript, Rust}
\cvitem{Cloud}{AWS (EKS, Lambda, RDS), GCP, Terraform}
\cvitem{Tools}{Docker, Kubernetes, GitHub Actions, Grafana}
\cvitem{Languages}{Spanish (native), English (C1), French (B1)}
```

### 3.6 Certifications

```latex
\section{Certifications}
\cvitem{2023}{AWS Solutions Architect -- Professional}
\cvitem{2022}{Certified Kubernetes Administrator (CKA)}
```

### 3.7 Pure ATS Version (without moderncv, single column)

```latex
\documentclass[letterpaper, 10pt]{article}
\usepackage[left=1.5cm, right=1.5cm, top=1.5cm, bottom=1.5cm]{geometry}
\usepackage{enumitem}
\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}
\input{glyphtounicode}
\pdfgentounicode=1
\pagestyle{empty}
\setlength{\parindent}{0pt}

\newcommand{\ressection}[1]{%
  \vspace{6pt}
  {\large\bfseries\uppercase{#1}}\par
  \rule{\textwidth}{0.4pt}\par
  \vspace{2pt}
}

\begin{document}

{\LARGE\bfseries First Name Last Name}\par\vspace{2pt}
email@domain.com $\cdot$ +34 600 000 000 $\cdot$
\href{https://linkedin.com/in/profile}{linkedin.com/in/profile}

\ressection{Experience}
\textbf{Senior Engineer} \hfill 2021 -- present \\
\textit{Company S.A., Madrid}
\begin{itemize}[leftmargin=*, nosep]
  \item Action verb + what + quantified result.
\end{itemize}

\ressection{Education}
\textbf{Bachelor's degree in Computer Engineering} \hfill 2018 \\
\textit{Polytechnic University, Madrid}

\ressection{Skills}
Python, Go, Docker, AWS, Kubernetes, Terraform

\end{document}
```

---

## §4. Markdown → LaTeX Conversion

### 4.1 Recommended Strategy: Python script + moderncv template

Pandoc converts markdown to generic LaTeX, but it doesn't map to `moderncv` specific commands (`\cventry`, `\cvitem`, etc.). The most robust option for an automated agent is a **Python transformation script** that parses YAML frontmatter and markdown body, and emits structured `.tex`.

**Pandoc Alternative** (works well for generic `article` templates):

```bash
pandoc cv.md \
  -f markdown+yaml_metadata_block \
  --template templates/cv-template.latex \
  -o cv.tex
```

The `.latex` template should contain Pandoc variables (`$body$`, `$title$`, etc.) and the full preamble.

### 4.2 Markdown → LaTeX Command Mapping

| Markdown (Live CV) | moderncv | ATS article |
|---|---|---|
| `name` frontmatter | `\name{First Name}{Last Name}` | `{\LARGE\bfseries First Name Last Name}` |
| `## Experience` | `\section{Experience}` | `\ressection{Experience}` |
| `### Role @ Company (date)` | `\cventry{date}{Role}{Company}{City}{}{}` | `\textbf{Role} \hfill date \\ \textit{Company}` |
| `- bullet item` | `\item bullet item` (inside `itemize`) | `\item bullet item` |
| `## Skills` | `\section{Skills}` | `\ressection{Skills}` |
| `**Category:** values` | `\cvitem{Category}{values}` | `\textbf{Category:} values` |
| `## Education` | `\section{Education}` | `\ressection{Education}` |
| `[text](url)` | `\href{url}{text}` | `\href{url}{text}` |

### 4.3 Escape Special Characters (Mandatory)

Apply this mapping to user content before emitting LaTeX:

```python
LATEX_ESCAPES = {
    '&':  r'\&',
    '%':  r'\%',
    '$':  r'\$',
    '#':  r'\#',
    '_':  r'\_',
    '{':  r'\{',
    '}':  r'\}',
    '~':  r'\textasciitilde{}',
    '^':  r'\textasciicircum{}',
    '\\': r'\textbackslash{}',
}
```

> Accents (`á`, `é`, `ñ`) do NOT need escaping with XeLaTeX + `fontspec` (native UTF-8). With pdfLaTeX, they require `\usepackage[utf8]{inputenc}` + `\usepackage[T1]{fontenc}`.

---

## §5. Overleaf Integration (Git Workflow)

> **Requirement:** Overleaf Git integration is a **premium feature** (Pro, Team, Enterprise, and Server Pro ≥ v4.0 plans). It is not available in the free plan.

### 5.1 Initial Setup

```bash
# Get the Git URL from Overleaf:
# Project Menu → Integrations → Git → Copy clone command

# Clone the project as a local repository
git clone https://git.overleaf.com/PROJECT_ID cv-overleaf
cd cv-overleaf

# Authentication:
# - User: Overleaf email
# - Password: Overleaf token (Account Settings → Token)
git config credential.helper store
```

### 5.2 Recommended File Structure

```
overleaf-project/
├── main.tex          ← main file (Overleaf looks for it here)
├── fonts/            ← custom .ttf/.otf fonts (optional)
│   └── SourceSansPro-Regular.ttf
└── .gitignore
```

### 5.3 Workflow: push → compile → PDF

```bash
# 1. Generate/update main.tex with CV content
cp output/cv.tex cv-overleaf/main.tex

# 2. Commit and push to Overleaf
cd cv-overleaf
git add main.tex
git commit -m "feat: update CV - $(date +%Y-%m-%d)"
git push origin master   # Overleaf only accepts pushes to the master branch

# 3. Open project in Overleaf (compilation is automatic)
# 4. Download PDF: Menu → Download PDF
```

If there are simultaneous changes in Overleaf and locally, do a `git pull origin master` before pushing to avoid conflicts. Merge conflicts must be resolved locally.

### 5.4 Recommended `.gitignore`

```gitignore
*.aux
*.log
*.out
*.synctex.gz
*.fls
*.fdb_latexmk
*.bbl
*.blg
*.run.xml
.DS_Store
```

### 5.5 Custom Fonts in Overleaf

```latex
% Upload .ttf files to fonts/ in the Overleaf project, then:
\usepackage{fontspec}
\setmainfont[
  Path = fonts/,
  Extension = .ttf,
  BoldFont = SourceSansPro-Bold,
  ItalicFont = SourceSansPro-Italic
]{SourceSansPro-Regular}
```

Set the compiler in Overleaf: Menu → Compiler → **XeLaTeX**.

---

## §6. ATS Compatibility of Generated PDF

### 6.1 Always Include (ATS baseline)

```latex
% Makes text copyable and parseable by ATS
\input{glyphtounicode}
\pdfgentounicode=1

% With pdfLaTeX: correct encoding
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}

% Hyperref: Unicode + no problematic bookmarks
\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}
```

### 6.2 Never Use for ATS-critical CVs

- **TikZ for layout:** produces graphical elements that text parsers ignore.
- **Parallel columns** (`paracol`, `multicol`): text reading order becomes mixed.
- **Visual skill bars** (`\skillbar{Python}{90}`): ATS read percentages as contextless numbers.
- **Icon fonts** (FontAwesome) as bullets or delimiters: show up as junk characters.
- **Background images** or watermarks.
- **Complex tables** with `multirow`/`multicolumn` for layout structure.
- **Rotated text** (`\rotatebox`).

### 6.3 Verify that PDF is ATS-parseable

```bash
# Extract text as an ATS would
pdftotext -raw output.pdf - | head -50

# With pseudo-columnar layout for diagnosis
pdftotext -layout output.pdf output_layout.txt
```

If text appears in legible order → ATS-safe. If there choice of columns or junk characters → encoding or column problem.

### 6.4 ATS-safe Fonts

| Font | Type | ATS |
|---|---|---|
| Source Sans Pro | Sans-serif | ✅ Highly recommended |
| Lato | Sans-serif | ✅ |
| Roboto | Sans-serif | ✅ |
| Tinos | Serif (TNR alternative) | ✅ |
| EB Garamond | Serif | ✅ |
| Raleway | Sans-serif | ⚠️ Ligatures might break ATS |
| Icon fonts (FontAwesome) | Icons | ❌ Never for text |

---

## §7. Customization by Context

### 7.1 Switch Between A4 and Letter

```latex
\documentclass[letterpaper, 11pt]{moderncv}  % US
\documentclass[a4paper, 11pt]{moderncv}      % Europe
```

### 7.2 Photo by Market

```latex
% EU market: include photo
\photo[64pt][0.4pt]{photo.jpg}

% US/UK/CA/AU market: do NOT include photo (anti-discrimination legal reasons)
% Simply omit the \photo command
```

### 7.3 Optional / Conditional Sections

```latex
\newif\ifincludepublications
\includepublicationstrue  % or \includepublicationsfalse

\ifincludepublications
  \section{Publications}
  ...
\fi
```

### 7.4 Multilingual CVs

```latex
% XeLaTeX (preferred for Spanish/Catalan/French/etc.)
\usepackage{polyglossia}
\setmainlanguage{english}

% pdfLaTeX
\usepackage[english]{babel}

% Redefine AltaCV labels (if needed)
\renewcommand{\locationname}{Location}
\renewcommand{\datename}{Date}
```

---

## §8. Common Troubleshooting

**`LaTeX Error: File 'moderncv.cls' not found`**
Overleaf includes moderncv. If compiling locally: `tlmgr install moderncv`.

**`Overfull \hbox` — text overflows margins**
```latex
\usepackage[final]{microtype}  % improves character spacing
% or in extreme cases:
\sloppy
```

**Fonts not found in Overleaf with XeLaTeX**
Verify that the compiler is set to XeLaTeX (Menu → Compiler). Safe pre-installed fonts in Overleaf: `Lato`, `Source Sans Pro`, `EB Garamond`.

**CV doesn't fit in 1 page**
```latex
\usepackage[margin=1.2cm]{geometry}  % reduce margins
\documentclass[10pt, a4paper]{moderncv}  % reduce font size
\setlist[itemize]{noitemsep, topsep=2pt}  % reduce list spacing
\setlength{\hintscolumnwidth}{2.5cm}  % narrower date column
```

**Do not split a job entry across pages**
```latex
\begin{samepage}
  \cventry{...}{Role}{Company}{City}{}{...}
\end{samepage}
```

**`hyperref: Token not allowed in a PDF string`**
```latex
\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}
```

---

## §9. PDF Renderer Rules (14 mandatory rules)

Verify each before emitting final `.tex`:

1.  **Compiler:** XeLaTeX by default. Fallback to pdfLaTeX only if environment does not support it. Never LaTeX-DVI.

2.  **Encoding with XeLaTeX:** use `fontspec` + native UTF-8. With pdfLaTeX: include `\usepackage[T1]{fontenc}` + `\usepackage[utf8]{inputenc}`.

3.  **Mandatory ATS baseline:** always include `\input{glyphtounicode}` and `\pdfgentounicode=1`, without exception.

4.  **Default Template:** `moderncv` style `banking`, color `blue`. Change to minimalist `article` if the target is US/UK with strict ATS.

5.  **Single Column for ATS:** if ATS compatibility is priority, use single column layout. Never `paracol`, `multicol`, or TikZ for layout structure.

6.  **Mandatory Escapes:** escape `& % $ # _ { } ~ ^ \` in all user content before inserting into LaTeX.

7.  **Bullets with Formula:** maintain the `[Verb] + [what] + [quantified result]` structure from source markdown.

8.  **Photo by Market:** include `\photo` only for continental European market. Omit for US, UK, Canada, Australia.

9.  **Always Hyperref:** `\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}`. Never omit `hidelinks`.

10. **Section Language:** use target CV language. English for Anglo-market (`Experience`, `Education`, `Skills`). Spanish for Spanish-speaking market.

11. **Margins:** default `[scale=0.82]{geometry}` for moderncv. Absolute minimum: 1 cm on any side.

12. **No Skill Bars:** do not generate visual skill bars. List skills as plain text in `\cvitem` or simple list.

13. **Page Control:** wrap each `\cventry` in `\begin{samepage}...\end{samepage}` to prevent the entry from splitting across pages.

14. **Push to Overleaf:** always do `git pull origin master` before `git push`. Overleaf only accepts pushes to `master` branch.

---

## §10. Complete Reference Template (moderncv banking, ATS-balanced)

```latex
%% CV TEMPLATE — moderncv banking | XeLaTeX | ATS-balanced
%% Generated by PDF Renderer Agent
\documentclass[11pt, a4paper, sans]{moderncv}
\moderncvstyle{banking}
\moderncvcolor{blue}

\usepackage[scale=0.82]{geometry}
\usepackage{fontspec}
\setmainfont{Source Sans Pro}
\input{glyphtounicode}
\pdfgentounicode=1
\usepackage[hidelinks, unicode, bookmarks=false]{hyperref}
\usepackage{enumitem}
\setlist[itemize]{noitemsep, topsep=3pt, leftmargin=*}

\name{First Name}{Last Name}
\title{Job Title or Professional Headline}
\phone[mobile]{+34 600 000 000}
\email{email@domain.com}
\social[linkedin]{linkedin-username}
\social[github]{github-username}
% \photo[64pt][0.4pt]{photo.jpg}  % uncomment only for EU market

\begin{document}
\makecvtitle

\section{Summary}
2-3 line paragraph with value proposition, specialty, and years of experience.

\section{Experience}
\begin{samepage}
\cventry{2021 -- present}{Senior Engineer}{Company A}{Madrid, ES}{}{
  \begin{itemize}
    \item Designed microservices architecture that reduced latency by 40\%.
    \item Led migration to Kubernetes, eliminating 3 hours of weekly downtime.
  \end{itemize}
}
\end{samepage}

\begin{samepage}
\cventry{2018 -- 2021}{Software Engineer}{Company B}{Barcelona, ES}{}{
  \begin{itemize}
    \item Implemented CI/CD pipeline that reduced deploy time from 45 to 8 minutes.
  \end{itemize}
}
\end{samepage}

\section{Education}
\cventry{2014 -- 2018}{Bachelor's degree in Computer Engineering}{University X}{City}{}{
  Major in Distributed Systems.
}

\section{Skills}
\cvitem{Languages}{Python, Go, TypeScript}
\cvitem{Cloud \& Infra}{AWS, GCP, Kubernetes, Terraform, Docker}
\cvitem{Languages}{Spanish (native), English (C1)}

\section{Certifications}
\cvitem{2023}{AWS Solutions Architect -- Professional}
\cvitem{2022}{Certified Kubernetes Administrator (CKA)}

\end{document}
```

---

*Skill v1.0.0 — Built on official moderncv documentation (CTAN/GitHub), AltaCV (github.com/liantze), Overleaf Docs (docs.overleaf.com), and LaTeX CV community best practices. Verified Feb 2025.*
