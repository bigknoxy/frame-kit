---
description: Generate executable spec from ticket/description (FRAME → Requirements step)
argument-hint: <ticket-id-or-description>
---

You are running the FRAME loop **Requirements** step. Goal: produce a complete executable spec at `specs/${1:-NEW}.md`.

## Procedure

1. Read `${CLAUDE_PLUGIN_ROOT}/templates/spec.md` as base.
2. Ask user the following ONLY if not derivable from `$ARGUMENTS`:
   - Goal state (one paragraph)
   - Risk tier (1/2/3)
   - Data classification
   - 3+ acceptance tests in Given/When/Then form
   - Rollback trigger + procedure
3. Fill template. Leave NO section blank. If user can't answer, mark `TBD — BLOCKER` and list it under "Open Questions".
4. Write to `specs/<slug>.md`. Slug = lowercase-hyphenated from ticket id or first 5 words.
5. Print summary: which tier, count of acceptance tests, any TBD blockers.

## Hard rules

- Do NOT proceed to implementation in this command. Spec only.
- Tier 3 specs MUST list a security reviewer name. If user skips, set status to DRAFT and refuse APPROVED.
- If `$ARGUMENTS` empty, ask: "Ticket ID or one-line description?"

## Output

After write, remind user:
> Next: review spec → set status APPROVED → run `/handoff <spec-file>` to invoke planner.
