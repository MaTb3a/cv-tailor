---
name: cv-tailor
description: >
  Tailor a 1-page CV to a specific job description from the user's OWN uploaded
  material. The user attaches one or more existing CV/résumé PDFs plus a job
  description (pasted text or PDF). The skill scans the PDFs into a verified
  fact base, ranks the JD requirements, selects and rephrases ONLY real facts
  to fit the role, fills a portable single-column LaTeX template (compiles with
  pdflatex / Overleaf), and ends with an overall summary plus a weighted
  match percentage and a list of gaps. It never invents skills, numbers, or
  experience the source CVs do not contain. Shareable: contains no personal
  data and works for anyone.
  Trigger: user uploads/points to CV PDF(s) + a job description and says
  "build cv", "tailor cv", "tailor my cv", or "build my cv".
---

# CV Tailor

Tailor a one-page CV to a job description using only the user's own uploaded CV(s).
Designed to be shared across a team: no hardcoded personal data, minimal setup.

## Trigger

User provides **(a)** one or more existing CV/résumé PDFs and **(b)** a job
description (pasted text or a PDF), with a signal like "build cv", "tailor cv",
"build my cv", or "tailor my cv".

---

## HARD RULES — NON-NEGOTIABLE

1. **Trace every line to the source.** Every fact on the generated CV — every
   metric, date, title, employer, skill, project — MUST come from the uploaded
   CV PDF(s) or the user's chat messages. If it is not in the source, it does
   not go on the CV. No exceptions.
2. **Never invent, inflate, or round up.** Do not fabricate numbers, seniority,
   tenure, technologies, or outcomes. Do not "round" a metric. Do not upgrade
   "familiar with" into "expert in".
3. **Gaps are reported, not faked.** When the JD asks for something the source
   CVs don't support, list it as a gap in the match report. Never paper over it
   with vague filler.
4. **Generate nothing not required.** Output only the tailored CV, the match
   report, and (if possible) the compiled PDF. Do not add cover letters, extra
   files, advice docs, or sections the JD does not need and the source does not
   support. No filler to "fill the page" — a clean shorter section beats padding.
5. **One page, always.** If content overflows, trim lowest-priority material in
   this order: certifications → extras/awards → least-relevant projects →
   least-relevant older bullets. Never shrink fonts/margins below the template.
6. **Honest framing of adjacent skills.** Frame a skill at the depth the source
   supports (exposure / coursework / project / production). Never present an
   adjacent or one-off skill as production depth unless the source says so.

---

## WORKFLOW — run end-to-end in ONE shot (no mid-way stop)

```
Step 1  Collect inputs (CV PDFs + JD)
Step 2  Scan the PDFs  → extract text
Step 3  Build the verified FACT BASE (merge all CVs)
Step 4  Read + RANK the JD requirements (+ ATS keywords)
Step 5  MAP each requirement → a verified fact; mark matched / partial / gap
Step 6  Select + rephrase content (verified facts only)
Step 7  Fill the LaTeX template → write cv.tex (1 page)
Step 8  Self-check (1 page, ATS, every line traceable) + compile to PDF
Step 9  Write match-report.md + report summary & match % in chat
```

Only pause if a required input is missing or a PDF has no extractable text
(see Step 2). Otherwise complete all steps without stopping.

---

## Step 1 — Collect inputs

Confirm you have:
- **At least one CV/résumé PDF** (the user attaches it in chat or gives a folder/path).
- **A job description** (pasted text or a PDF).

If either is missing, ask for it once, then continue. If multiple CVs are
provided, use them all (Step 3 merges them).

---

## Step 2 — Scan the PDFs

Read each CV PDF with the file Read tool (it extracts selectable text from PDFs).
Also read the JD if it was provided as a PDF.

- If a PDF returns **empty or garbled** text, it is likely a scanned image.
  Tell the user that file could not be read and ask for a text-based PDF or
  pasted text. Do not guess its contents.

---

## Step 3 — Build the verified fact base

From the extracted text, assemble a structured pool of the user's REAL facts:
- **Identity & contact:** name, email, phone, links (LinkedIn/GitHub/site), location.
- **Experience:** each role → title, employer, dates, location, bullets + metrics.
- **Projects:** name, stack, one-line outcome.
- **Skills:** grouped (languages / backend / infra / systems / tools / domain).
- **Education, certifications, competitive/awards, languages.**

Merge duplicates across multiple CVs into the richest accurate version. Keep the
strongest wording, but never combine two facts into a claim neither CV made.
This fact base is the ONLY source allowed for the CV.

---

## Step 4 — Read + rank the JD requirements

Produce a ranked list (most-emphasized first). For each requirement capture:
- the requirement in the JD's own words,
- **must-have** vs **nice-to-have**,
- the exact **ATS keyword(s)** to mirror (noun forms, e.g. "real-time audio",
  "Kubernetes", "CI/CD", "REST API").

Also note: **Company** (folder-safe name), **role type**, **seniority level**,
**stack mentioned**. Mirror the JD's exact noun where it is truthful; pair each
acronym with its expansion once; keywords must appear inside real bullets, never
as a stuffed list.

---

## Step 5 — Map requirements → verified facts

Build a table: **JD requirement → matching fact from the fact base → status**,
where status is **matched** (1.0), **partial** (0.5), or **gap** (0.0).
For every gap, say so plainly. This table drives both content selection and the
match percentage.

### Match percentage (transparent, weighted)
- Weight: **must-have = 3**, **nice-to-have = 1**.
- `score % = round( Σ(weight × status) / Σ(weight) × 100 )`.
- Bands: **≥80** strong · **60–79** solid · **40–59** stretch · **<40** weak.

---

