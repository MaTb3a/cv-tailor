---
name: cv-tailor
description: >
  Use when the user wants a CV / résumé / resume tailored to a specific job — they
  paste or attach a job description and say "build cv", "build my cv", "tailor cv",
  "tailor my cv", or "cv", or attach CV/résumé PDF(s). Also use when they want to
  add to or correct their career profile, or ask how well they match a role. Covers
  CV writing, ATS optimization, and match scoring. Never fabricates facts.
---

# CV Tailor

Tailor a CV to a specific job using ONLY the user's verified facts. This tool keeps
a **living career profile** on disk, so after the first run the user never
re-uploads — it reads the profile, tailors, and learns from each run. Its core
value is **honesty**: every line traces to a source, and gaps are reported, never
faked.

## HARD RULES — non-negotiable

1. **Trace every line to the profile.** Every metric, date, title, employer,
   skill, and project on a generated CV must come from `master-profile.md` /
   `evidence-ledger.md` or something the user says in chat (which is then merged
   in). Not in the source ⇒ not on the CV.
2. **Never invent, inflate, or round up.** No fabricated numbers, seniority,
   tenure, tech, or outcomes. Don't upgrade "familiar with" to "expert in".
3. **Gaps are reported, not faked** (see the match report).
4. **"Say it out loud" test** on every bullet — if the user couldn't defend the
   sentence in an interview, soften it to what the source supports or cut it.
5. **Honesty flags win.** Never place a figure flagged `NOT FOUND`, and never
   place a `Confidential=Y` (NDA/internal) figure on a public/portal CV.
6. **One page** unless the locale preset allows more. Trim order: certs → extras
   → least-relevant projects → least-relevant older bullets.
7. **Privacy.** The profile is personal data. NEVER write profile content or
   generated CVs into this skill's repo. They live in the profile directory only.

## Step 0 — Locate the profile

Resolve the profile directory, in order:
1. `$CV_TAILOR_PROFILE_DIR`
2. pointer file `~/.config/cv-tailor/config` (a single line: the path)
3. default `~/Documents/cv-research/`

**Bootstrap (first run / empty profile):** if the directory or `master-profile.md`
is missing, create the directory and the four skeleton files from
`references/profile-schema.md`, then ask the user to attach their CV(s) so the
profile can be seeded (Step 2). Don't proceed to tailoring with an empty profile.

## Workflow

Run in order. **Step 6 is a STOP gate** (unless the user opted into the fast path).

```
0  Locate profile (bootstrap if empty)
1  Collect inputs: JD (required) + any NEW CV/notes (optional)
2  Ingest & MERGE new material into the profile (never invent)
3  Research the company (public web)
4  Rank JD requirements + keyword tiers (must=3 / preferred=2 / nice=1)
5  Map each requirement → verified fact (matched/partial/gap) + defensibility check
6  CONFIRM GATE — show brief + ranking + mapping + gaps + provisional score → WAIT
7  Select content (honor preferences.md)
8  Render dual output (cv-ats.tex + cv-human.tex) → compile → self-check
9  Report decomposed match score + strengths + gaps + file paths
10 Learn: update preferences.md, evidence-ledger.md, applications.md
```

### Step 1 — Collect inputs
The **job description** is required (pasted text or PDF). A CV upload is optional
once the profile exists. If a provided PDF has no extractable text (scanned), say
so and ask for a text PDF or pasted text — don't guess its contents.

### Step 2 — Ingest & merge
If the user provided new material, extract it and merge into the profile:
- Add new roles/bullets/projects/skills to `master-profile.md`; **dedupe** against
  existing entries, keeping the richest accurate version.
- Add each new metric to `evidence-ledger.md` with a confidence and source trace.
- **Conflicts** (a new value disagrees with an existing fact) are surfaced to the
  user, never silently overwritten. Append to the `Corrections` list only with the
  user's confirmation.
With no new material, just load the existing profile.

### Step 3 — Research the company (public web)
A tight brief (5–8 bullets): division/team that owns the role, products & public
tech stack, exact vocabulary to mirror, likely ATS (Workday/Greenhouse/…; assume
strict if unknown), and any relevant public signal. **Public sources only.**

