# Tutorial: Your First FRAME Spec (10 minutes)

End state: a real merged change with full FRAME evidence trail.

## Prerequisites
- Claude Code installed
- frame-kit plugin installed (`/plugin install frame-kit@frame-kit-local`)
- A repo bootstrapped with `/frame-init` (or this repo)

## Steps

### 1. Pick something tiny
A README typo, a one-line bugfix, a missing log statement. Tier 1.

### 2. `/spec FAKE-1 fix typo in README intro`
Answer the prompts. Mark **Tier 1**. Three acceptance tests can be:
1. README contains corrected text
2. No other files changed
3. Build still passes

### 3. Open `specs/fake-1-fix-typo.md`. Edit two things:
- Mark `[x]` next to Tier 1
- Change last line to: `_Spec status: APPROVED_`

### 4. `/handoff fake-1-fix-typo`
Watch the planner emit one milestone. Approve. Watch executor make the change. Compliance reviewer auto-skipped for Tier 1.

### 5. `git diff` — verify only intended change.

### 6. Commit + push. CI runs spec gate, lint, tests. Green = merge.

### 7. `/scorecard`
Sets up `golden-tasks/` if not present. Skip the run for now — you'll do this weekly.

## What you just produced (audit evidence)
- `specs/fake-1-fix-typo.md` — the spec
- `specs/fake-1-fix-typo.plan.md` — planner output + execution record
- `.frame/audit.log` — hash-chained log of every Edit/Write
- (later) `docs/CHANGELOG.md` — auto-appended when status flips to IMPLEMENTED

## Next
- `how-to/citizen-dev-onboarding.md` — task-style guide
- `reference/governance-mapping.md` — what each artifact proves to auditors