## Step 6 — Select + rephrase content

Choose the facts that best satisfy the highest-ranked requirements:
- **Summary:** 2–3 lines, name the role's domain, use the JD's vocabulary —
  built only from real facts.
- **Experience:** keep the most relevant roles; pick the bullets that hit
  ranked requirements. Rephrase for clarity and JD vocabulary, but never change
  the underlying fact, number, or scope.
- **Projects:** include only if present in the source; pick the 2–3 most relevant.
- **Skills:** lead with what the JD cares about; drop irrelevant rows.
- **Education / certs / extras:** include only if in the source AND useful;
  drop to save space per Hard Rule 5.

Bullet style: action verb first; outcome a non-specialist understands; XYZ
(did X, measured by Y, via Z) when the source supports it.

---

## Step 7 — Fill the LaTeX template

1. Create the output folder: `./cv-output/<Company>/` (relative to where the
   session runs; `<Company>` = folder-safe name from Step 4).
2. Copy `templates/cv-template.tex` (next to this skill) to `cv.tex` there.
3. Replace every `%%PLACEHOLDER%%` with the selected content. **Delete any whole
   section** with no supporting facts (e.g. remove the Projects section entirely
   if the source CVs list none) — never leave an empty heading or a placeholder.

Placeholder cheatsheet (LaTeX to emit):

```latex
%%NAME%%      Jane Doe
%%CONTACT%%   jane@example.com \quad \href{https://linkedin.com/in/janedoe}{linkedin.com/in/janedoe} \quad Berlin, Germany
%%SUMMARY%%   Backend engineer with 4 years building ... (2–3 lines, no bullets)

%%EXPERIENCE%%
\jobheader{Senior Backend Engineer}{Acme GmbH · Berlin}{2022}{Present}
\begin{itemize}
  \item Built ... that ... reducing ... by 30\% (only if 30\% is in the source).
\end{itemize}
\vspace{4pt}

%%PROJECTS%%
\projheader{ProjectName}{Go · PostgreSQL · Docker}
\begin{itemize}
  \item One tight sentence: what it does + outcome.
\end{itemize}
\vspace{4pt}

%%SKILLS%%
  \textbf{Languages} & Go, Python, TypeScript \\[2pt]
  \textbf{Backend}   & REST APIs, PostgreSQL, gRPC \\[2pt]
  \textbf{Infra}     & Docker, Kubernetes, CI/CD \\

%%EDUCATION%%
\noindent\textbf{Technical University of Berlin} \hfill \textit{2018}\\
B.Sc. in Computer Science

%%EXTRAS%%
\section{Certifications}
\begin{itemize}
  \item AWS Certified Solutions Architect — Associate (2023)
\end{itemize}
```

Escape LaTeX special characters in all inserted text: `& % $ # _ { } ~ ^ \`.

---

## Step 8 — Self-check + compile

Checklist (must all pass before reporting):
- [ ] Every line on the CV traces to the fact base (Hard Rule 1).
- [ ] No invented or rounded numbers; no upgraded seniority/skill depth.
- [ ] Every must-have JD keyword that is truthful appears in context.
- [ ] Acronyms paired with expansion once.
- [ ] No empty sections / leftover `%%...%%` placeholders.
- [ ] Fits on **one page**.

Compile from inside `./cv-output/<Company>/` using whichever engine is installed
(check in this order, use the first one found):
- `tectonic cv.tex`  (preferred when present — single binary, auto-fetches packages)
- `pdflatex -interaction=nonstopmode cv.tex`
- `latexmk -pdf cv.tex`

- If compilation fails, read the log, fix the `.tex`, recompile (the cause is
  almost always an unescaped special character — see Step 7).
- If NO LaTeX engine is installed, skip compiling and tell the user they can
  paste `cv.tex` into https://overleaf.com and click Recompile (no setup needed).

Verify the result is a single page; if it overflows, trim per Hard Rule 5 and
recompile.

---

## Step 9 — Write the match report + report to user

Write `./cv-output/<Company>/match-report.md` containing:
- **Match: NN% — <band>** (one line).
- **Summary:** 2–4 sentences on overall fit.
- **Requirement breakdown:** a table of JD requirement → matched / partial / gap
  → which CV fact covers it.
- **Gaps:** the missing must-haves and nice-to-haves, listed plainly.
- **Notes:** anything trimmed for the 1-page limit or any unreadable PDF.

Then in chat, report concisely:
1. **Match: NN% (<band>)**
2. One-line **summary** of fit.
3. **Strengths** (top matched requirements).
4. **Gaps** (missing must-haves first).
5. **Files saved:** full paths to `cv.tex`, the PDF (if compiled), and `match-report.md`.
6. If not compiled: the one-line Overleaf instruction.

---

## CV best practices (baked into every output)

- Outcome first — lead each bullet with a result a non-specialist recruiter gets.
- Weight by substance: depth should match real tenure/contribution, not only
  topical relevance.
- Action verb first (Built / Led / Shipped / Designed / Reduced / Automated).
- Numbers anchor bullets — and every number traces to the source CV.
- Mirror the JD's exact noun where truthful. No jargon without context.
- Human tone: no passive voice, no "responsible for", no "assisted with".

---

## File reference

| Path | Purpose |
|---|---|
| `SKILL.md` | This workflow |
| `templates/cv-template.tex` | Portable single-column 1-page template (pdflatex/Overleaf) |
| `./cv-output/<Company>/cv.tex` | Generated tailored CV (per run) |
| `./cv-output/<Company>/cv.pdf` | Compiled PDF (if a LaTeX engine is present) |
| `./cv-output/<Company>/match-report.md` | Match %, summary, requirement breakdown, gaps |
