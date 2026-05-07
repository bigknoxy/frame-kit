---
name: retro
description: Capture a single durable lesson learned after a scorecard regression, failed compliance review, or post-incident. Filters by "surprising + non-obvious + future-relevant" to prevent MEMORY rot. Use when /scorecard shows a regression, after a Tier 3 compliance FAIL, or when user says "retro / lesson / postmortem".
---

# Retro — Lesson Capture

Closes the FRAME loop: scorecard signals a problem → capture lesson → next sprint avoids it.

## Hard rule
A lesson is worth saving ONLY if all three apply:
1. **Surprising** — would not be obvious to a new engineer reading the spec/code
2. **Non-obvious from history** — `git blame` or commit message wouldn't reveal it
3. **Future-relevant** — applies beyond the one ticket

If any criterion fails: do NOT save. Tell the user why.

## Procedure

1. Take input: `<spec-id>` or `<incident-id>`. If absent, list recent scorecards/compliance reviews and ask user to pick.
2. Ask user three short questions (one at a time):
   - "What surprised you?" (1-2 sentences)
   - "Why was it non-obvious?" (1 sentence)
   - "When will future work hit this?" (1 sentence — pattern, not anecdote)
3. Decide path-scope: which file globs would benefit from this lesson? (e.g., `**/*.sql`, `services/billing/**`)
4. Write a **dated retro file**: `docs/retros/YYYY-MM-DD-<spec-id>.md` with frontmatter:
   ```
   ---
   spec: <id>
   date: <YYYY-MM-DD>
   path_scope: ['**/*.sql']
   tags: [pii, performance, etc.]
   promoted: false
   ---
   ## What happened
   ## Why surprising
   ## Future-relevant pattern
   ```
5. Add a one-liner pointer to `MEMORY.md` (root of repo): `- [<spec-id>] <pattern in 8 words>` — under section "Candidate lessons (unpromoted)".
6. DO NOT touch `.claude/rules/` or `CLAUDE.md`. Promotion is manual via `/promote-learning`.

## Output to user
- "Saved retro: docs/retros/<file>"
- "Will graduate to a permanent rule after appearing in 2 more retros (criteria gate). Run `/promote-learning` once that happens."
