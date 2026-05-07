---
name: frame-loop
description: Reference for the FRAME loop methodology — Focus, Requirements, Automate, Multi-agent, Evaluate. Load when discussing methodology, onboarding citizen devs, or making process decisions.
---

# FRAME Loop

Source: Neueon "Agentic Coding Works When Technique Leads."

## Steps

| Step | Goal | Artifact in this kit | Executive metric |
|---|---|---|---|
| **F**ocus | One business-critical workflow | `.frame/focus.md` | Cycle time reduction |
| **R**equirements | Executable spec | `specs/<slug>.md` (template enforced) | First-pass approval rate |
| **A**utomate | Guardrails in pipeline | `azure-pipelines.yml` + hooks | Defect escape rate |
| **M**ulti-agent | Planner ↔ Executor handoff | `planner` + `executor` subagents, plan.md | Deployment reliability |
| **E**valuate | Weekly cadence on golden set | `golden-tasks/` + `/scorecard` | Task success rate |

## Core principle
> Agentic coding amplifies clarity or ambiguity, discipline or drift, measurement or guesswork.

## When to invoke each
- New repo? → `/frame-init`
- New ticket? → `/spec <ticket>`
- Approved spec? → `/handoff <slug>`
- End of week? → `/scorecard`

## Where things live in this repo
- Specs: `specs/`
- Plans: `specs/*.plan.md`
- Compliance reviews: `specs/*.compliance.md`
- Audit log: `.frame/audit.log` (append-only, hash-chained)
- Scorecards: `.frame/scorecards/YYYY-WW.md`
- Focus doc: `.frame/focus.md`

## Citizen-dev guardrails baked in
- Cannot edit code without an APPROVED spec
- Tier 3 changes always need a named human reviewer
- PII patterns blocked at write-time
- All actions logged for SOX-style audit trail
