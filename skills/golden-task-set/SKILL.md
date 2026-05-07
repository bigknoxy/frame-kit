---
name: golden-task-set
description: Curate and run the FRAME golden task set — 25+ stable representative tasks used to evaluate agentic coding quality each week. Use when adding/reviewing tasks or producing the weekly scorecard.
---

# Golden Task Set

Anchor of the FRAME **Evaluate** step.

## Structure

```
golden-tasks/
├── README.md          # criteria, ownership, last review date
├── manifest.yaml      # list of tasks with metadata
└── tasks/
    ├── T001-fix-billing-rounding/
    │   ├── prompt.md       # what the agent receives
    │   ├── expected.md     # acceptance criteria — observable
    │   ├── grader.sh       # exit 0 = pass, 1 = fail (optional)
    │   └── fixture/        # repo state to clone before run
    └── T002-...
```

## Curation rules
- Min 25 tasks at all times.
- Coverage targets: 40% bug fixes, 30% API/feature extensions, 20% migrations, 10% refactors.
- Each task tagged with stack(s), risk tier, est. minutes.
- Quarterly senior engineer review — tasks that no longer represent real work are retired (not deleted; moved to `golden-tasks/archive/`).

## Adding a task
1. Capture from a real merged PR.
2. Strip the diff; keep the spec/ticket as `prompt.md`.
3. Encode acceptance as test commands in `grader.sh` if possible.
4. Update `manifest.yaml`.

## Running
- `/scorecard` runs all (or filtered) tasks, records pass/fail + median time-to-merge proxy + rework count.
- Output → `.frame/scorecards/YYYY-WW.md`.

## What to track in scorecard
- Task success rate (pass/total)
- Review rework rate (% specs needing revision before APPROVED)
- Escaped defects (production incidents tagged to FRAME-merged work)
- Median time from spec APPROVED → merge

## Anti-patterns to avoid
- Don't add synthetic toy tasks — they game the scorecard.
- Don't auto-update tasks based on agent output — that's measuring against itself.
- Don't ship a model/prompt change without re-running the full set first.
