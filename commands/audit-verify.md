---
description: Verify .frame/audit.log hash-chain integrity. Auditor evidence command.
---

Run hash-chain integrity check on the local audit log.

## Procedure
1. Run: `bash ${CLAUDE_PLUGIN_ROOT}/hooks/verify-audit.sh`.
2. Print the result verbatim.
3. If BROKEN, advise: do not merge until investigated. Surface line numbers and treat as a Tier 3 incident.

## Output formats
- OK → tell user count + head hash
- BROKEN → tell user line number(s), refuse to mark anything PASS for compliance.
