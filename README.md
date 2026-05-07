# frame-kit

Claude Code plugin that bakes the **FRAME loop** for agentic coding into a repo, with governance, IT Sec, ERM, and audit controls wired in from day one.

> FRAME = **F**ocus → **R**equirements → **A**utomate → **M**ulti-agent → **E**valuate

Source methodology: [Neueon — Agentic Coding Works When Technique Leads](https://www.neueon.com/insights/agentic-coding-works-when-technique-leads-a-practical-framework-for-teams/).

## What you get

| Command | Purpose | FRAME step |
|---|---|---|
| `/frame-init` | Bootstrap a new repo with all guardrails | Focus |
| `/spec <ticket>` | Generate executable spec | Requirements |
| `/handoff <slug>` | Run planner→executor→compliance | Multi-agent |
| `/scorecard` | Weekly metrics on golden task set | Evaluate |
| `/retro <id>` | Capture lesson after regression/incident | Self-learning |
| `/promote-learning` | Graduate repeated lessons → permanent rules | Self-learning |
| `/audit-verify` | Re-hash audit log chain (auditor evidence) | Audit |

| Subagent | Role |
|---|---|
| `planner` | Spec → milestones + artifact packets |
| `executor` | One milestone at a time, stops at boundary |
| `compliance-reviewer` | IT Sec / ERM / SOX / FFIEC / GLBA audit per milestone |

| Hook | Trigger | Effect |
|---|---|---|
| `require-spec.sh` | PreToolUse Edit/Write | Blocks if no APPROVED spec |
| `pii-scan.sh` | PreToolUse Edit/Write | Blocks SSN/account/CC/key patterns |
| `audit-log.sh` | PostToolUse | Hash-chained append-only log |
| `spec-changelog.sh` | PostToolUse spec edit | Auto-appends to docs/CHANGELOG.md on IMPLEMENTED |
| `scorecard-regression.sh` | PostToolUse scorecard write | Surfaces /retro suggestion on ❌ rows |
| `verify-audit.sh` | Manual / `/audit-verify` | Re-hashes chain, detects tamper |

| Template | Purpose |
|---|---|
| `templates/spec.md` | 8-section executable spec |
| `templates/azure-pipelines/` | Azure DevOps multi-stack guardrails (TS/Py/.NET) |
| `templates/.pre-commit-config.yaml` | Local guardrails |
| `templates/CLAUDE.md` | Project rules |

## Docs (Diátaxis)

```
docs/
├── tutorials/first-spec.md          # learn-by-doing
├── how-to/citizen-dev-onboarding.md # task playbook
├── reference/governance-mapping.md  # SOX/FFIEC/GLBA control map
└── explanation/frame-loop.md        # why the loop exists
```

## Self-doc / self-learning

- **Spec frontmatter** (id, status, risk, controls) drives auto-generated `docs/decisions/DECISIONS.md` (decision-log skill) and `docs/CHANGELOG.md` (spec-changelog hook).
- **Path-scoped rules** in `.claude/rules/<topic>.md` — loaded only on matching paths to keep CLAUDE.md lean.
- **`/retro <id>`** captures a lesson when a scorecard regresses or compliance fails. Gated on surprise + non-obvious + future-relevant.
- **`/promote-learning`** graduates a lesson → permanent rule only after ≥3 retros share scope.
- Subagents (planner/executor/compliance) auto-load `@.claude/rules/*.md` + recent retros.

## Install — local dogfood

```bash
# In Claude Code (any session):
/plugin marketplace add /Users/Joshua.Knox/code/frame-kit
/plugin install frame-kit@frame-kit-local
```

Restart session. Confirm with `/help` — should show `/frame-init`, `/spec`, `/handoff`, `/scorecard`.

## Install — team distribution

```
/plugin marketplace add bigknoxy/frame-kit
/plugin install frame-kit
```

Future: mirror to Azure Repos for FHLB-internal distribution.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). PR required to land on `main` (owner override during bootstrap). Conventional Commits. Diátaxis docs.

## Try it

```bash
mkdir ~/code/my-pilot && cd ~/code/my-pilot
# In Claude Code:
/frame-init
/spec FAKE-1234 add /v1/health endpoint returning 200 OK
# Edit specs/<slug>.md, set status to APPROVED
/handoff <slug>
```

## Governance summary

- **Audit**: append-only hash-chained log per session, published as CI artifact each release.
- **IT Sec**: gitleaks + semgrep + dep-audit + PII pre-write hook + model-endpoint allowlist.
- **ERM**: 3-tier risk model, Tier 3 requires named human security reviewer + exercised rollback.
- **SOX/FFIEC/GLBA**: control-mapping doc lists the evidence each artifact provides.

## Status
Pilot — version 0.1.0. Iterate based on first 30-day metrics.
