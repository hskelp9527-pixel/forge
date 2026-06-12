# Task Intake Plan Module

Use this module for medium, unclear, multi-module, or handoff work.

## Trigger

Use when the user asks for:

- PRD
- 任务包 / 开发包
- 先梳理需求
- 先别开发
- 后续 agent 接手
- feature_list / progress
- 我确认后再开发

## Procedure

1. Read project rules and relevant docs.
2. Inspect affected code before final conclusions.
3. Restate:
   - user original request
   - agent understanding
   - agent feedback
   - alternate paths
   - accepted / not accepted / pending decisions
4. Define:
   - task count
   - affected modules
   - out of scope
   - BDD acceptance scenarios
   - recommended quality mode
   - forbidden actions
5. Wait for user approval.
6. Create `docs/tasks/<YY-MM-DD>-<task-name>/`.
7. Write `prd.md`, `feature_list.json`, `progress.md`, and `evidence/`.

## Required Files

### prd.md

Must include:

- user input
- agent feedback
- alternate paths
- current project facts
- scope and non-goals
- BDD scenarios
- quality mode recommendation
- forbidden actions
- handoff instructions

### feature_list.json

Each item must include:

- `id`
- `feature`
- `user_steps`
- `acceptance`
- `passes`
- `evidence`
- `notes`

### progress.md

Every execution round records:

- completed work
- changed files
- tests and evidence
- remaining work
- unresolved failures
- next step
- git status / commit state

## Closeout

Do not claim complete unless:

- feature status is truthful
- evidence exists for every passing item
- `progress.md` is updated
- dirty worktree is explained
