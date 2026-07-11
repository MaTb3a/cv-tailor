# ATS rules & CV best practices

What actually matters for getting past applicant tracking systems (ATS) and human
screeners in 2025–2026. Based on how modern ATS behave, not vendor fear-marketing.

## Reality check (don't over-index on ATS)
- The "75% of resumes are auto-rejected by ATS" claim is a myth. Only a small
  fraction of employers auto-reject; the large majority of rejections are human
  or eligibility decisions. **Write for a human first, keep it machine-parseable.**
- Modern ATS use **semantic matching** (embedding/BERT-class models), not raw
  keyword counts. **Keyword stuffing backfires** — it reads as spam and can lower
  relevance. Use the JD's real nouns naturally, in context, once or twice.

## Formatting rules (the ATS-safe `cv-ats.tex` twin must follow all of these)
- **Single column.** Multi-column and text boxes get read out of order by parsers.
- **Contact info in the body, never in a header/footer.** Parsers routinely drop
  header/footer text — a chunk of contact details is lost.
- **No graphics, icons, tables, or images for real content.** Plain text only.
  (A simple skills table is tolerable; avoid tables for experience/summary.)
- **Standard section headings:** Summary, Experience, Projects, Skills, Education.
  Don't rename them cleverly ("Where I've Made Impact").
- **Dates as `Sep 2024` or `2024-09`**, never `09/2024` (ambiguous) — and be
  consistent. Right-align or inline, but keep them in the text flow.
- **Selectable-text PDF**, standard fonts. No scanned images.
- **One page** unless the target locale expects more (see locale-presets.md).

## Content rules (both templates)
- **Outcome first.** Lead each bullet with a result a non-specialist recruiter
  understands. Deep jargon (SIMD kernels, look-ahead sizes) stays out unless the
  bullet still reads clearly with it.
- **Action verb first:** Built / Led / Shipped / Designed / Reduced / Automated /
  Caught. No "responsible for", no "assisted with", no passive voice.
- **XYZ shape when the source supports it:** did X, measured by Y, via Z.
- **Numbers anchor bullets** — and every number must trace to the evidence ledger.
- **Mirror the JD's exact noun where it is truthful.** If the JD says
  "observability", write "observability", not "monitoring".
- **Pair each acronym with its expansion once:** "Continuous Integration (CI)".
- **Weight by substance, not just relevance:** depth (bullet count) should match
  real tenure/contribution. Relevance decides ordering; substance decides depth.
  Don't bury a multi-year role under a short but on-topic one.

## The "say it out loud" defensibility test (honesty gate)
Before a bullet ships, ask: **"Could the user say this sentence out loud in an
interview and defend every word?"** If a number, seniority, scope, or technology
would make them squirm, it fails — soften to what the source supports, or cut it.
This is the honesty engine expressed as a per-bullet check.

## Honest gap handling (never fake, never hide)
- A must-have the profile can't support is reported as a **gap**, not papered over.
- Short employment gaps: use years-only dating or a one-line item (course,
  freelance, volunteering) — never fabricate dates or roles.

## Quick self-check (run before reporting — see also scoring-rubric.md)
- [ ] `cv-ats.tex`: single column, standard headings, contact in body, no content tables.
- [ ] One page (or locale-appropriate length).
- [ ] Every must-have JD keyword that is truthful appears in context (not stuffed).
- [ ] Acronyms expanded once.
- [ ] Every line traces to `master-profile.md` / evidence ledger.
- [ ] Every bullet passes the "say it out loud" test.
- [ ] No `NOT FOUND` figure and no `Confidential=Y` figure on a public/portal CV.
- [ ] Dates consistent and unambiguous.
- [ ] Compiles clean (or Overleaf fallback given).
