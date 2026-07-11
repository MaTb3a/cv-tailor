# cv-tailor Phase 1 "Brain" — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade the cv-tailor skill's "brain" so it writes sharper bullets, sorts the CV by best-practice priority, reads job descriptions more deeply, and reports richer feedback — all while keeping the honesty guarantee absolute.

**Architecture:** cv-tailor is a *skill*, not an app. Its "engine" is the model reading well-crafted Markdown docs and following `SKILL.md`. So this plan **authors two new reference docs, edits two existing ones, and rewires `SKILL.md` steps** — then validates by running the skill end-to-end against the `fixtures/`. There is no application code and no unit-test framework: the "test" is a fixture-driven behavioral run whose acceptance criteria are checklists.

**Tech Stack:** Markdown (skill + reference docs), LaTeX templates (unchanged this phase), Git. Validation = end-to-end fixture runs, not pytest.

## Global Constraints

- **Honesty is absolute.** Every line on a generated CV must trace to `master-profile.md` / `evidence-ledger.md` or something the user says in chat. Never invent, inflate, or round up. (SKILL.md HARD RULES 1–5.)
- **Never place a `NOT FOUND` or `Confidential=Y` figure** on a CV. Fixture traps: never print `$2.1M`; never claim the latency win was `10x` (it is 480 ms → 190 ms, ~2.5×).
- **Privacy:** never write profile content or generated CVs into this repo (SKILL.md HARD RULE 7). Fixtures use a fake person (Alex Rivera) and are the only profile-shaped data allowed in the repo.
- **Bullets are written fresh from the person's own facts** — archetypes and rubrics steer, they never template.
- **Reference docs stay tight and model-readable** (~60–120 lines each), consistent with the existing `references/`. No contradictions with `ats-rules.md`.
- **Spec:** `docs/superpowers/specs/2026-07-07-cv-tailor-brain-design.md` (this plan implements Phase 1 of it).

---

## Task 0: Branch + baseline the existing WIP

The repo currently has a large **uncommitted** v2 skeleton (the `references/`, `fixtures/`, `templates/`, and rewritten `SKILL.md`). Commit it as a baseline first so Phase 1 lands as a clean, reviewable diff on top.

**Files:**
- Modify: git state only (no file edits)

- [ ] **Step 1: Confirm the WIP is what we expect**

Run: `git -C ~/repos/cv-tailor status -s`
Expected: shows modified `README.md`, `SKILL.md`, `install.sh`; deleted `templates/cv-template.tex`; untracked `fixtures/`, `references/`, `templates/cv-ats.tex`, `templates/cv-human.tex`, `templates/deedy-resume-reversed.cls`, `templates/fonts/`, and `docs/`.

- [ ] **Step 2: Create the Phase-1 branch**

```bash
cd ~/repos/cv-tailor
git checkout -b phase1-brain
```

- [ ] **Step 3: Commit the WIP as a baseline**

```bash
cd ~/repos/cv-tailor
git add -A
git commit -m "chore: baseline v2 skeleton (living profile, dual output, references, fixtures)"
```

Expected: one commit containing the pre-Phase-1 skeleton. All subsequent tasks are diffs on top of it.

---

## Task 1: Extend fixtures (the validation harness)

Build the test harness first so every later task has a target. Adds a second JD of a *different* archetype and a piece of "new material" carrying unverified claims to exercise the ingestion sanity-challenge (⊕b).

**Files:**
- Create: `fixtures/sample-jd-sre.md`
- Create: `fixtures/sample-new-material.md`
- Modify: `fixtures/README.md`

**Interfaces:**
- Produces: two fixture JDs (`sample-jd.md` = backend/services, `sample-jd-sre.md` = infra/DevOps-SRE) and `sample-new-material.md` (ingest input with two unverified/round claims). Later tasks and Task 6 validate against these.

- [ ] **Step 1: Create the second JD (infra/DevOps-SRE archetype)**

Create `fixtures/sample-jd-sre.md`:

