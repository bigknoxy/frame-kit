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

| Template | Purpose |
|---|---|
| `templates/spec.md` | 8-section executable spec |
| `templates/azure-pipelines/` | Azure DevOps multi-stack guardrails (TS/Py/.NET) |
| `templates/.pre-commit-config.yaml` | Local guardrails |
| `templates/CLAUDE.md` | Project rules |

| Doc | Audience |
|---|---|
| `docs/governance-mapping.md` | IT Sec, ERM, Audit, external auditors |
| `docs/citizen-dev-onboarding.md` | Non-engineer builders |

## Install — local dogfood

```bash
# In Claude Code (any session):
/plugin marketplace add /Users/Joshua.Knox/code/frame-kit
/plugin install frame-kit@frame-kit-local
```

Restart session. Confirm with `/help` — should show `/frame-init`, `/spec`, `/handoff`, `/scorecard`.

## Install — team distribution

1. Push this repo to internal git (Azure Repos / GitHub Enterprise).
2. Teammates run:
   ```
   /plugin marketplace add <internal-git-url>
   /plugin install frame-kit
   ```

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
