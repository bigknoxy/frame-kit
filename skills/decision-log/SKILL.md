---
name: decision-log
description: Append a row to docs/decisions/DECISIONS.md when a spec moves to APPROVED or IMPLEMENTED. Use when a spec's status frontmatter changes, when /handoff completes, or when the user asks for a decision log / ADR / change history.
---

# Decision Log

Maintains an audit-grade decision record (ADR-style) drawn directly from spec frontmatter. Auditors get a single chronological view of what changed, why, and which controls applied.

## When to invoke
- User says "decision log", "ADR", "change history", "what changed in this release"
- After `/handoff` completes a milestone
- After a spec status flips to APPROVED or IMPLEMENTED

## Procedure

1. Find every `specs/*.md` with frontmatter `status: APPROVED` or `IMPLEMENTED`.
2. For each, parse frontmatter: `id`, `status`, `risk`, `controls`, `owner`, `created`.
3. Read first paragraph of `## 2. Goal State` as the decision summary.
4. Open or create `docs/decisions/DECISIONS.md`. Header (only on creation):
   ```
   # Decisions Log

   | Date | Spec ID | Status | Risk | Controls | Owner | Decision |
   |------|---------|--------|------|----------|-------|----------|
   ```
5. For each spec: if its `id` is missing from the table OR its current status differs from the recorded one, append a new row (do not edit prior rows — append-only).
6. Compute SHA256 of the new entry; append entry hash to `.frame/audit.log` via `audit-log.sh` style line.
7. Print summary: N rows added, M unchanged.

## Rules
- Append-only. Past entries are immutable evidence.
- Do not infer controls — if frontmatter is empty, mark `[]` and surface a warning.
- If frontmatter is missing entirely, suggest user run `/spec` template fixup; do not autofill.