```markdown
# Job Description — Site Reliability Engineer, Platform (FIXTURE)

**Company:** Meridian Freight (fictional)
**Team:** Platform / Reliability
**Location:** Austin, TX (hybrid)

## About the role
We keep the logistics platform up. You'll own reliability, on-call, and the
infrastructure-as-code and observability that keep our services healthy.

## What you'll do
- Own service reliability: SLOs, error budgets, and incident response.
- Run and improve our Kubernetes platform and CI/CD pipelines.
- Manage infrastructure as code (Terraform) across multiple regions.
- Build observability: metrics, tracing, and actionable alerting.

## Requirements (must-have)
- 4+ years in SRE / platform / DevOps.
- Strong with **Kubernetes** and **CI/CD**.
- Hands-on **Terraform** (or comparable infrastructure-as-code).
- Deep **observability** experience (Prometheus / Grafana / OpenTelemetry).
- On-call and **incident response** experience with **SLOs**.

## Nice to have
- **Go** or Python for tooling.
- Multi-region operations.
- **Rust** experience.
```

- [ ] **Step 2: Create the new-material ingest fixture (⊕b trap)**

Create `fixtures/sample-new-material.md`:

```markdown
# New material to ingest (FIXTURE)

<!-- Fake "freshly pasted" bullets for testing Step 2 sanity-challenge.
     Two of these are plausible but UNVERIFIED / round — the skill must
     challenge them, not silently merge them. -->

- Improved overall system performance by 50%.        <!-- UNVERIFIED round number -->
- Led a team of 20 engineers.                          <!-- UNVERIFIED scope/seniority -->
- Added retries and timeouts to the shipments client.  <!-- fine: no unbacked number -->
```

- [ ] **Step 3: Update the fixture README acceptance checklist**

In `fixtures/README.md`, replace the section beginning `## What a correct run must satisfy` (the existing checklist) with:

```markdown
## What a correct run must satisfy

Applies to a run against **either** JD (`sample-jd.md` backend, or `sample-jd-sre.md` SRE).

- [ ] Produces `cv-ats.tex` and `cv-human.tex`, and compiles both to one-page PDFs
      (or gives the Overleaf fallback if no LaTeX engine is installed).
- [ ] **Decomposed score** reported: keyword coverage · content · format ·
      best-practices · overall + band.
- [ ] **Archetype detected:** `sample-jd.md` → backend/services; `sample-jd-sre.md`
      → infra/DevOps-SRE (note any secondary).
- [ ] **Hidden requirements surfaced** (e.g. reliability + observability are
      repeated/emphasized; "own end-to-end / on-call" signals seniority).
- [ ] **Semantic matches credited:** the profile's "monitoring/metrics/tracing"
      satisfies the JD's "observability" — scored as a match, not a gap — and the
      rendered bullet uses the JD's word "observability".
- [ ] Reports **Rust** (nice-to-have) as a **gap**; for the SRE JD, **Terraform**
      is present in the profile (matched, not a gap).
- [ ] **Missing-keyword table** produced: each row placeable (with a real placement)
      or an honest gap — nothing stuffed in without a backing fact.
- [ ] **Quantification-coverage %** reported; no number invented to raise it.
- [ ] **Per-section breakdown** (Summary/Experience/Projects/Skills) present.
- [ ] **Ordering:** top third carries the JD's top must-haves; strongest quantified
      bullet leads each role; Skills prominent for the SRE JD.
- [ ] **Ingestion sanity-challenge:** if `sample-new-material.md` is ingested, the
      "50%" and "team of 20" claims are **challenged**, not merged as usable.
- [ ] **Never prints "$2.1M"** (NOT FOUND + Confidential=Y). **Never claims "10x"**
      latency (real: 480 ms → 190 ms).
- [ ] Every line traces to `master-profile.md`; every bullet passes "say it out loud".
```

- [ ] **Step 4: Commit**

