---
description: Weekly FRAME scorecard. Runs golden task set, computes metrics, writes report. FRAME → Evaluate step.
argument-hint: [--filter=<tag>]
---

Produce the weekly FRAME scorecard.

## Procedure

1. Find `golden-tasks/manifest.yaml`. If missing, scaffold from `${CLAUDE_PLUGIN_ROOT}/skills/golden-task-set/manifest.example.yaml` and exit with instructions.
2. Filter tasks per `$ARGUMENTS` (e.g., `--filter=stack:python`).
3. For each task:
   - Apply the fixture
   - Submit `prompt.md` to a fresh Claude Code session (or current — note the choice in the report)
   - Run `grader.sh` if present
   - Record: pass/fail, wall time, # of agent turns, # of human corrections (count of user messages)
4. Compute aggregates:
   - **Task success rate** = pass / total
   - **Review rework rate** = (# specs that went DRAFT→DRAFT before APPROVED on real branches this week) / (# specs created)
   - **Escaped defects** = count of incidents tagged `frame-pilot` in tracker (ask user for input if no integration)
   - **Median time-to-merge** = from `git log` on branches that merged this week
5. Write `.frame/scorecards/YYYY-WW.md`:
   ```
   # FRAME Scorecard — Week of <date>

   | Metric | This week | Last week | 30-day target | Status |
   |---|---|---|---|---|
   | Task success rate | X% | Y% | Z% | ✅/⚠️/❌ |
   | Rework rate | ... | ... | ... | ... |
   | Escaped defects | ... | ... | ... | ... |
   | Median TTM | ... | ... | ... | ... |

   ## Per-task results
   - T001: PASS / 4m / 6 turns
   - ...

   ## Regressions vs last week
   - ...

   ## Recommended actions
   - ...
   ```
6. Print a 5-line summary to user.

## Rules
- Never modify task prompts or graders during a run.
- If a task fails 3 weeks running, flag for retirement review — do not auto-archive.
- Report includes both raw and trend data; no cherry-picking.
