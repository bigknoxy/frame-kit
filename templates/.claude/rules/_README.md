# Path-scoped Rules

Files here are loaded **only when matching paths are touched** by Edit/Write/Read. This keeps CLAUDE.md lean and prevents per-turn token bloat.

## Rule file format
```
---
scope: ['glob1', 'glob2']
loaded_when: [Edit, Write, Read]   # tools that trigger load
---
# Rule: <topic>

5-line max body. Pattern → why → fix → fail-mode → link.
```

## Provenance
Rules graduate here from `docs/retros/*.md` via `/promote-learning` after ≥3 retros share scope/tag.
Never hand-edit unless reverting a bad rule. Always note source retros in body.

## Examples that should live here
- `sql.md` — query patterns proven to break under load
- `pii.md` — fields requiring redaction beyond regex catch
- `migrations.md` — staging order constraints from prior incidents
- `auth.md` — token handling lessons from compliance reviews
