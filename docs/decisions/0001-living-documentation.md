# ADR 0001: Living documentation via Diátaxis + auto-generated artifacts

- Status: Accepted
- Date: 2026-05-06
- Owner: @bigknoxy

## Context

frame-kit ships governance and FRAME-loop tooling to a regulated org. Stale docs in this kind of repo are not just annoying — they lie to auditors and onboard citizen-devs incorrectly.

## Decision

Three layers, each with clear ownership:

1. **Hand-written docs** organized by [Diátaxis](https://diataxis.fr/): tutorials / how-to / reference / explanation. PR template forces a docs checkbox; CI does not yet enforce it (future).
2. **Auto-generated artifacts** from authoritative sources:
   - `docs/CHANGELOG.md` — appended by `spec-changelog.sh` hook on `IMPLEMENTED` flip.
   - `docs/decisions/DECISIONS.md` — appended by `decision-log` skill from spec frontmatter.
   - `.frame/audit.log` — append-only hash chain (not committed; per clone).
3. **Self-learning artifacts** that surface without manual write:
   - `/retro <id>` captures lessons (gated on surprise + non-obvious + future-relevant).
   - `/promote-learning` graduates ≥3 retros sharing scope into `.claude/rules/<topic>.md`.

## Consequences

- Drift cost is bounded: auto-generated docs cannot lag committed code.
- `CONTRIBUTING.md` says "lying doc = bug; fix in same PR" — culture lever, not a hook (yet).
- ADRs live under `docs/decisions/` numbered. This file is the seed.

## Alternatives considered

- README-only — too much for one file at this scope.
- Wiki — externalizes governance docs, kills `git blame`, breaks audit linkage.
- Doc-as-code generator (mkdocs/sphinx) — premature; revisit at v0.3.
