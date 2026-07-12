# cv-tailor — Phase 1 "Brain" upgrade: Writing Standard + Deeper JD Intelligence

- **Date:** 2026-07-07
- **Status:** approved design, ready for implementation plan
- **Scope:** Phase 1 of a phased v2 roadmap (see Roadmap section)

## Goal

Move cv-tailor from *good* to *super-professional*. The current skill is already
strong: decomposed match score, ATS rules grounded in how ATS actually behave, a
thorough living-profile schema, and an honesty engine (evidence ledger +
"say it out loud" test). Phase 1 closes the two gaps that separate honest output
from output that is honest **and wins**:

1. **Writing quality** — the rules exist in `ats-rules.md` but are not
   *operationalized*. Stated rules do not reliably produce great bullets.
2. **Intelligence / matching** — the tool ranks and maps JD requirements but does
   not read *between the lines*, and its keyword score is raw string overlap even
   though it acknowledges ATS use semantic matching.

Both are addressed as **reference-doc authoring + SKILL.md wiring**. There is no
runtime code. The engine is the model reading well-crafted docs, validated against
`fixtures/`.

## Competitive benchmark (2026)

Market scan of the leading tools (Jobscan, Teal, Rezi, Enhancv, Resume Worded) and
2026 best-practice sources. Three shifts every source agreed on, and where we stand:

- **Skills-based screening is now the dominant filter** (>60% of enterprise teams
  filter by required skills before reading job history).
- **Context-aware scoring beat keyword stuffing** — semantic ATS reward keywords in
  substantiated context; 10 rich quantified bullets > 30 listed keywords. *Validates
  our semantic-matching design.*
- **Quantify ~60–70% of bullets** and **mirror the JD's exact phrase**.

**Our moats (no mainstream tool has these):** the honesty engine (evidence ledger +
"say it out loud"), a living profile that learns, dual ATS/human output from one
verified fact set, a decomposed score, and company-research vocabulary mirroring.

**Competitive gaps folded into this Phase 1 (see additions marked ⊕ below):**
- **⊕ B. Missing-keyword list** — match Jobscan's core deliverable: the exact JD
  phrases not yet present + an honest placement suggestion, or a gap flag.
- **⊕ C. Quantification-coverage check** — measure the share of bullets carrying a
  real, *traced* number; flag when low. Honesty-bounded — never invents to hit it.
- **⊕ D. Per-section / per-bullet scoring** — finer feedback than the 4 sub-scores,
  so the user sees exactly what to fix (like Teal / Resume Worded).

Considered but **deferred**: hard/soft skill split (subsumed by B for now);
cover-letter generator and LinkedIn optimization (table stakes for competitors →
Phase 4); tech ATS-vendor map (→ Phase 3). See Roadmap.

## Non-goals (explicitly deferred)

- No new output formats and no no-LaTeX path — **Phase 2**.
- No cover letter / LinkedIn "About" / ATS parse-back — **Phase 4**.
- No gap-coaching (turning gaps into actionable advice) — **Phase 5**.
- No explain-its-reasoning narration — **Phase 5**.
- No runtime/executable code in this phase.

## Design decisions (locked)

| Decision | Choice |
|---|---|
| Sequencing | Phased roadmap; Phase 1 = the "brain" |
| Phase 1 scope | Writing+presentation standard + Deeper JD intelligence + market/honesty additions (B, C, D, a, b) |
| Archetypes | **Light** — steer keyword tiers + emphasis only; bullets always written fresh from the person's own facts, never templated |
| Writing enforcement | **Active craft + one self-critique pass**, then render |
| Spec/doc home | This repo's `docs/superpowers/specs/` (design docs are not personal data) |

---

## Section A — Two new reference docs

### A1. `references/writing-rubric.md` (NEW)

The operationalized writing **and presentation** standard. It is the **HOW**;
`scoring-rubric.md` remains the **CHECK**. Contents:

- **Action-verb bank**, grouped by function so the model can pick precisely:
  built/shipped · improved/optimized · led/drove · fixed/hardened ·
  analyzed/discovered. Role-agnostic.
