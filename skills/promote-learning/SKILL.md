---
name: promote-learning
description: Manual-only. Graduate a candidate lesson from MEMORY.md to a permanent path-scoped rule in .claude/rules/<topic>.md once it has appeared in multiple retros. Only invoke when the user explicitly types /promote-learning or "promote lesson".
disable-model-invocation: true
---

# Promote Learning

Closes the second half of the self-learning loop: durable lessons → permanent rules → loaded automatically by future agents on matching paths.

## Procedure

1. Read `MEMORY.md` candidate lessons section.
2. For each candidate, count appearances in `docs/retros/*.md` (group by tag/path_scope).
3. Promote ONLY those with ≥3 retros sharing scope/tag.
4. For each promoted lesson:
   - Determine target rule file: `.claude/rules/<topic>.md` (topic from tag — `sql`, `pii`, `auth`, `migrations`, etc.)
   - If file exists, append a `## YYYY-MM-DD — <pattern>` block. Otherwise create with frontmatter:
     ```
     ---
     scope: ['**/*.sql']
     loaded_when: [Edit, Write, Read]
     ---
     # Rule: <topic>
     ```
   - Body: 5-line max. Pattern, why, fix, fail-mode, link to first retro.
5. Update each source retro's frontmatter `promoted: true` and add `promoted_to: .claude/rules/<topic>.md`.
6. Remove the promoted candidate lines from `MEMORY.md`.
7. Commit suggestion: `git commit -m "promote: <topic> rule from N retros"`.

## Refusals
- Refuse if no candidate has ≥3 retros — print why each falls short.
- Refuse if user attempts to promote a single retro — pattern recognition requires repetition.
- Refuse if scope conflicts with an existing rule (ask user to merge manually).

## Why this exists
Coleman/openaitoolshub documented "315-stale-files in 2 months" rot when every observation became a memory. This gate ensures only repeat patterns become permanent context cost.
