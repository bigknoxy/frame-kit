# Citizen Developer Onboarding — FRAME loop

Welcome. This repo runs FRAME — guardrails are baked in so you can build safely.

## What you get for free
- Compliance, audit, and security checks run automatically.
- You cannot accidentally commit code without a spec.
- PII patterns are blocked before they hit a file.
- Every action you take is logged (audit trail).

## Your first contribution — 7 steps

1. **Get a ticket.** Anything you want to build needs a ticket or one-line description.
2. **Run** `/spec <ticket-id-or-description>` in Claude Code. Answer the questions. The agent fills in the template.
3. **Review the spec.** Open `specs/<slug>.md`. Check goal, constraints, acceptance tests.
4. **Set status to APPROVED** at the bottom of the spec file. (Tier 3 needs a senior eng to approve — ask in #frame-pilot.)
5. **Run** `/handoff <slug>`. The planner agent breaks the work into milestones. The executor agent implements one milestone at a time. Compliance reviewer audits each.
6. **Open a PR.** Azure pipeline runs all guardrails — spec validation, secrets scan, SAST, deps, lint, tests, compliance gate.
7. **Merge** when all stages green and human reviewer (if Tier 3) signs off.

## What you cannot do
- Edit production code without an APPROVED spec → hook blocks it
- Commit a secret/key → gitleaks blocks it
- Write SSN/account numbers in code → PII hook blocks it
- Self-approve a Tier 3 (high-risk) change → policy in CLAUDE.md
- Use external SaaS LLMs without an ERM ticket → policy in CLAUDE.md

## What to do when blocked
- Hook blocked your write? Read the message — it tells you the rule and how to satisfy it.
- Compliance reviewer FAIL? Fix the finding, re-run `/handoff` from the failing milestone.
- Stuck? Slack #frame-pilot — Joshua Knox.

## Common questions

**Q: Can I "just edit one line"?**
A: No. Every change needs a spec. Specs can be 5 minutes for trivial changes — risk tier 1 with one acceptance test.

**Q: I disagree with the planner's milestones.**
A: Edit the plan file directly, then re-run `/handoff`. The planner re-reads the latest plan.

**Q: My change is urgent — incident.**
A: Use the spec template anyway. Tier 3 + risk tier "incident" + rollback procedure is non-negotiable. Speed comes from guardrails, not from skipping them.
