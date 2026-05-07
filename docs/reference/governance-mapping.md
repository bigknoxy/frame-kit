# Governance Mapping — FRAME ↔ Regulated Controls

Map of FRAME-kit artifacts to common control frameworks. Use as evidence narrative for IT Sec, ERM, Audit, and external auditors.

## SOX (ITGC scope)

| Control objective | FRAME-kit evidence |
|---|---|
| Change management — authorization | Spec status field (`DRAFT/APPROVED/IMPLEMENTED`); Tier 3 requires named reviewer |
| Change management — testing | Spec section 5 (acceptance tests); CI gate enforces ≥3 |
| Change management — segregation of duties | Planner agent ≠ Executor agent ≠ Compliance reviewer; human approver named for Tier 3 |
| Audit trail | `.frame/audit.log` hash-chained; CI publishes `frame-evidence` artifact |
| Access — production deploy | Compliance gate stage blocks deploy on FAIL findings |

## FFIEC IT Handbook

| Booklet area | Control | Evidence |
|---|---|---|
| Development & Acquisition | Documented SDLC | This repo; CLAUDE.md project rules |
| Information Security | Vulnerability mgmt | `deps-audit.yml` job; `gitleaks`; `semgrep` |
| Operations | Change control | Spec → Plan → Execution Record chain |
| Audit | Independent review | `compliance-reviewer` subagent + human reviewer for Tier 3 |
| Business Continuity | Rollback procedures | Spec section 6 mandatory |

## GLBA Safeguards Rule

| Requirement | Evidence |
|---|---|
| Risk assessment | Spec risk-tier field + ERM tier-3 escalation |
| Access controls | `dependency-allowlist.txt`, model endpoint policy in CLAUDE.md |
| Encryption / data-in-transit | TLS-disabled patterns flagged by compliance-reviewer |
| Monitoring / logging | `.frame/audit.log`; CI publishes evidence artifact |
| Incident response | Rollback procedures per spec; compliance review halts merge on FAIL |
| Vendor management | `dependency-allowlist.txt` review |

## NIST SSDF (PR.\* mapping highlights)

| SSDF practice | FRAME evidence |
|---|---|
| PO.1 Define security requirements | Spec §3 + §4 + §7 |
| PO.3 Implement supporting toolchain | Plugin hooks + Azure pipeline templates |
| PS.1 Protect code | gitleaks, pre-commit, hash-chained audit log |
| PW.4 Reuse secure software | `dependency-allowlist.txt` + dep-audit job |
| PW.7 Review code | `compliance-reviewer` agent + human Tier 3 reviewer |
| PW.8 Test executable code | CI test stage; coverage thresholds |
| RV.1 Identify vulnerabilities | semgrep + dep-audit; weekly scorecard surfaces regressions |

## ERM Risk Tiers — operational definition

| Tier | Examples | Required gates |
|---|---|---|
| 1 — Low | Internal CLI tweaks, dev tooling, log formatting | Spec + CI green |
| 2 — Medium | Customer-facing API non-financial, internal apps with PII | + Compliance reviewer report (no FAIL) |
| 3 — High | Financial calc, auth/authz, regulated reporting, NPI flow | + Named human security reviewer + exercised rollback test + written sign-off |

## Audit evidence package per release

Auditor request → produce:
1. `specs/*.md` for the release window
2. `specs/*.plan.md` w/ execution records
3. `specs/*.compliance.md` for Tier 2+
4. `.frame/audit.log` slice for the window (verify hash chain)
5. `.frame/scorecards/*.md` for the trailing 4 weeks
6. CI run history (Azure DevOps URL) showing all stages passed

This package is reproducible per-release without side data collection.
