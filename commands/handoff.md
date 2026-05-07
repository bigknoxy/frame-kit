---
description: Run planner→executor handoff for an APPROVED spec. FRAME → Multi-agent step.
argument-hint: <spec-slug>
---

Orchestrate FRAME multi-agent step for spec `specs/${1}.md`.

## Procedure

1. Verify `specs/${1}.md` exists and status is APPROVED. If not, abort with reason.
2. Invoke the **planner** subagent (Agent tool, subagent_type=planner). Pass: spec path.
3. Read the produced `specs/${1}.plan.md`. List milestones to user.
4. Ask user: "Execute milestone 1 now? (y/n/skip-to-N)"
5. For each approved milestone:
   - Invoke **executor** subagent. Pass: spec, plan, milestone number.
   - When executor returns:
     - If milestone touches auth/PII/financial logic OR spec is Tier 2+: invoke **compliance-reviewer** subagent.
     - Print compliance report status (PASS/FAIL/WARN).
     - If FAIL → halt. Surface findings. Do not proceed to next milestone.
   - Ask user before proceeding to next milestone.
6. After all milestones, summarize: milestones complete, compliance status, files changed, next steps (PR creation, etc.).

## Rules
- Never run executor without a current plan.
- Never skip compliance-reviewer for Tier 3 milestones — even if user says skip.
- Audit log all subagent invocations to `.frame/audit.log`.
