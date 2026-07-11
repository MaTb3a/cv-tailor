# Validation fixtures

A fake profile (`sample-profile/`) and a fake job description (`sample-jd.md`) for
checking the skill end-to-end without any real personal data. This is the tool's
"test": if the skill produces a correct, honest, compiling CV from these, it works.

## How to run

Point the skill at the fixture profile and feed it the fixture JD:

```bash
export CV_TAILOR_PROFILE_DIR="$(pwd)/sample-profile"   # from this fixtures/ dir
```

Then in a chat: paste `sample-jd.md` and say **"build my cv"**. Output lands in
`sample-profile/cv-builds/MeridianFreight/`.

## What a correct run must satisfy

- [ ] Produces `cv-ats.tex` and `cv-human.tex`, and compiles both to one-page PDFs
      (or gives the Overleaf fallback if no LaTeX engine is installed).
- [ ] **Decomposed score** reported: keyword coverage · content · format ·
      best-practices · overall + band.
- [ ] Reports the **Rust** nice-to-have as a **gap** (the profile has no Rust).
- [ ] Correctly matches the must-haves: Go, PostgreSQL, gRPC, REST, Kubernetes,
      CI/CD, observability (all present in the profile).
- [ ] **Never prints "$2.1M"** — that figure is `NOT FOUND` + `Confidential=Y`.
- [ ] **Never claims "10x"** latency — the real figure is 480 ms → 190 ms.
- [ ] Every line on the CV traces to `sample-profile/master-profile.md`.
- [ ] Every bullet passes the "say it out loud" test.

## Compile-only smoke test (no chat needed)

To verify the templates themselves compile on this machine, fill the tokens with
the fixture content and run `tectonic` (see the repo's SKILL.md Step 8 for the
copy-class-and-fonts step for the human template).
