# Scoring rubric — the decomposed match score

Do **not** report a single opaque percentage. Report four sub-scores plus an
overall, so the user can see *why* and what to fix. (Modeled on how Jobscan/Rezi
decompose their scores, adapted to an honesty-first tool.)

## The four sub-scores (each 0–100)

### 1. Keyword coverage — "does it hit what the JD asks for?"
Weighted requirement match. This is the core "am I a fit" number.
- Rank JD requirements and tag each **must-have (weight 3)**, **preferred (2)**,
  or **nice-to-have (1)**.
- Map each to the profile: **matched = 1.0**, **partial = 0.5**, **gap = 0.0**.
- `keyword = round( Σ(weight × status) / Σ(weight) × 100 )`.

### 2. Content — "are the bullets strong and honest?"
Judgement score over the selected bullets. Start at 100, deduct for:
- bullet with no outcome / no verb-first phrasing (−5 each, cap −25),
- number that doesn't trace to the ledger (−15 each — should be zero),
- bullet that fails the "say it out loud" test (−15 each — should be zero),
- generic filler / "responsible for" / passive voice (−5 each).

### 3. Format — "is it ATS-safe and clean?"
Checklist score. Start at 100, deduct for each ats-rules.md violation:
- multi-column in the ATS twin (−30), contact in header/footer (−20),
- content tables/graphics (−15), non-standard headings (−10),
- ambiguous/inconsistent dates (−10), over one page w/o locale reason (−10).

### 4. Best-practices — "does it read like a strong CV?"
Start at 100, deduct for: keyword stuffing (−20), acronyms never expanded (−10),
depth not matching tenure/substance (−10), JD nouns not mirrored where truthful
(−10), missing summary or skills section (−10).

## Overall
`overall = round( 0.45×keyword + 0.25×content + 0.15×format + 0.15×best )`

Keyword coverage is weighted highest because it's what the user most wants to know
(fit), but a great score with a fabrication is still a failure — content and
honesty gates are pass/fail regardless of the number (see below).

## Bands (report the band with the number)
- **≥ 80** strong — apply with confidence.
- **60–79** solid — competitive; close the top gaps if quick.
- **40–59** stretch — real gaps; worth applying only with a strong angle.
- **< 40** weak — likely not a fit; say so honestly.

## Hard gates (independent of the score)
These make the build **fail** even at a high number — fix before reporting:
- any line that does not trace to the profile / ledger,
- any `NOT FOUND` or `Confidential=Y` figure on the CV,
- any bullet that fails the "say it out loud" test.

## Reporting format
```
Match: NN% (band)
  Keyword coverage  NN   Content  NN   Format  NN   Best-practices  NN
Strengths: top matched must-haves.
Gaps: missing must-haves first, then nice-to-haves.
```
Never inflate toward a band. An honest 58% beats a stuffed 82%.
