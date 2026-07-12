# CV Tailor

**Turn one job description into a sharp, honest, ready-to-send CV — in a couple of minutes.**

CV Tailor is a skill for [Claude Code](https://claude.com/claude-code) and Cursor. You
give it a job description; it writes a CV tailored to that job using **only your real
facts** — it never invents anything — and shows you honestly where you match and where
you fall short.

*For:* job seekers (tech especially) who use Claude Code or Cursor and want a tailored,
ATS-safe CV without the copy-paste grind — and without lying on their resume.

---

## What you need

- **[Claude Code](https://claude.com/claude-code) or Cursor** installed (that's where
  the skill runs). If you don't have either, install one first — it's free to start.
- **Your CV** as a text-based PDF (a normal exported PDF, not a scan), for the first run.
- *(Optional)* a **LaTeX engine** to turn the output into a PDF locally. Not required —
  you can use the free web option (see [Getting the PDF](#getting-the-pdf)).

No account, API key, or config beyond the one install command below.

## Getting started (step by step)

The full tool runs in **Claude Code or Cursor**. If you only have Claude in the browser
today, see Path B — and the [roadmap](#roadmap).

### A. From scratch with Claude Code (recommended)

1. **Install Claude Code** — <https://claude.com/claude-code> — and sign in with your
   Claude account. *(Cursor works too; the steps are identical.)*
2. **Get the skill and install it:**
   ```bash
   git clone https://github.com/MaTb3a/cv-tailor.git
   cd cv-tailor
   bash install.sh
   ```
   This copies it into `~/.claude/skills/cv-tailor/` (and Cursor). Nothing else to set up.
3. *(Optional, for local PDFs)* install LaTeX: `brew install tectonic`. Skip it and use
   Overleaf instead if you prefer.
4. **Open a chat in Claude Code** and:
   - paste the **job description** (or attach it as a PDF),
   - **first run only** — attach your **CV PDF** (a text PDF, not a scan),
   - type **`build my cv`**.
5. It shows the requirement→fact **mapping and any gaps**. Approve (or edit) — then it
   writes `cv-human.tex`, `cv-ats.tex`, and a **match report** into
   `~/Documents/cv-research/cv-builds/<Company>/`.
6. **Get the PDF** — auto-built if LaTeX is installed; otherwise paste into Overleaf
   (see [Getting the PDF](#getting-the-pdf)).

From the second run on, just paste a new JD and say **`build my cv`** — your profile is
already saved.

### B. If you only have Claude in the browser/app (today)

The skill installs to your local machine, and the browser can't see your local files —
so **it can't run cv-tailor natively yet** (native browser support is on the
[roadmap](#roadmap)). Two options right now:

- **Best:** use **Claude Code** (Path A) for the real, automated, honesty-checked output.
- **Manual stopgap:** open [`templates/cv-human.tex`](templates/cv-human.tex), paste its
  contents into a browser chat, give Claude your real facts, and ask it to fill *that
  exact structure*; then paste the result into [Overleaf](https://overleaf.com) (upload
  `deedy-resume-reversed.cls` + `fonts/`) to compile. You lose the living profile and the
  automatic honesty checks — so **proofread every line yourself**.

## How it works

You give it a job description (and, the first time, your CV). It then:

1. Keeps a **living profile** on your machine — your real roles, bullets, numbers,
   projects, and skills — and merges in anything new you add, so **you never re-upload**.
2. Researches the company, ranks what the job asks for, and **maps each requirement to a
   verified fact** from your profile — flagging gaps instead of faking them.
3. Shows you that mapping to approve, then writes **two CVs**: a polished **human**
   version and a single-column **ATS-safe** version for job portals.
4. Gives you a **decomposed match score** so you can see exactly what to improve.

The more you use it, the smarter it gets — it remembers your style and your wins.

## What you get

Two files, saved under `<your-profile>/cv-builds/<Company>/`:

- **`cv-human.tex`** — a clean, two-column CV for a human to read.
- **`cv-ats.tex`** — a single-column, plain version that job-portal parsers read reliably.

…plus a **match report** so you know where you stand before you apply:

```
Match: 78% (solid — competitive)
  Keyword coverage  82   Content  76   Format  90   Best-practices  74
Strengths: Go · PostgreSQL · gRPC · Kubernetes · observability
Gaps: Rust (nice-to-have) — not on your profile, reported honestly.
```

**Prefer to skip the review step?** By default the tool pauses to show you the mapping
and gaps first. Say **`just build it`** to go straight to the CV.

## The one promise

It will **never make things up.** Every line on your CV comes from your profile. If the
job wants something you don't have, it's listed as a **gap** — not invented. Numbers you
mark as internal/NDA never land on a public CV. If you couldn't defend a line in an
interview, it doesn't ship.

## Where your profile lives

Your profile is **personal data and never lives in this repo.** The tool looks for it,
in order:

1. `$CV_TAILOR_PROFILE_DIR`
2. the pointer file `~/.config/cv-tailor/config`
3. default: `~/Documents/cv-research/`

To use a custom location: `CV_TAILOR_PROFILE_DIR=~/my-cv bash install.sh`.

## Getting the PDF

- **Have LaTeX?** The PDFs are built for you. [`tectonic`](https://tectonic-typesetting.github.io)
  is easiest (one binary, fetches everything): `brew install tectonic`. The ATS CV also
  compiles with plain `pdflatex`.
- **No LaTeX?** Open <https://overleaf.com>, make a blank project, paste the `.tex`
  contents, and click **Recompile**. For the human CV, also upload the
  `deedy-resume-reversed.cls` and `fonts/` the tool placed in your build folder.

## Use it well (efficiency tips)

- **Seed once, reuse forever.** After the first run your profile is saved — next time just
  paste a JD and say `build my cv`, no re-upload.
- **Add wins as they happen** — *"add this: shipped X, cut latency 30%"* — and the profile
  absorbs them for every future CV.
- **Skip the review when you trust it** — say `just build it` to go straight to output.
- **Custom profile location** — `CV_TAILOR_PROFILE_DIR=~/my-cv bash install.sh`.
- **Feed it text PDFs, not scans** — a scanned image can't be read; export a text PDF or
  paste the text.

## What's inside

| Path | Purpose |
|---|---|
| `SKILL.md` | The end-to-end workflow the assistant follows |
| `references/` | Profile schema, scoring rubric, ATS rules, locale presets |
| `templates/` | ATS + human LaTeX templates (+ class and fonts) |
| `fixtures/` | A fake profile + JD to validate the tool end-to-end |
| `docs/` | Design specs and implementation plans |
| `install.sh` | Installer |

## Roadmap

Actively evolving toward being genuinely useful for job seekers worldwide:

- **Now:** living profile · company research · dual ATS/human output · honest match score.
- **Next:** sharper bullet-writing + deeper job-description reading (the "brain" upgrade).
- **Later:** a no-LaTeX / one-click output path, more locales and languages, cover
  letters, application coaching, and a version that runs in the **Claude apps (browser)** —
  not just Claude Code.
