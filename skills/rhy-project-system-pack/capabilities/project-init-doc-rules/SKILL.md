---
name: project-init-doc-rules
description: Use when initializing a new project or cleaning up an existing repo's project rules, AGENTS.md, docs directory taxonomy, task package workflow, feature_list.json, progress.md, or handoff documentation rules. Helps establish concise project-local rules before coding.
---

# Project Init Doc Rules

This standalone skill is now part of the broader `rhy-project-system` skill family. Use it directly for project documentation initialization, or use `rhy-project-system` when the task may also need PRD / task-package routing.

Use this skill before coding when a repo needs project-level working rules, document storage rules, or handoff-ready task package conventions.

## Goal

Create a small, durable documentation system:

- `AGENTS.md` for routing rules and critical constraints.
- `docs/` categorized by capability.
- `docs/tasks/` for executable task packages.
- `feature_list.json` for user-verifiable items.
- `progress.md` for continuation notes.

Keep `AGENTS.md` short. Put detailed process, bug lessons, domain plans, and long-lived knowledge in dedicated docs.

## First Scan

Before writing rules:

1. Read existing `AGENTS.md`, `CLAUDE.md`, `README.md`, and `docs/` if present.
2. Check whether the repo already has task packages or document categories.
3. Identify the project type, active app entry, build/test commands, deployment path, and sensitive files.
4. Preserve stronger repo-local conventions when they already exist.

## Recommended Docs Taxonomy

Use Chinese capability folders when the project works primarily in Chinese:

```text
docs/
  AGENTS.md
  项目规划/
  系统架构/
  系统基座/
  开发任务/
  tasks/
  资产能力/
  业务工具/
  部署运维/
  验收测试/
  改动记录/
```

Adjust names to the project domain. Avoid vague folders such as `misc`, `temp`, `new`, or `其他`.

Folder meanings:

- `项目规划/`: roadmap, phases, product scope.
- `系统架构/`: architecture, module boundaries, code placement.
- `系统基座/`: auth, org, permissions, storage, logging, config, runtime foundations.
- `开发任务/`: stage packages and capability plans.
- `tasks/`: executable handoff packages.
- `资产能力/`: assets, records, reusable data objects.
- `业务工具/`: business workflows and domain modules.
- `部署运维/`: local startup, deployment, monitoring, backup.
- `验收测试/`: QA plans, browser checks, evidence indexes.
- `改动记录/`: changelog, migration notes, retrospectives.

## AGENTS.md Rules

`AGENTS.md` should include:

- project identity and active source of truth
- must-read docs index
- docs storage rules
- task package rules
- build/test/start commands
- security and secret rules
- git/deploy rules
- forbidden actions

Do not use `AGENTS.md` as a diary or bug knowledge base. Add a short routing rule in `AGENTS.md`, then store details in a dedicated project doc.

## Standard Task Package

Use `docs/tasks/<YY-MM-DD>-<task-name>/` for medium or handoff work.

Required files:

```text
prd.md
feature_list.json
progress.md
evidence/
  screenshots/
  logs/
```

Use this when the user asks for PRD, task package, development package, "先别开发", "先给方案", "梳理需求", "后续 agent 接手", or the task spans modules/user paths.

`feature_list.json` items must start with `passes: false` and include:

- `id`
- `feature`
- `user_steps`
- `acceptance`
- `passes`
- `evidence`
- `notes`

Set `passes: true` only after user-path validation with evidence.

`progress.md` must record each round:

- what was completed
- changed files
- tests and evidence
- remaining work
- unresolved failures
- next recommended step
- git status / commit state

## Intake Rule

For medium or unclear work, use `task-intake-prd-plan` before implementation:

1. Scan repo rules, docs, and relevant code.
2. Restate user input, agent understanding, feedback, alternate paths, acceptance criteria, and forbidden actions.
3. Wait for user confirmation.
4. Create the task package.
5. Implement only after the approved package exists.

## Validation

For documentation-only initialization:

- verify required files exist
- validate JSON files
- grep for stale paths or contradictory rules
- do not claim runtime readiness unless build/test/browser checks actually ran

For development rounds:

- run the project-specific checks
- update `progress.md`
- keep `feature_list.json` truthful
- do not mark unverified items as passing

## Output Shape

When finished, report:

- created or updated rule files
- docs taxonomy chosen
- task package path, if any
- validation performed
- remaining risks or decisions
