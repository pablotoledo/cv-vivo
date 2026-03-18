# Setup Guide

> First-time setup, sharing, and reset instructions for CV Vivo.

---

## First-Time Setup (new user)

```bash
# 1. Fork or clone the repo
git clone https://github.com/YOUR_USER/cv-maker-personal
cd cv-maker-personal

# 2. Configure your profile (required before first CV)
cp config/profile.yaml.template config/profile.yaml
nano config/profile.yaml          # fill your name, email, LinkedIn, etc.

# 3. Configure LinkedIn (optional — only needed for LinkedIn flows)
cp config/linkedin.yaml.template config/linkedin.yaml
nano config/linkedin.yaml         # fill your profile URL

# 4. Open Claude Code
claude .
```

That's it. Claude Code will load the subagents automatically.
Start talking: *"I want to add my experience at [company]"*

---

## Reset to Zero (sharing or fresh start)

If you want to share this repo with someone else, or wipe your data and start over:

```bash
bash tools/reset.sh
```

This removes:
- All your hitos (`data/hitos/*.md`)
- Raw uploaded files (`data/raw/*`)
- Generated CVs (`output/*`)
- LinkedIn snapshots and proposals (`linkedin/*.md`)
- Personal config (`config/profile.yaml`, `config/linkedin.yaml`)

This keeps:
- All agents, skills, templates, tools (the system itself)
- Template config files (`*.template`)

Options:
```bash
bash tools/reset.sh --yes            # Skip the confirmation prompt
bash tools/reset.sh --keep-examples  # Keep example hitos as reference
```

After reset, run the **First-Time Setup** steps above.

---

## What is and isn't tracked by Git

| Path | Tracked? | Why |
|------|----------|-----|
| `.claude/agents/*.md` | Yes | The system — shareable |
| `skills/*.md` | Yes | Knowledge base — shareable |
| `templates/*.md` | Yes | CV templates (markdown) — shareable |
| `templates/latex/*.tex` | Yes | CV templates (LaTeX) — shareable |
| `tools/*.sh` | Yes | Scripts — shareable |
| `docs/*.md` | Yes | Documentation — shareable |
| `data/hitos/*.md` | Yes | Your milestones — **your repo, your data** |
| `config/profile.yaml` | No | Personal contact data |
| `config/linkedin.yaml` | No | Personal LinkedIn config |
| `data/raw/*` | No | Uploaded files (PDFs, exports) |
| `output/*` | No | Generated CVs (.md + .tex) |
| `linkedin/*.md` | No | LinkedIn snapshots (personal) |

> **Note on hitos**: `data/hitos/*.md` *are* tracked by Git. This is intentional — your milestone history is the core value of the system, and Git gives you version history and backup. If you're sharing the repo publicly and don't want your history exposed, either fork it privately or run `reset.sh` before making it public.

---

## Sharing this with someone else

**Option A — They fork, you reset**
1. Push the repo to GitHub (public or private)
2. They fork it
3. They run `bash tools/reset.sh` to clear your data
4. They fill their own `config/profile.yaml`

**Option B — Template repo**
1. Go to your GitHub repo → Settings → "Template repository" ✓
2. They click "Use this template"
3. Clean slate from the start — no reset needed
4. They fill their own `config/profile.yaml`

Option B is cleaner. Template repos don't carry commit history.

---

## Dependencies

| Tool | Required? | Install |
|------|-----------|---------|
| Claude Code | Required | [code.claude.com](https://code.claude.com) |
| `pdftotext` | For PDF ingestion | `sudo apt install poppler-utils` / `brew install poppler` |
| `pdflatex` | For local PDF compilation | `brew install --cask mactex-no-gui` / `sudo apt install texlive-full` |
| MCP Playwright | For LinkedIn flows | Configure in Claude Code settings |

The system works without `pdftotext` (Explorer will ask you to paste text) and without `pdflatex` (use Overleaf instead — see `docs/overleaf-setup.md`).
