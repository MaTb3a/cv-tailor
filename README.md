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

## 60-second quickstart

```bash
# 1. Get the skill
git clone https://github.com/MaTb3a/cv-tailor.git
cd cv-tailor

# 2. Install it into Claude Code and Cursor
bash install.sh
```

Then, **in a chat**:

1. **Paste the job description** (or attach it as a PDF).
2. **First run only:** attach your CV PDF so it can learn your background.
3. Type **`build my cv`**.

That's it. It shows you the plan, you approve, and it writes your CV.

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

## Tips

- Uploaded PDFs need **selectable text** (a normal exported CV). A scanned image can't be
  read — export a text PDF or paste the text.
- Add new wins anytime — *"add this: shipped X, cut latency 30%"* — and the profile
  absorbs them for every future CV.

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
  letters, and application coaching.