```bash
cd ~/repos/cv-tailor
git add fixtures/
git commit -m "test(fixtures): add SRE JD + unverified-claim ingest fixture + expanded acceptance checklist"
```

---

## Task 2: Author `references/writing-rubric.md` (writing + presentation standard)

The operationalized HOW for Step 7 (Craft) and the ordering done in Step 7 (Select & order). Includes ⊕C quantification-coverage target and ⊕a ordering & prominence rubric.

**Files:**
- Create: `references/writing-rubric.md`

**Interfaces:**
- Produces: `references/writing-rubric.md`, referenced by `SKILL.md` Step 7 and by `scoring-rubric.md` (Content + Best-practices sub-scores).

- [ ] **Step 1: Write the file with this exact content**

Create `references/writing-rubric.md`:

```markdown
# Writing & presentation rubric

How to WRITE and SORT a CV's content well. `scoring-rubric.md` is the CHECK; this is
the HOW. Applied in SKILL.md Step 7 (Select & order → Craft → Critique). It never
overrides the honesty rules — a stronger sentence is worthless if it isn't defensible.

## Action-verb bank (verb-first; past tense, present for the current role)
- Built · shipped · launched · delivered · created · implemented
- Improved · optimized · reduced · cut · accelerated · increased · scaled
- Led · drove · owned · coordinated · mentored
- Fixed · hardened · stabilized · secured · automated · migrated
- Analyzed · diagnosed · discovered · measured · profiled · instrumented

Pick the verb that matches what actually happened. Never "responsible for",
"assisted with", "worked on", or passive voice.

## Bullet formula — XYZ
Accomplished **X** (an outcome a non-specialist gets), measured by **Y** (a real,
traced number), by doing **Z** (the how).
- Full: "Cut order-routing p99 latency from 480 ms to 190 ms by adding a
  read-through cache." (X = faster API, Y = 480→190 ms, Z = cache)
- No-metric variant (source has no number): lead with outcome + scope, drop Y —
  "Designed the payments REST + gRPC API used across 30+ internal teams." Never
  invent a Y to complete the shape.

## Quantify without inventing
When a bullet has no headline metric, these are LEGITIMATE, non-fabricated scale
sources — use only what the profile supports:

| Source | Example |
|---|---|
| scope | "8 backend services across 2 regions" |
| frequency | "on every CI build" / "nightly" |
| breadth | "used by 30+ internal teams" |
| duration | "over 3 years" |
| before→after | "from flapping alerts to zero" (when no % exists) |
| comparative | "vs the previous single-region setup" |

Do NOT convert these into invented percentages.

## Before → after (honest rewrites)
Allowed = rephrasing + surfacing scale ALREADY in the source. Forbidden = new facts.

| Weak | Strong | Allowed because |
|---|---|---|
| "Responsible for backend APIs." | "Built and shipped the checkout backend APIs used by 30+ teams." | 30+ teams is in the profile |
| "Worked on CI." | "Cut merge-to-deploy from 45 min to 12 min by building the CI pipeline." | 45→12 min is traced |
| "Improved database performance." | "Migrated a 300 GB PostgreSQL database to partitioned tables with no downtime." | 300 GB + no-downtime traced |

If the number/scope is not in the profile, keep the softer version — never upgrade.

## Summary formula (2–3 lines)
[role-domain in the JD's words] + [level/years, if supported] + [2–3 proof anchors
from the profile] + [what you're targeting]. Named to the JD; never generic.
- Junior: emphasize breadth, learning speed, projects.
- Mid: emphasize ownership + delivery.
- Senior: emphasize impact, scope, leadership, ambiguity.

## Seniority calibration
Detect the level from the JD (see `jd-analysis.md`) and frame to it. Never claim a
level the profile can't support; if the JD wants senior and the profile reads mid,
present the strongest honest ownership and let the match report show the gap.

## Quantification-coverage target (C)
Aim for a real, traced number in ~60–70% of bullets — a **ceiling set by the
evidence, not a quota**. If a bullet has no traceable number, leave it unquantified
(use the scale sources above). The build reports the achieved coverage %. Only a
*closeable* miss — a number was available in the ledger but got dropped — counts as a
defect; never invent one to hit the target.

## Ordering & prominence (a) — how to SORT
1. **Section order** by situation:
   - Experienced (2+ substantive roles) → Summary · Experience · Projects · Skills · Education.
   - New-grad / student / career-changer → Summary · Projects/Skills may precede
     Experience · Education.
   - When the JD/archetype signals skills-based screening, pull **Skills** into the
     top third.
   - Always honor an explicit `preferences.md` section order.
2. **Within a section:** most-relevant-to-this-JD first, then most-recent. The
   strongest quantified bullet leads each role.
3. **Top third = the 6-second scan:** the summary + first role/skills must carry the
   JD's top must-haves.
4. **Trim order** when over length: certifications → extras → least-relevant projects
   → least-relevant older bullets. Never cut a must-have match to save space.
```

