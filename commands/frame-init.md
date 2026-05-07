---
description: Interactive bootstrap. Scaffolds repo with FRAME loop baked in (spec dir, CI, hooks, CLAUDE.md, governance docs). FRAME → Focus step.
---

You are running the FRAME loop **Focus** step + initial scaffold.

## Procedure

1. Check current directory. If not a git repo, ask: "Init git repo here? (y/n)" — if yes, run `git init`.
2. Ask user (one question at a time using AskUserQuestion):
   - **Pilot workflow** (one of: API endpoint changes, Bug fixes, Migrations/refactors, Frontend feature dev, Other)
   - **30-day success metrics** — three numeric targets (e.g., "PR cycle time -30%", "first-pass approval +50%", "escaped defects ≤ 2/sprint")
   - **Primary stack(s)** — TS/Node, Python, .NET, multi
   - **Risk tier default** — 1, 2, or 3
   - **Compliance scope** — multi-select: SOX, FFIEC, GLBA, PCI, none
3. Create files in current dir:
   - `specs/.gitkeep`
   - `.frame/audit.log` (empty, with header `# FRAME audit log — append-only`)
   - `.frame/focus.md` — captures answers + 30-day targets w/ today's date as start
   - `CLAUDE.md` — project rules (use template at `${CLAUDE_PLUGIN_ROOT}/templates/CLAUDE.md`)
   - `azure-pipelines.yml` — copy from `${CLAUDE_PLUGIN_ROOT}/templates/azure-pipelines/azure-pipelines.yml`
   - `azure-pipelines/ci-snippets/*.yml` — copy each file from `${CLAUDE_PLUGIN_ROOT}/templates/azure-pipelines/ci-snippets/`
   - `.gitignore` — append `.frame/audit.log` (audit log persists via CI artifact, not git)
   - `.pre-commit-config.yaml` — from `${CLAUDE_PLUGIN_ROOT}/templates/.pre-commit-config.yaml`
   - `docs/governance.md` — copy `${CLAUDE_PLUGIN_ROOT}/docs/governance-mapping.md`
   - `docs/citizen-dev.md` — copy `${CLAUDE_PLUGIN_ROOT}/docs/citizen-dev-onboarding.md`
   - `dependency-allowlist.txt` — empty with header comment
4. If user has `gh` CLI and a remote, offer to create a `frame-pilot` branch.
5. Print next-step checklist:
   ```
   ✓ Repo scaffolded.
   Next:
     1. Run /spec <ticket> to author your first executable spec.
     2. Mark spec status APPROVED in the file.
     3. Run /handoff <slug> to invoke planner→executor.
     4. After milestone(s), run /scorecard for weekly metrics.
   ```

## Rules
- Never overwrite existing files without asking.
- If `azure-pipelines.yml` exists, write a `.frame.yml` next to it and ask user to merge manually.
- Always create `.frame/focus.md` even if other files skipped — it's the FRAME memory anchor.
