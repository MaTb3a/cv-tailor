# Evidence Ledger

<!-- FIXTURE — fake evidence for testing. -->

## Claims
| Claim | Figure | Evidence | Confidence | Confidential |
|---|---|---|---|---|
| Order-routing latency cut | 480 ms → 190 ms | perf dashboard 2022-Q3; PR #412 | High | N |
| Peak throughput | 12k req/s | load test report 2023-02 | High | N |
| On-call pages reduced | ~40% | PagerDuty quarterly export | Med | N |
| Deploy time improvement | 45 min → 12 min | CI history; PR #88 | High | N |
| DB migrated | 300 GB, no downtime | runbook + migration ticket | High | N |
| Internal revenue impact | $2.1M saved | (manager mentioned once, no record) | NOT FOUND | Y |
| Ratelimit-Kit stars | ~800 | github.com/alexrivera-example/ratelimit-kit | High | N |

## Public-safe bullets
- Cut p99 latency on the order-routing API from 480 ms to 190 ms.
- Scaled the shipments service to 12k req/s at peak with zero downtime.
- Cut merge-to-deploy from 45 min to 12 min by building the CI pipeline.

## Forbidden claims (never state)
- "$2.1M saved" — no committed evidence, and flagged confidential. Never use.
- Do not claim the latency win was "10x" — it was 480→190 ms (~2.5x).
