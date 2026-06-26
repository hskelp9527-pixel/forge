# Forge

Personal workflow assets for Codex and Claude.

This repository has three layers:

- `skills/`: core Forge skills for project rules, task planning, startup checks, deploy inspection, and shipping.
- `jason-skills/`: personal non-core skills that are useful for Jason's workflow but should not carry the Forge name.
- `external-skill-sources/`: install-source records for third-party skills Jason commonly uses. Store URLs and install commands here, not copied third-party source code.

## Core Forge Skills

| Category | Skill | Use when |
| --- | --- | --- |
| Project rules | `forge-init` | A repo needs `AGENTS.md`, docs taxonomy, or task-package rules. |
| Task package | `forge-task-plan` | A requirement needs PRD, `feature_list.json`, `progress.md`, handoff, or approval before coding. |
| Startup | `forge-startup` | A project needs local startup, dependency/env/database checks, health checks, or `init.sh`. |
| Deploy server | `forge-deploy-server` | A remote server needs read-only checks for process, env, DB, health, and logs after a web issue. |
| Talk | `forge-talk` | Current context, task goal, remaining work, and next-agent prompt need a quick continuation brief. |
| Ship | `forge-ship` | Work needs commit, push, review, PR, merge, or deploy follow-through. |

## Jason Skills

| Skill | Origin | Use when |
| --- | --- | --- |
| `jason-copy-brief` | former `forge-copy` | A source feature should be reused or migrated as a Copy Brief before coding. |
| `jason-ai-flow-review` | former `forge-ai-flow` | AI generation/analysis needs provider, history, export, or stage-boundary review. |
| `jason-repo-activity-review` | former `forge-github-check` | Recent commits, authors, or branch drift need a read-only check. |
| `jason-deep-prd` | former `forge-deep-prd` | A product or major module needs deeper PRD thinking before task packaging. |

Old project-specific skill folders, obsolete workflow packs, and visible `*-pack` wrappers have been removed. Project-specific behavior should live in each project's own `AGENTS.md`, docs, or overlay package.

## Install

See `skills/README.md`, `jason-skills/README.md`, and `external-skill-sources/README.md`.
