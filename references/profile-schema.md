# Profile schema — the "living profile" store

This is the canonical spec for the profile the skill reads and auto-maintains. It
lives **outside** this repo (it is personal data), in the profile directory the
skill resolves (see SKILL.md → "Locate the profile"). Everything is plain
Markdown so a human can read and hand-edit it, and so the skill can merge into it
without a database.

The store has **four files**. On first run the skill creates any that are missing
from the skeletons below.

```
<profile-dir>/
  master-profile.md     # verified fact base — the ONLY source allowed on a CV
  evidence-ledger.md    # per-claim confidence + source trace + NDA flags
  preferences.md        # learned style/format choices
  applications.md       # log of applications + outcomes
  cv-builds/<Company>/  # generated outputs (one folder per application)
```

---

## 1. `master-profile.md` — verified fact base

The single source of truth. **Every line on a generated CV must trace to a fact
here** (or to something the user says in chat, which is then merged in). Sections:

| Section | Holds |
|---|---|
| **Identity** | name, email(s), phone, location, links (LinkedIn/GitHub/site/…). One key→value list. |
| **Taglines** | 1–3 short role-flavored headlines to pick from. |
| **Summaries** | 2–4 summary templates keyed by track (e.g. backend, systems, data). |
| **Experience** | one block per role → title, employer, location, dates, and a **pool of bullets**. Tag each bullet `[TAG]` (e.g. `[OWNERSHIP]`, `[PERF]`) and note "pick N" so the ranker can choose. |
| **Projects** | per project → name, `use for: <role types>`, one-line outcome, tech stack, link, optional `caveat:` flag (e.g. "do not link yet"). |
| **Skills** | grouped buckets (Languages / Backend / Data / Infra / Systems / Tools / Domain). |
| **Education** | per entry → institution, degree, dates, location, optional focus/note. |
| **Certifications** | table: name / issuer / year / link. |
| **Honors / competitive** | awards, competitive-programming stats, etc. |
| **Community** | teaching, talks, open source, content. |
| **Languages** | spoken languages + level. |
| **Key numbers** | quick-reference table of metric → value (each must also appear in the ledger). |
| **Corrections** | **append-only** list of authoritative overrides ("X is Harvard, not edX"; "do NOT claim git bisect"). These win over everything else. |

### Skeleton
```markdown
# Master Profile

## Identity
- Name:
- Email:
- Phone:
- Location:
- Links:

## Taglines
-

## Summaries
- **general:**

## Experience
### <Title> — <Employer>
<Location> · <Start>–<End>
- [TAG] bullet …  (pick N)

## Projects
### <Name>
use for: <role types>
tech: <stack>  ·  link: <url>
- one-line outcome.

## Skills
- **Languages:**
- **Backend:**
- **Infra:**

## Education
### <Institution> — <Degree>
<dates> · <location>

## Certifications
| Name | Issuer | Year | Link |
|---|---|---|---|

## Honors / Competitive
-

## Community
-

## Languages
-

## Key numbers
| Metric | Value |
|---|---|

## Corrections (append-only — these override everything)
-
```

---

## 2. `evidence-ledger.md` — confidence + source trace + NDA flags

Backs the honesty engine. Each row records where a claim comes from and how sure
we are. A number may only be stated on a CV if it is **not** flagged
`NOT FOUND` and (for shareable/public use) **not** flagged confidential.

| Field | Meaning |
|---|---|
| **Claim** | the statement (short). |
| **Figure** | the exact number/phrasing allowed. |
| **Evidence** | trace: `file:line`, commit hash, PR #, doc, or "user-stated <date>". |
| **Confidence** | `High` / `Med` / `NOT FOUND`. |
| **Confidential** | `Y` = NDA/internal, do not put on a public/portal CV; `N` = safe. |

Plus two lists:
- **Public-safe bullets** — pre-drafted bullets derived only from High/Med, non-confidential rows.
- **Forbidden claims** — things explicitly debunked (never state, even if they sound good).

### Skeleton
```markdown
# Evidence Ledger

## Claims
| Claim | Figure | Evidence | Confidence | Confidential |
|---|---|---|---|---|

## Public-safe bullets
-

## Forbidden claims (never state)
-
```

---

## 3. `preferences.md` — learned style/format

Updated after each run from the user's choices, edits, and corrections. The skill
reads it before selecting content so each CV needs less steering.

```markdown
# Preferences

- Spelling: US | UK
- Date format: "Sep 2024" | 2024-09 | 09/2024
- Default template: ats | human | both
- Locale preset: US | UK | DE | Europass | Gulf   (see references/locale-presets.md)
- Section order:
- Tone notes:
- Always:            # e.g. "lead every bullet with an outcome"
- Never:             # e.g. "no 'responsible for'"
- Keep/cut history:  # bullets the user kept vs cut, per role type
- Corrections seen:  # phrasings the user fixed (feed back into master Corrections)
```

---

## 4. `applications.md` — applications + outcomes

One row per application. Enables dedupe and (later) "what framing worked" learning.

```markdown
# Applications

| Date | Company | Role | JD link | Score | Output | Status | Notes |
|---|---|---|---|---|---|---|---|
```

`Status` ∈ applied · screen · interview · offer · rejected · withdrawn.
