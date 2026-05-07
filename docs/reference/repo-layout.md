# Reference: Repo Layout

```
frame-kit/
├── .claude-plugin/
│   ├── plugin.json              # plugin manifest (name, version, author)
│   └── marketplace.json         # local marketplace registration
├── .github/
│   ├── workflows/ci.yml         # shellcheck + yamllint + audit-verify smoke
│   ├── ISSUE_TEMPLATE/          # bug.md, feature.md
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── CODEOWNERS
├── agents/                      # subagents (planner, executor, compliance-reviewer)
├── commands/                    # slash commands (/frame-init, /spec, /handoff, ...)
├── hooks/
│   ├── hooks.json               # registration: PreToolUse / PostToolUse
│   └── *.sh                     # bash hook scripts
├── skills/
│   ├── decision-log/SKILL.md
│   ├── retro/SKILL.md
│   └── promote-learning/SKILL.md
├── templates/                   # copied into target repo by /frame-init
│   ├── spec.md
│   ├── CLAUDE.md
│   ├── .pre-commit-config.yaml
│   ├── azure-pipelines/
│   └── .claude/rules/_README.md
├── docs/                        # Diátaxis-organized
│   ├── tutorials/
│   ├── how-to/
│   ├── reference/
│   ├── explanation/
│   └── decisions/               # ADRs
├── CHANGELOG.md
├── CONTRIBUTING.md
├── SECURITY.md
├── LICENSE
└── README.md
```

## Where things go

| Adding... | Put it in... |
|---|---|
| Slash command | `commands/<name>.md` (frontmatter: description, argument-hint) |
| Subagent | `agents/<name>.md` (frontmatter: name, description, tools) |
| Skill | `skills/<name>/SKILL.md` (frontmatter: name, description) |
| Hook script | `hooks/<name>.sh` + register in `hooks/hooks.json` |
| Template (copied to target repo) | `templates/<path>` |
| Architecture decision | `docs/decisions/NNNN-title.md` (ADR) |
| Audit/governance reference | `docs/reference/governance-mapping.md` |

## What is NOT in the repo (gitignored)

- `.frame/` — runtime audit log, per-clone
- `node_modules/`, `__pycache__/`, `.venv/`, `bin/`, `obj/`
- `.env*` (except `.env.example`)
- `.DS_Store`, IDE config dirs

See `.gitignore` for the full list.