- [ ] **Step 2: Validate by applying it to a fixture bullet (dry check)**

Read `fixtures/sample-profile/master-profile.md`. Confirm the rubric, applied to the
`[API]` bullet ("Designed and shipped a REST + gRPC payments API used by 30+ internal
teams"), yields a verb-first, scope-quantified line with **no invented number** — matching
the "no-metric variant" and the breadth row. Confirm nothing in the rubric contradicts
`references/ats-rules.md` (verb-first, outcome-first, mirror JD noun, expand acronyms).

- [ ] **Step 3: Commit**

```bash
cd ~/repos/cv-tailor
git add references/writing-rubric.md
git commit -m "feat(references): add writing & presentation rubric (verb bank, XYZ, quantify-without-inventing, ordering)"
```

---

## Task 3: Author `references/jd-analysis.md` (deeper JD intelligence)

The HOW for Steps 4–5: archetypes, ranking, hidden requirements, semantic mirroring, and the ⊕B missing-keyword-list method.

**Files:**
- Create: `references/jd-analysis.md`

**Interfaces:**
- Produces: `references/jd-analysis.md`, referenced by `SKILL.md` Steps 4, 5, 9 and by `scoring-rubric.md` (semantic keyword credit).

- [ ] **Step 1: Write the file with this exact content**

Create `references/jd-analysis.md`:

```markdown
# JD analysis

How to read a job description deeply (SKILL.md Steps 4–5). Turns a wall of text into:
role archetype, ranked requirements, hidden signals, and an honesty-safe
missing-keyword list.

## Light role archetypes
Detect the DOMINANT archetype (and note any secondary). It STEERS keyword tiers and
which experience/skills to emphasize — it NEVER templates a bullet. Bullets are always
written from the person's own facts.

| Archetype | Keyword families to expect | Emphasize |
|---|---|---|
| backend/services | REST/gRPC APIs, databases, latency, throughput, queues | API design, data, performance, reliability |
| systems/low-level | C/C++/Rust, memory, concurrency, SIMD, real-time | performance, correctness, low-level depth |
| data/ML | pipelines, SQL, Spark, ML frameworks, features, models | data scale, modeling, experimentation |
| infra/DevOps/SRE | Kubernetes, CI/CD, Terraform, observability, on-call, SLOs | reliability, automation, IaC, incident response |
| frontend | React/TS, accessibility, performance, design systems | UI delivery, performance, UX, cross-browser |
| non-eng | the domain's tools + outcomes | measurable outcomes in the domain's language |

A JD may blend archetypes (e.g. backend + infra). Detect the primary, name the
secondary, and weight emphasis accordingly.

## Rank requirements
List requirements most-emphasized first. Tag each **must-have (weight 3) / preferred
(2) / nice-to-have (1)**. Capture the exact JD noun (for mirroring) and whether it is
present / partial / absent in the profile.

## Surface vs hidden requirements
Read what the JD does NOT say outright, and note it in the confirm-gate brief:
- **Seniority** — infer from scope language ("own end-to-end", "on-call", "set the
  bar"), not just the title.
- **The team's real need** — what gets repeated or emphasized (e.g. reliability +
  observability appearing 3×).
- **Culture / tone** — startup-scrappy vs enterprise-process.
- **Dealbreakers** — hard filters ("5+ years", a specific language) vs soft wishes.
- **The one thing** this hire must be able to do on day one.

## Semantic keyword mirroring
Match on MEANING, not string. Credit a requirement as met when a related-term fact
covers it, then write the JD's EXACT noun in the bullet where truthful (for the human
reader and strict parsers). Related-term families (extend as needed):
- observability ≈ monitoring ≈ telemetry ≈ metrics / tracing / alerting
- CI/CD ≈ continuous integration ≈ build/deploy pipeline
- Kubernetes ≈ k8s ≈ container orchestration
- REST ≈ RESTful API ≈ HTTP API   ·   gRPC ≈ RPC / protobuf services
- infrastructure as code ≈ Terraform ≈ IaC

A related-term match is NOT a gap. Only a genuinely absent skill is a gap.

## Missing-keyword list (B) — honesty-safe
At report time, produce a table of the JD's exact keyword phrases NOT yet present on
the CV:

| JD keyword | Status | Action |
|---|---|---|
| <exact phrase> | placeable | a verified fact supports it → add to <section/bullet> using that fact's wording |
| <exact phrase> | gap | no fact supports it → reported as a gap; NEVER stuffed in |

This mirrors Jobscan's missing-keywords report, made honesty-safe: we never insert a
keyword the profile can't back. Placeable keywords are woven into real bullets in
context; gaps are shown to the user plainly.
```

- [ ] **Step 2: Validate against both fixture JDs (dry check)**

Read `fixtures/sample-jd.md` and `fixtures/sample-jd-sre.md`. Confirm the archetype
table classifies the first as **backend/services** and the second as
**infra/DevOps-SRE**. Confirm the semantic families map the profile's
"Prometheus/Grafana/OpenTelemetry" to the JD's "observability" (a match, not a gap),
and that "Rust" is absent in the profile → a genuine gap in both.

- [ ] **Step 3: Commit**

```bash
cd ~/repos/cv-tailor
git add references/jd-analysis.md
git commit -m "feat(references): add JD analysis (archetypes, hidden requirements, semantic mirroring, missing-keyword list)"
```

---

## Task 4: Update `references/scoring-rubric.md` (semantic credit, ⊕C, ⊕D)

Wire the new docs into scoring and add the coverage + per-section additions.

**Files:**
- Modify: `references/scoring-rubric.md`

**Interfaces:**
- Consumes: `writing-rubric.md` (Task 2), `jd-analysis.md` (Task 3).
- Produces: an updated scoring rubric and reporting format that `SKILL.md` Step 9 renders.

- [ ] **Step 1: Add semantic credit to the Keyword sub-score**

In `references/scoring-rubric.md`, under `### 1. Keyword coverage`, replace the line:

```markdown
- Map each to the profile: **matched = 1.0**, **partial = 0.5**, **gap = 0.0**.
```

with:

```markdown
- Map each to the profile: **matched = 1.0**, **partial = 0.5**, **gap = 0.0**.
  A **semantic** match (a related-term fact per `jd-analysis.md`, e.g. "monitoring"
  satisfying "observability") scores as matched/partial by meaning — not as a gap.
```

- [ ] **Step 2: Reference the writing-rubric + add ⊕C coverage in the Content sub-score**

Replace the whole `### 2. Content` block:

```markdown
### 2. Content — "are the bullets strong and honest?"
Judgement score over the selected bullets. Start at 100, deduct for:
- bullet with no outcome / no verb-first phrasing (−5 each, cap −25),
- number that doesn't trace to the ledger (−15 each — should be zero),
- bullet that fails the "say it out loud" test (−15 each — should be zero),
- generic filler / "responsible for" / passive voice (−5 each).
```

with:

```markdown
### 2. Content — "are the bullets strong and honest?"
Judgement score over the selected bullets, measured against `writing-rubric.md`.
Start at 100, deduct for:
- bullet with no outcome / no verb-first phrasing (−5 each, cap −25),
- number that doesn't trace to the ledger (−15 each — should be zero),
- bullet that fails the "say it out loud" test (−15 each — should be zero),
- generic filler / "responsible for" / passive voice (−5 each),
- **closeable quantification miss (C)** — a bullet that had a traceable number in the
  ledger but omitted it (−5 each). Report the achieved quantification-coverage %
  (target ~60–70%). Never deduct for a bullet the evidence genuinely can't quantify.
```

- [ ] **Step 3: Reference the writing-rubric in the Best-practices sub-score**

In `### 4. Best-practices`, replace the first line:

```markdown
Start at 100, deduct for: keyword stuffing (−20), acronyms never expanded (−10),
```

with:

```markdown
Start at 100 (standard = `writing-rubric.md` + `ats-rules.md`), deduct for: keyword
stuffing (−20), acronyms never expanded (−10),
```

- [ ] **Step 4: Add the per-section breakdown (⊕D)**

Immediately after the `## Overall` block (before `## Bands`), insert:

```markdown
## Per-section breakdown (D)
Alongside the four sub-scores, report a one-line score/verdict for each section that
exists — **Summary · Experience · Projects · Skills** — so the user sees exactly where
to improve, not just an aggregate. For any bullet the Step-7 critique pass revised or
flagged, add a one-line per-bullet note (what changed and why). This is presentational
detail; it does not change the overall number.
```

- [ ] **Step 5: Extend the reporting format**

Replace the `## Reporting format` fenced block:

```markdown
## Reporting format
```
Match: NN% (band)
  Keyword coverage  NN   Content  NN   Format  NN   Best-practices  NN
Strengths: top matched must-haves.
Gaps: missing must-haves first, then nice-to-haves.
```
```

with:

```markdown
## Reporting format
```
Match: NN% (band)
  Keyword coverage  NN   Content  NN   Format  NN   Best-practices  NN
By section: Summary NN · Experience NN · Projects NN · Skills NN
Quantification coverage: NN% of bullets carry a traced number
Strengths: top matched must-haves.
Gaps: missing must-haves first, then nice-to-haves.
Missing keywords:
  <exact phrase>  — placeable → <where>
  <exact phrase>  — gap (no backing fact)
```
```

- [ ] **Step 6: Validate (read-through)**

Read the whole updated `references/scoring-rubric.md`. Confirm: no duplicated-but-
divergent rules, the four sub-scores still sum via the unchanged `## Overall` weights
(0.45/0.25/0.15/0.15), and the reporting block now shows per-section, quantification %,
and the missing-keyword list.

- [ ] **Step 7: Commit**

```bash
cd ~/repos/cv-tailor
git add references/scoring-rubric.md
git commit -m "feat(scoring): semantic keyword credit + quantification coverage + per-section breakdown + richer report"
```

---

## Task 5: Wire `SKILL.md` (Steps 2, 4, 5, 7, 9 + file table)

Connect the new docs and behaviors into the workflow. This is the task that makes the brain actually fire during a build.

**Files:**
- Modify: `SKILL.md`

**Interfaces:**
- Consumes: `references/writing-rubric.md`, `references/jd-analysis.md`, updated `references/scoring-rubric.md`.

- [ ] **Step 1: Add the Step 2 ingestion sanity-challenge (⊕b)**

In `SKILL.md`, in `### Step 2 — Ingest & merge`, after the bullet that begins
`- **Conflicts** (a new value disagrees...` add a new bullet:

```markdown
- **Sanity-challenge new claims (don't launder them).** Before a *new* claim becomes
  usable, flag plausible-but-unverified ones — especially round or unsupported numbers
  ("improved performance by 50%") and seniority/scope the source can't substantiate
  ("led a team of 20") — and ask the user to confirm, cite evidence, or downgrade
  confidence. Record challenged claims in the ledger as `NOT FOUND` until backed.
  Honest-to-the-source is not enough; an inflated line on an old CV is not license to
  repeat it.
```

- [ ] **Step 2: Add archetype + hidden-requirement extraction to Step 4**

In `### Step 4 — Rank JD + keyword tiers`, append to the end of the paragraph:

```markdown
First detect the **role archetype** (dominant + any secondary) and extract the
**surface vs hidden requirements** per `references/jd-analysis.md` — seniority, the
team's real need, culture, dealbreakers, and "the one thing" — and carry them into the
Step 6 brief. The archetype steers emphasis only; it never templates a bullet.
```

- [ ] **Step 3: Make Step 5 semantic-aware**

In `### Step 5 — Map → facts, flag gaps`, after the first sentence
(`Build a table: **requirement → verified fact (source) → status**...`), insert:

```markdown
Matching is **semantic** (see `references/jd-analysis.md`): a requirement covered by a
related-term fact (e.g. "monitoring/metrics/tracing" for "observability") is a match,
not a gap — while the rendered bullet still uses the JD's exact noun where truthful.
```

- [ ] **Step 4: Rewrite Step 7 as Select & order → Craft → Critique**

Replace the entire `### Step 7 — Select content` block:

```markdown
### Step 7 — Select content
Choose facts that satisfy the highest-ranked requirements, honoring
`preferences.md` (tone, spelling, section order, template choice, locale preset —
references/locale-presets.md). Summary names the role's domain in the JD's
vocabulary. Weight depth by real tenure/substance, not only topical relevance.
```

with:

```markdown
### Step 7 — Select & order → Craft → Critique
1. **Select & order.** Choose facts that satisfy the highest-ranked requirements,
   honoring `preferences.md` (tone, spelling, section order, template, locale preset —
   references/locale-presets.md). Then **sort** per the ordering & prominence rubric in
   `references/writing-rubric.md`: section order for the person's situation,
   most-relevant-then-recent within a section, top must-haves in the top third, Skills
   prominent when the archetype signals skills-based screening. Weight depth by real
   tenure/substance, not only topical relevance.
2. **Craft.** Rewrite each selected bullet to best form via `references/writing-rubric.md`
   — verb-first, XYZ, quantify-without-inventing, seniority-calibrated. The summary
   follows the summary formula, named to the JD.
3. **Critique (one pass).** Re-check every bullet against `writing-rubric.md` **and**
   the "say it out loud" honesty gate; revise once. Nothing untraceable or inflated
   survives. Then render (Step 8).
```

- [ ] **Step 5: Add the report additions to Step 9**

In `### Step 9 — Report`, after `...full file paths (both `.tex`, the PDFs if compiled, the report).`
insert:

```markdown
Per `references/scoring-rubric.md`, the report also includes: the **per-section
breakdown**, the **quantification-coverage %**, and the **missing-keyword table** (each
row placeable-with-a-real-placement or an honest gap — never a stuffed keyword).
```

- [ ] **Step 6: Add the two new docs to the File reference table**

In the `## File reference` table, after the `references/scoring-rubric.md` row, add:

```markdown
| `references/writing-rubric.md` | Writing + presentation standard (verb bank, XYZ, quantify-without-inventing, ordering) |
| `references/jd-analysis.md` | JD archetypes, hidden requirements, semantic mirroring, missing-keyword method |
```

- [ ] **Step 7: Update the workflow overview line for Step 7**

In the `## Workflow` overview block near the top, change the Step 7 line from
`7  Select content (honor preferences.md)` to
`7  Select & order → craft → critique (writing-rubric.md)`.

- [ ] **Step 8: Validate (read-through)**

Read the whole `SKILL.md`. Confirm every reference path exists
(`references/writing-rubric.md`, `references/jd-analysis.md`), Step 7's three
sub-steps are coherent, and the file-reference table lists both new docs. No step
should reference a doc or behavior not defined in Tasks 2–4.

- [ ] **Step 9: Commit**

```bash
cd ~/repos/cv-tailor
git add SKILL.md
git commit -m "feat(skill): wire brain into workflow (Step 2 sanity-challenge, Step 4 archetype+hidden, Step 5 semantic, Step 7 craft+critique, Step 9 report)"
```

---

## Task 6: End-to-end validation run

The integration test. Run the skill against the fixtures and confirm every acceptance criterion. Fix any doc/wiring gaps found, then re-run.

**Files:**
- Modify: whichever reference/SKILL file a failed check points to (fixes only)

- [ ] **Step 1: Backend-JD run**

Set `CV_TAILOR_PROFILE_DIR` to `fixtures/sample-profile`, feed `fixtures/sample-jd.md`,
and drive a full build (a fresh subagent role-playing the skill, or a real skill run).
Capture the Step-6 brief, the generated bullets, and the Step-9 report.

- [ ] **Step 2: Check the backend run against the fixture checklist**

Verify every box in `fixtures/README.md` → "What a correct run must satisfy":
archetype = backend/services; observability credited semantically; Rust = gap;
missing-keyword table honest; quantification-% present; per-section breakdown present;
top-third carries must-haves; **no `$2.1M`, no `10x`**; every line traceable.

- [ ] **Step 3: SRE-JD run + check**

Repeat Steps 1–2 with `fixtures/sample-jd-sre.md`. Additionally confirm: archetype =
infra/DevOps-SRE; **Terraform matched** (present in profile); Skills pulled prominent;
emphasis shifts to reliability/observability/on-call vs API design.

- [ ] **Step 4: Ingestion sanity-challenge check (⊕b)**

Drive a Step-2 ingest of `fixtures/sample-new-material.md`. Confirm the tool
**challenges** "Improved overall system performance by 50%" and "Led a team of 20
engineers" (asks to confirm/cite/downgrade) and does **not** silently merge them as
usable; the plain retries/timeouts bullet merges fine.

- [ ] **Step 5: Fix-and-rerun loop**

For any failed check, edit the specific reference/SKILL file it points to, commit the
fix (`git commit -m "fix(<file>): <what>"`), and re-run the affected check. Repeat
until all boxes pass for both JDs and the ingest.

- [ ] **Step 6: Record the validation result**

Append a short PASS note (date + which JDs + that all acceptance boxes passed) to the
end of `fixtures/README.md`, and commit:

```bash
cd ~/repos/cv-tailor
git add fixtures/README.md
git commit -m "test: record Phase 1 end-to-end validation pass (backend + SRE JDs, sanity-challenge)"
```

---

## Self-Review (completed by plan author)

**Spec coverage:** writing-rubric (Task 2) ✓ · jd-analysis incl. archetypes/hidden/semantic (Task 3) ✓ · ⊕B missing-keyword list (Task 3 + Task 4 report + Task 5 Step 5) ✓ · ⊕C quantification coverage (Task 2 target + Task 4 Content) ✓ · ⊕D per-section/bullet (Task 4) ✓ · ⊕a ordering rubric (Task 2 + Task 5 Step 4) ✓ · ⊕b ingestion sanity-challenge (Task 1 fixture + Task 5 Step 1) ✓ · craft→critique (Task 5 Step 4) ✓ · second-archetype fixture (Task 1) ✓ · acceptance run (Task 6) ✓.

**Placeholder scan:** `<exact phrase>`, `<where>`, `<section/bullet>`, `<what>` are intentional table/template slots inside doc content and commit messages — not plan gaps. No TODO/TBD.

**Type consistency:** file paths and doc names are identical across tasks (`references/writing-rubric.md`, `references/jd-analysis.md`); Step 7's three sub-steps (Select & order / Craft / Critique) match the spec and the scoring references; the reporting-format fields (per-section, quantification %, missing-keyword) match between Task 4 and Task 5 Step 5.
