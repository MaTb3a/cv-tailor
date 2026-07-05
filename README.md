# CV Tailor

Tailor a clean, 1-page CV to any job — from your own existing CV. Built to be
shared with a team. No personal data is stored in this skill.

## What it does

You give it your current CV and a job description. It rewrites your CV to fit
that job (using only your real experience), then tells you how well you match
and what you're missing.

## Setup (once)

Copy this `cv-tailor/` folder into your skills directory:

- **Cursor:** `~/.cursor/skills-cursor/cv-tailor/`
- **Claude Code:** `~/.claude/skills/cv-tailor/`

That's it. Nothing to configure, no profile to fill in.

## How to use (every time)

In a chat:

1. **Attach your CV** as a PDF (one file, or several if you have multiple versions).
2. **Paste the job description** (or attach it as a PDF too).
3. Type: **"build my cv"**

You'll get back:

- a tailored **1-page CV** (`cv.tex`, plus a `cv.pdf` if LaTeX is installed),
- a **match report** with an overall **match %**, your strengths, and your gaps.

Files are saved in `./cv-output/<Company>/`.

## Getting the PDF

If LaTeX is installed on your machine, the PDF is built for you automatically.

If not, open <https://overleaf.com>, create a blank project, paste the contents
of `cv.tex`, and click **Recompile**. No installation needed.

## The one promise

It will **never make things up**. Every line on your new CV comes from the CV
you uploaded. If the job wants something you don't have, it tells you — it
doesn't fake it.

## Tip

Your uploaded PDF must have **selectable text** (a normal exported CV). A
scanned image of a CV can't be read; export or save a text PDF instead.