- **Bullet formula:** XYZ — accomplished **X**, measured by **Y**, by doing **Z**
  — plus explicit variants for when the source has no metric (lead with scope or
  outcome instead of forcing a fake number).
- **"Quantify without inventing"** — the legitimate, non-fabricated sources of
  scale, each with an honest worked example:
  - scope (# systems / platforms / services / users touched)
  - frequency (per-build, daily, per-release)
  - breadth (# teams, # stakeholders, cross-org)
  - duration / tenure
  - before→after (qualitative delta when no number exists)
  - comparative (vs a baseline the source actually supports)
- **Before→after honest rewrites** — a set of weak→strong transformations that
  add **zero** new facts. Each labels what is allowed (rephrasing, surfacing latent
  scale already implied by the source) vs forbidden (inventing numbers, inflating
  seniority/scope). Example:
  - Weak: "Responsible for backend APIs."
  - Strong: "Built 6 REST endpoints powering <feature>, cutting <named> latency."
  - (only if the 6 / the feature / the latency delta already trace to the profile)
- **Summary formula** — role-domain + level + 2–3 proof anchors + explicit target,
  written in the JD's vocabulary. Never generic. Junior/mid/senior variants.
- **Seniority calibration** — junior = breadth, learning, projects; mid =
  ownership, delivery; senior = impact, leadership, ambiguity. Tied to the level
  detected in `jd-analysis.md`.
- **⊕ Quantification-coverage target (C)** — aim for a **real, traced number in
  ~60–70% of bullets**. This is a *ceiling set by the evidence*, never a fabrication
  quota: if the profile lacks a number for a bullet, lead with scope/outcome instead
  (per "quantify without inventing") and leave it unquantified — do NOT invent one to
  hit the target. The craft pass reports the achieved coverage %; the Content
  sub-score flags only *closeable* misses — bullets that had a traceable number
  available but omitted it — and never penalizes a bullet the evidence genuinely
  can't quantify.
- **⊕ Ordering & prominence rubric (a)** — how to *sort* the CV, not just write it
  (directly serves the "priority of presenting" goal):
  - **Section order** by situation: experienced → Experience first; student/new-grad
    or career-changer → Projects/Skills can precede Experience; **Skills placed
    prominently** (top third) when the JD/archetype signals skills-based screening.
  - **Within a section:** most-relevant-to-this-JD first, then most-recent; strongest
    quantified bullet leads each role.
  - **Top-third real estate:** the summary + first role/skills must carry the JD's
    top must-haves — that's the 6-second-scan zone.
  - Honors `preferences.md` section order when the user has set one.

### A2. `references/jd-analysis.md` (NEW)

Deeper JD intelligence. Contents:

- **Light role archetypes** — ~6 families:
  backend/services · systems/low-level · data/ML · infra/DevOps · frontend · non-eng.
  Each lists the keyword families to expect and which experience/skills to
  emphasize. **Steers only — never templates a bullet.** A JD may blend archetypes;
  detect the dominant one and note secondaries.
- **Surface vs hidden requirements** — extract implicit signals the JD does not
  state outright:
  - seniority (inferred from scope/leadership/ambiguity language)
  - the team's real need (from what the JD emphasizes / repeats)
  - culture & tone signals
  - dealbreakers vs nice-to-haves
  - "the one thing this hire must be able to do"
- **Semantic keyword mirroring** — match on **meaning**, not string: recognize
  synonym / related-term families (e.g. "observability" ≈ "monitoring" ≈
  "telemetry") and credit semantic matches in scoring, but **mirror the JD's exact
  surface noun in the bullet** wherever it is truthful (for the human reader and
  strict parsers). Includes worked examples of related-term families.
- **⊕ Missing-keyword list (B)** — the method for producing, at report time, an
  explicit table of the JD's exact keyword phrases **not yet present** on the CV.
  Each row is one of:
  - **placeable** — a verified fact supports it → suggest exactly where to add it
    (which bullet/section) using that fact's real wording; or
  - **gap** — no fact supports it → flag honestly (per the honesty engine), never
    stuffed in. This is Jobscan's core deliverable, made honesty-safe: we never add a
    keyword the profile can't back.

---

## Section B — Workflow wiring (`SKILL.md` + `scoring-rubric.md`)

- **⊕ Step 2 (Ingest & merge) — sanity-challenge (b):** when merging *new* uploaded
  material, don't silently trust it. Flag plausible-but-unverified claims — especially
  round or unsupported numbers ("improved performance by 50%") and seniority/scope
  that the source can't substantiate — and ask the user to confirm, downgrade
  confidence, or cite evidence before it enters the ledger as usable. Closes the
  "honest to the source ≠ objectively true" hole: the tool no longer launders an
  inflated claim just because it appeared on an old CV.
- **Step 4 (Rank JD + keyword tiers):** add archetype detection + surface/hidden
  requirement extraction, referencing `references/jd-analysis.md`. Output still
  feeds the existing must/preferred/nice tiers.
- **Step 5 (Map → facts):** matching becomes **semantic-aware** per
  `jd-analysis.md`. A requirement satisfied by a related-term fact counts as a
  (partial or full) match, not a gap — while the rendered bullet still uses the
  JD's surface noun where truthful.
- **Step 7 becomes Select → Craft → Critique:**
  1. **Select & order** the facts that satisfy the highest-ranked requirements (as
     today, honoring `preferences.md`), applying the **⊕ ordering & prominence
     rubric (a)** to decide section order, within-section order, and top-third
     placement.
  2. **Craft** — rewrite each selected bullet to best form via
     `writing-rubric.md` (verb-first, XYZ, quantify-without-inventing, seniority
     calibration).
  3. **Critique** — one self-critique pass: re-check each bullet against the rubric
     **and** the "say it out loud" honesty gate; revise once. Then proceed to
     render (Step 8, unchanged).
- **`scoring-rubric.md` update:**
  - Keyword sub-score counts **semantic** matches (partial credit for related
    terms), not just exact-string overlap.
  - Content + Best-practices sub-scores explicitly reference `writing-rubric.md`
    as the standard they deduct against.
  - **⊕ (C)** Content sub-score factors in **quantification coverage** — flag when
    the *closeable* share (bullets that had a traceable number but omitted it) is
    high. Never penalizes bullets the evidence genuinely can't quantify.
  - **⊕ (D)** Add a **per-section breakdown** beneath the four sub-scores
    (Summary / Experience / Projects / Skills each scored), and, for any bullet the
    critique pass revised or flagged, a one-line per-bullet note — so the user sees
    exactly what to fix, not just an aggregate.
- **Step 9 (Report) additions:** the match report now also includes
  **⊕ (B)** the missing-keyword table, **⊕ (C)** the quantification-coverage %, and
  **⊕ (D)** the per-section breakdown. The core report format (decomposed score +
  band + strengths + gaps) is preserved; these are additive.

The CONFIRM GATE (Step 6), render (Step 8), and learn (Step 10) are unchanged in
Phase 1.

---

## Section C — Validation & acceptance

- **Fixtures:** add a **second** sample JD of a *different* archetype to `fixtures/`
  so light archetypes are proven to work across domains (the existing sample JD +
  the new one).
- **End-to-end validation:** run the skill on the fixture profile against both
  sample JDs. Acceptance criteria:
  - [ ] Correct archetype detected (dominant + any secondary) for each JD.
  - [ ] Surface **and** hidden requirements surfaced.
  - [ ] Each selected bullet visibly crafted then critiqued (verb-first, XYZ or a
        justified variant, JD noun mirrored where truthful).
  - [ ] **Honesty gate holds** — no fabricated numbers, no `NOT FOUND` /
        `Confidential=Y` figure appears; every line traces to the fixture profile.
  - [ ] Semantic matches credited in the keyword sub-score (a related-term match is
        not scored as a gap).
  - [ ] Decomposed match score reported in the existing format.
  - [ ] **⊕ (B)** Missing-keyword table produced; each row is placeable (with a real
        placement) or an honest gap — **no keyword stuffed in without a backing fact**.
  - [ ] **⊕ (C)** Quantification-coverage % reported; no number was invented to
        raise it.
  - [ ] **⊕ (D)** Per-section breakdown (and per-bullet notes for revised/flagged
        bullets) present in the report.
  - [ ] **⊕ (a)** Section order, within-section order, and top-third placement follow
        the ordering rubric for each JD's situation/archetype (and respect any
        `preferences.md` override).
  - [ ] **⊕ (b)** A seeded unverified/round claim in the ingest fixture is
        *challenged*, not silently merged into the usable ledger.
- Because there is no code, "tests" = these fixture runs plus a read-through of the
  two new reference docs for internal consistency with `ats-rules.md` and
  `scoring-rubric.md` (no contradictions, no duplicated-but-divergent rules).

---

## Roadmap (context for Phase 1)

Committed as of 2026-07-07 — the north star is a tool **many tech job seekers
worldwide** can rely on. Order is recommended, not rigid.

- **Phase 1 (this spec):** Brain — writing standard + JD intelligence, plus the
  market-benchmarked additions B (missing-keyword list), C (quantification coverage),
  D (per-section/bullet scoring), and the presentation additions ⊕a (ordering &
  prominence rubric) and ⊕b (ingestion sanity-challenge).
- **Phase 2 — Reach & ease (the worldwide unlock):** frictionless onboarding + a
  **no-LaTeX output path** (HTML/CSS→PDF or DOCX) so anyone can produce a PDF without
  a TeX install — this is the gate to global use. Bundled with the **Global reach**
  theme: expanded **locale presets** (photo/no-photo, length norms, personal-data
  rules *with warnings*, GDPR/Europass), **multi-language output** (render in the JD's
  language), and **ESL-friendly polish** (fix idiom, stay ATS-safe + human). Biggest
  architecture decision (stay LaTeX vs add a no-LaTeX engine) is made here.
- **Phase 3 — Tech depth:** expanded **tech archetypes + junior→staff leveling**
  calibration (SDE I/II/III, L3–L6), honest **GitHub/portfolio import** (pull verified
  repos/contributions into the profile), and a **tech ATS-vendor map**
  (Greenhouse/Lever/Ashby vs Workday quirks — supersedes the earlier per-ATS pack G).
- **Phase 4 — Output reach:** **cover-letter generator (E)** + **LinkedIn
  "About"/headline (F)** (table stakes for competitors), more templates, and
  **ATS parse-back verification** (render → parse the PDF back → confirm keywords/text
  survived; turns "believed ATS-safe" into "verified").
- **Phase 5 — Coaching (generator → coach):** **recruiter 6-second-scan simulation**
  (what a human sees in the top third), **gap-coaching** (transferable framing,
  bridgeable vs dealbreaker, what to say in cover letter/interview), **interview-
  question prep** from the JD, and **explain-my-score / how-to-improve** narration.
- **Phase 6 — Run everywhere (claude.ai Skill):** package cv-tailor as a Claude Skill
  usable in the claude.ai apps, not just Claude Code/Cursor. Bundles SKILL.md +
  references + templates + `.cls` + fonts. **Profile model = a claude.ai Project**
  (persistent knowledge; the skill emits an updated profile file for the user to
  re-save when it learns). **PDF** = emit `.tex` as downloads → Overleaf (assume no
  in-browser LaTeX). Note the privacy shift: the profile then lives in Anthropic's
  cloud, not just locally. Orthogonal to the feature phases — can be pulled forward
  once Phase 1 ships.
- **Candidate (unscheduled):** hard/soft skill split (A) if B proves insufficient for
  skills-based screening.

Each phase gets its own spec → plan → implementation cycle. This spec covers Phase 1
only.

## Files touched in Phase 1

| File | Change |
|---|---|
| `references/writing-rubric.md` | NEW — writing + presentation; incl. ⊕C quantification-coverage target, ⊕a ordering & prominence rubric |
| `references/jd-analysis.md` | NEW — incl. ⊕B missing-keyword-list method |
| `references/scoring-rubric.md` | Semantic keyword credit; reference writing-rubric; ⊕C coverage in Content; ⊕D per-section/bullet breakdown |
| `SKILL.md` | ⊕b Step 2 sanity-challenge; Steps 4, 5, 7 wiring (7 now Select&order); Step 9 report gains ⊕B/⊕C/⊕D; File-reference table adds the two new docs |
| `fixtures/` | Add a second sample JD of a different archetype; seed one unverified/round claim to exercise ⊕b |
