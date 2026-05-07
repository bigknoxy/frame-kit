# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [SemVer](https://semver.org/).

## [Unreleased]

## [0.1.0] - 2026-05-06

### Added
- FRAME-loop scaffold: `/frame-init`, `/spec`, `/handoff`, `/scorecard`, `/retro`, `/promote-learning`, `/audit-verify`.
- Subagents: `planner`, `executor`, `compliance-reviewer`.
- Hooks: `require-spec`, `pii-scan`, `audit-log`, `spec-changelog`, `scorecard-regression`, `verify-audit`.
- Skills: `decision-log`, `retro`, `promote-learning`.
- Templates: spec, Azure Pipelines (TS/Py/.NET), pre-commit, CLAUDE.md.
- Diátaxis docs (tutorials/how-to/reference/explanation).
- Hash-chained append-only audit log per repo.
- Path-scoped `.claude/rules/<topic>.md` self-learning pattern.

### Security
- PII pre-write block on SSN/AWS-key/credit-card/account/routing patterns.
- gitleaks + semgrep + dep-audit in CI templates.

[Unreleased]: https://github.com/bigknoxy/frame-kit/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/bigknoxy/frame-kit/releases/tag/v0.1.0