### Step 4 — Rank JD + keyword tiers
Ranked list, most-emphasized first. Tag each requirement **must-have (3) /
preferred (2) / nice-to-have (1)** and note the exact ATS keyword (the JD's own
noun). Capture Company (folder-safe), role type, seniority, stack. Keywords go
**in context inside real bullets**, never a stuffed list (see references/ats-rules.md).

### Step 5 — Map → facts, flag gaps
Build a table: **requirement → verified fact (source) → status** (matched 1.0 /
partial 0.5 / gap 0.0). Run the "say it out loud" check on candidate bullets.
Compute the provisional decomposed score (references/scoring-rubric.md).

### Step 6 — CONFIRM GATE (default ON)
Show the user: company brief, ranked requirements, the mapping table, the explicit
gap list, defensibility flags, and the provisional score. **Wait for approval or
edits before writing any LaTeX.**
**Fast path:** if the user said "just build it" / "no confirm" (now or in
`preferences.md`), skip the wait and go straight to Step 7.

### Step 7 — Select content
Choose facts that satisfy the highest-ranked requirements, honoring
`preferences.md` (tone, spelling, section order, template choice, locale preset —
references/locale-presets.md). Summary names the role's domain in the JD's
vocabulary. Weight depth by real tenure/substance, not only topical relevance.

### Step 8 — Render dual output
Create `<profile-dir>/cv-builds/<Company>/`. Produce BOTH, from the **same**
verified content (facts identical; only layout differs):
- **`cv-ats.tex`** (portal-facing) — copy `templates/cv-ats.tex`, fill `%%TOKENS%%`.
- **`cv-human.tex`** (human-facing) — copy `templates/cv-human.tex` **and**
  `templates/deedy-resume-reversed.cls` **and** `templates/fonts/` into the folder,
  then fill `%%TOKENS%%`.
Delete any whole section the profile can't support (never leave an empty heading or
a leftover `%%...%%`). Escape LaTeX specials in inserted text: `& % $ # _ { } ~ ^ \`.

Compile from inside the folder with the first engine present:
`tectonic <file>.tex` → `pdflatex -interaction=nonstopmode` → `xelatex` /
`latexmk -pdf`. `cv-human.tex` needs a XeLaTeX-class engine (tectonic or xelatex).
If a compile fails, read the log and fix (usually an unescaped special char). If NO
engine is installed, skip compiling and tell the user to paste the `.tex` into
https://overleaf.com and Recompile. Verify each PDF is one page; if it overflows,
trim per Hard Rule 6 and recompile.

### Step 9 — Report
Write `<profile-dir>/cv-builds/<Company>/match-report.md` and report in chat using
the format in references/scoring-rubric.md: decomposed score + band, one-line fit
summary, strengths (top matched must-haves), gaps (missing must-haves first), and
full file paths (both `.tex`, the PDFs if compiled, the report). If not compiled,
give the one-line Overleaf instruction. **Enforce the hard gates** — if any line is
untraceable, any `NOT FOUND`/confidential figure slipped in, or any bullet fails
the defensibility test, fix it before reporting.

### Step 10 — Learn
Persist what this run taught the tool:
- `preferences.md` — template/tone/spelling/order choices and any edits the user
  made; correction phrasings.
- `evidence-ledger.md` — any new figures with confidence + trace.
- `applications.md` — append a row: date, company, role, JD link, score, output
  path, status `applied`.

## Self-check (before reporting)
Run the checklist in references/ats-rules.md (single-column ATS, contact in body,
standard headings, consistent dates, keywords in context not stuffed, one page,
every line traceable, every bullet defensible, compiles clean).

## File reference

| Path | Purpose |
|---|---|
| `SKILL.md` | This workflow |
| `references/profile-schema.md` | The four profile files + fields (canonical) |
| `references/scoring-rubric.md` | Decomposed match score + bands + hard gates |
| `references/ats-rules.md` | ATS-safety + CV best practices + self-check |
| `references/locale-presets.md` | Country presets (length/photo/dates) |
| `templates/cv-ats.tex` | Single-column ATS-safe template (pdflatex/tectonic) |
| `templates/cv-human.tex` + `deedy-resume-reversed.cls` + `fonts/` | Two-column human template (XeLaTeX/tectonic) |
| `fixtures/` | Sample profile + JD to validate the skill end-to-end |
| `<profile-dir>/` | The user's living profile + `cv-builds/<Company>/` outputs (NEVER in this repo) |
