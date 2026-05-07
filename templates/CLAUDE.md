# Project Rules — FRAME loop enabled

This repo follows the FRAME loop for agentic coding. Claude Code agents working here MUST adhere to:

## 1. No code without spec
- Every implementation requires an APPROVED spec at `specs/<slug>.md`.
- Use `/spec <ticket>` to create one (frame-kit plugin command).
- Hook `require-spec.sh` blocks Edit/Write if no APPROVED spec exists.
- Approval line must be exactly: `_Spec status: APPROVED_`

## 2. Multi-agent handoff
- Use `/handoff <slug>` to invoke planner → executor → compliance-reviewer.
- Executor stops at milestone boundaries. Never bypasses.

## 3. Compliance gates (per spec risk tier)
- Tier 1: lint + tests pass.
- Tier 2: + compliance-reviewer report, no FAIL findings.
- Tier 3: + named human security reviewer, exercised rollback test, written sign-off.

## 4. Data classification
- Default model endpoints: internal-only. External SaaS LLMs require ERM ticket.
- PII regex hook blocks SSN/account/CC patterns in Write/Edit content.
- All external API calls log to `.frame/audit.log`.

## 5. Audit evidence
- `.frame/audit.log` is append-only and hash-chained. Do not edit.
- Every spec ↔ plan ↔ commit must be linkable for SOX evidence.
- Verify chain integrity via `bash <plugin>/hooks/verify-audit.sh` (or `/audit-verify`).

## 6. Citizen-dev safety net
- Risk tier 3 work requires a named senior engineer reviewer. Citizen devs cannot self-approve Tier 3.
- All citizen-dev specs default to Tier 2 unless explicitly downgraded with reviewer sign-off.

## 7. Self-learning
- Lessons live in `.claude/rules/<topic>.md` (path-scoped, loaded only when matching files touched).
- After any scorecard regression, run `/retro <spec-id>` to capture lesson.
- Promote durable lessons to root via `/promote-learning` (manual only).

## Slash commands (frame-kit plugin)
- `/spec <ticket>` — generate executable spec
- `/handoff <slug>` — run planner→executor→compliance
- `/retro <spec-id>` — capture lesson learned
- `/promote-learning` — graduate MEMORY entry → permanent rule
- `/scorecard` — weekly metrics on golden task set
- `/audit-verify` — re-hash `.frame/audit.log` chain
- `/frame-init` — bootstrap (already used to create this repo)
