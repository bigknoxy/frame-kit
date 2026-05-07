# Security Policy

## Reporting

Email **joshua.knox@fhlbtopeka.com** with the subject `[frame-kit security]`. Do not open a public issue.

Expect acknowledgement within 2 business days.

## Scope

In scope:
- Bypass of `require-spec` / `pii-scan` / `audit-log` hooks.
- Audit-log tampering not detected by `verify-audit.sh`.
- Secret exfiltration paths in templates / CI.
- Privilege issues in subagents (planner/executor/compliance).

Out of scope:
- Issues in upstream Claude Code itself (report to Anthropic).
- DoS by feeding huge specs.

## Disclosure

Coordinated. Fix → private patch → public advisory once users have updated.
