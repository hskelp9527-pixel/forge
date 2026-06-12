# Forge

Personal workflow skills for Codex and Claude.

## Skill Map

| Category | Skill | Use when |
| --- | --- | --- |
| Router | `forge-system` | You are unsure which Forge skill should handle the request. |
| Project rules | `forge-init` | A repo needs `AGENTS.md`, docs taxonomy, or task-package rules. |
| Product PRD | `forge-deep-prd` | A new product, major module, business line, competitor analysis, or product model needs deep thinking. |
| Task package | `forge-task-plan` | A requirement needs PRD, `feature_list.json`, `progress.md`, handoff, or approval before coding. |
| Startup | `forge-startup` | A project needs local startup, dependency/env/database checks, health checks, or `init.sh`. |
| AI workflow | `forge-ai-flow` | AI generation/analysis needs stage boundaries, provider verification, history, export, or fallback rules. |
| Ship | `forge-ship` | Work needs commit, push, review, PR, merge, or deploy follow-through. |

Forge uses one thin router plus six capability skills. They are stored as standalone top-level skill directories so Codex and Claude show only one visible entry per skill.

Old project-specific skill folders, obsolete workflow packs, and visible `*-pack` wrappers have been removed. Project-specific behavior should live in each project's own `AGENTS.md`, docs, or overlay package.

## Install

See `skills/forge-system/README.md`.
