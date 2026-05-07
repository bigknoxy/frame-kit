# Contributing to frame-kit

frame-kit dogfoods FRAME. Same loop applies to changes here: spec → plan → execute → review.

## Branch model

- `main` is protected. Direct push blocked except for `bigknoxy` (owner override during bootstrap).
- All other contributors: feature branch → PR → review → merge.
- Branch naming: `<type>/<slug>` — types: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`.

## PR workflow

1. Create branch: `git checkout -b feat/my-change`
2. Write a spec in `specs/` (use `templates/spec.md`). Mark APPROVED before edits land.
3. Commit small, logically scoped. Follow Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).
4. Push: `git push -u origin feat/my-change`
5. Open PR: `gh pr create --fill`
6. CI runs: spec gate, lint, tests, audit-log artifact upload.
7. Squash-merge once approvals + green CI.

## Local dev loop

```bash
# Install plugin from this directory
/plugin marketplace add /Users/<you>/code/frame-kit
/plugin install frame-kit@frame-kit-local

# Restart Claude Code session
/help   # confirm /frame-init, /spec, /handoff, /scorecard appear
```

Edit hooks/agents/skills → restart session → re-test.

## Testing changes

Hook scripts under `hooks/` are bash. Test in isolation:

```bash
# Example: dry-run require-spec
echo '{"tool_input":{"file_path":"src/foo.ts"}}' | bash hooks/require-spec.sh
```

End-to-end smoke test in a throwaway repo:

```bash
mkdir /tmp/frame-smoke && cd /tmp/frame-smoke && git init
# In Claude Code:
/frame-init
/spec FAKE-1 add health endpoint
# edit spec → APPROVED
/handoff fake-1-add-health-endpoint
/audit-verify
```

## Adding a new hook / agent / skill / command

1. Drop file in correct dir (`hooks/`, `agents/`, `skills/<name>/SKILL.md`, `commands/`).
2. If hook: register in `hooks/hooks.json`.
3. Document in README.md table.
4. Add a how-to in `docs/how-to/` if user-facing.
5. Update `CHANGELOG.md`.

## Documentation (Diátaxis)

Docs live under `docs/` split four ways:

- `docs/tutorials/` — learning by doing (a complete novice working through a real change)
- `docs/how-to/` — task-oriented recipes (you know what you want, just need the steps)
- `docs/reference/` — dry, accurate spec (frontmatter fields, hook contracts, control mapping)
- `docs/explanation/` — why decisions exist (FRAME rationale, threat model, governance philosophy)

If unsure, ask: is the reader *learning*, *doing*, *looking up*, or *understanding*?

## Living documentation rules

- Every new feature ships with at least one doc update — usually how-to + reference.
- Every breaking change updates `CHANGELOG.md` under `## [Unreleased]` until cut.
- Decisions worth preserving (architecture, security, governance trade-offs) go in `docs/decisions/` as ADRs.
- README is the front door; keep it terse and link out.
- If a doc lies about current behavior, that is a bug — fix the doc in the same PR that changes the behavior.

## Releases

Version in `.claude-plugin/plugin.json` follows SemVer.

```bash
# Cut a release
git tag -a v0.2.0 -m "0.2.0: <highlights>"
git push origin v0.2.0
gh release create v0.2.0 --generate-notes
```

`CHANGELOG.md` `[Unreleased]` block becomes the release notes seed.

## Code of conduct

Be kind. Assume good faith. Keep critique on the artifact, not the person.
