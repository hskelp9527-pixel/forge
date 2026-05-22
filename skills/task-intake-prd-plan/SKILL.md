---
name: task-intake-prd-plan
description: Requirement confirmation and auditable task-package workflow for repo changes that should not jump straight into coding. Use when the user says task prd plan, 确认需求, 先聊需求, 先看代码, 先扫描项目, 先给方案, 先别开发, 我确认后再开发, or asks for PRD / development plan / process log / agent handoff. Default to demand clarification, code inspection, solution restatement, BDD acceptance scenarios, and user approval before choosing PRD writing, task-package creation, or development. Enforce feature_list.json, progress.md, round-close checks, main-agent audit, document naming, agent self-scan instructions, task claim/completion records, and no execution until the user accepts the agent's restated requirements, acceptance criteria, and forbidden actions.
---

# Task Intake PRD Plan

## Overview

Use this skill to turn a fuzzy or high-impact codebase request into a confirmed, executable, auditable task package before implementation starts. The default job is not "write a PRD"; the default job is to make the requirement clear enough that the user can decide whether the current stage should produce a PRD, create a handoff-ready task package, or proceed to development.

Do not treat the user's description as the whole requirement. Every intake must separate what the user said from what the agent thinks: the agent's understanding, feedback, suggestions, alternative ways to think about the problem, reminders, risks, and open questions must be visible before anything becomes executable.

When the work needs multi-round execution, future-agent handoff, or durable review, this skill must produce a task package that includes:

- `prd.md` or the repo-standard PRD / development plan document
- `feature_list.json` for machine-readable feature tracking
- `progress.md` for round-by-round continuation notes
- an optional `evidence/` directory for screenshots, logs, and command outputs


## Superpower Brainstorming Bridge

If the standalone `superpower-brainstorming` skill is installed and the user explicitly asks for `Superpower:Brainstorming`, `头脑风暴`, `brainstorm`, multi-approach exploration, or idea shaping before PRD/task planning, run a lightweight brainstorming preflight before the normal intake workflow.

Use this bridge as an upstream thinking phase, not as a replacement for this skill:

1. Explore the project context first, then ask clarifying questions one at a time when the answer changes scope, UX, data risk, cost, or acceptance criteria.
2. Present 2-3 approaches with trade-offs and a recommendation before freezing requirements.
3. Present the chosen design or decision package and get user approval before writing formal task artifacts or developing.
4. When the repository has a stronger document convention, write the approved design into the repo task package / PRD location instead of the default `docs/superpowers/specs/` path.
5. Do not hand off to `$superpower-writing-plans` unless that skill is actually installed and the user wants the full Superpower chain. In this project, the default next step after approved brainstorming is this skill's normal PRD / `feature_list.json` / `progress.md` task-package flow.
6. Keep this bridge proportional: for small reversible tasks, the brainstorming output can be a short `需求输入、Agent 反馈与换路思考` section; for medium or multi-agent tasks, preserve the accepted brainstorming decisions in `prd.md` and link them from `progress.md`.

This bridge must not weaken the hard rules below: no implementation before approved requirements, no formal task package before approval, and no `passes: true` without evidence.

## Workflow

1. Read repo rules and output constraints first.
Read `AGENTS.md`, any repo-local instructions, and the target document format before judging the request. If the user references an existing planning doc, open it first and mirror its structure unless the user wants a better structure.

2. Inspect code before concluding.
Do not trust the user's wording or old docs as the source of truth. Scan the real modules, routes, APIs, tables, caches, and admin pages that the request touches. Use the checklist in [references/workflow.md](references/workflow.md) to decide what to inspect.

3. Run multi-round clarification.
If scope, counting rules, permissions, ownership, rollout, or output expectations are ambiguous, ask targeted follow-up questions. Do not collapse multiple important decisions into one vague summary. After each round, summarize:
- confirmed facts
- unresolved decisions
- your current default recommendation

4. Add agent feedback and alternative thinking to the user's description.
Before restating the solution, output a `需求输入、Agent 反馈与换路思考` section. It must include:
- `用户原始描述`: faithful summary of the user's stated goal and constraints
- `Agent 理解`: the agent's own restatement of goal, success criteria, affected area, and likely intent
- `Agent 反馈`: 3-7 concrete items labeled `建议`, `提醒`, `风险`, `待确认`, or `换个思路`
- `换路思考`: 1-3 alternative solution frames that do not merely accept the user's first implementation path
- `建议采纳状态`: `建议采纳`, `暂不采纳`, or `待用户决定`

Agent feedback must surface missing context, contradictions, hidden risks, over-scoped work, simpler alternatives, user-impact concerns, validation gaps, and genuinely different ways to solve the same underlying problem. Do not stop at "whether to do it"; include "could this be solved from another angle?" Examples include smaller MVP slices, process changes instead of features, automation instead of UI, validation-before-build, config/rules instead of hardcoded behavior, or operational playbooks instead of product changes.

The `换路思考` section must compare the user's likely path against at least one alternate path. If there is no better alternate path, explicitly write why the user's path is still the strongest route. Do not leave the section empty.

If there is no meaningful objection or improvement, explicitly write `未发现需要改变方案的关键风险或反对意见，但仍已检查是否存在更小、更稳或不同路径`.

Do not present agent feedback as user-approved requirements. Only escalate a feedback item into a user question when it changes scope, cost, user experience, data risk, permission behavior, or acceptance criteria.

5. Restate the solution and BDD acceptance scenarios.
Before writing PRD documents or starting development, restate the work back to the user. Include:
- how many development tasks there are
- what each task is meant to solve
- why it should be developed
- which modules or systems it will affect
- what is explicitly out of scope
- 2-5 BDD-style Given / When / Then acceptance scenarios
- recommended quality mode: `轻量验证`, `关键路径 TDD`, or `完整 TDD`
- forbidden actions that the agent must not perform

Wait for user approval. If the user does not accept the restated requirements, acceptance criteria, and forbidden actions, continue clarification and restate again.

6. Recommend the next stage.
After the restatement is stable, tell the user which next stage is more suitable and why:
- Write PRD / development plan when the work is multi-agent, multi-module, high-risk, or needs durable handoff.
- Start development when the task is already narrow, reversible, and has clear acceptance scenarios.
- Continue clarification when requirements still contain material branching choices.

Do not force a PRD when immediate development is the better user outcome. Do not start development when a PRD or handoff plan is needed.

7. Write formal artifacts only after approval.
The usual outputs are:
- PRD + development plan
- feature tracking file (`feature_list.json`) for multi-round or handoff work
- continuation log (`progress.md`) for multi-round or handoff work
- process log
- optional status update to older task docs
Use the templates in:
- [references/output-templates.md](references/output-templates.md)
- [references/task-package-template.md](references/task-package-template.md)

8. Define execution requirements, not just features.
If the plan is for future development, include the recommended quality mode and wait for user confirmation before making it mandatory:
- `轻量验证`: for small, low-risk, reversible changes; no formal TDD required, but still require focused smoke or user-path validation
- `关键路径 TDD`: for medium-risk work; use TDD only on core business logic, permissions, data transforms, API contracts, or regression-prone paths
- `完整 TDD`: for high-risk, multi-module, payment/credit/permission/data-loss/security flows; require failing checks before implementation across affected paths

Always define BDD-style acceptance scenarios before development. BDD describes the user-visible success criteria; TDD is an optional execution discipline chosen after the user confirms the quality mode. Do not claim TDD unless a failing check was actually written and observed before implementation.

For any selected quality mode, include the required delivery standard:
- explain why this mode fits the task size, risk, and token budget
- define required checks before execution
- verify with the selected mix of headful, headless, and smoke validation
- explain success in language a non-programmer can understand
Use [references/verification-requirements.md](references/verification-requirements.md) when writing these sections.

9. Require agent handoff discipline.
When a PRD, plan, or development instruction is intended for another agent, explicitly require the receiving agent to:
- open the document, then independently scan the relevant code files before deciding how to implement
- restate the work plan, acceptance criteria, forbidden actions, and which earlier agent suggestions were user-approved before coding
- wait for user approval if the user has not accepted that restatement
- record task claim and completion status, including agent name, task name, branch, start time, completion time, and result
- keep `feature_list.json` and `progress.md` current during execution
- complete the round-close checklist before handing off

10. Use task package mode for durable execution.
Use task package mode when the request is multi-feature, multi-agent, multi-round, high-risk, likely to be resumed later, or explicitly asks for PRD / plan / process log / agent handoff. Prefer a directory such as:

`docs/tasks/<task-name>-<YYYYMMDD>/`

The package should contain:

- `prd.md` or repo-standard planning document
- `feature_list.json`
- `progress.md`
- `evidence/screenshots/` when browser or UI validation is required
- `evidence/logs/` when command, API, or test output matters

If the repo already has a stronger planning-document convention, follow the repo convention but still require `feature_list.json` and `progress.md` next to the task document or in a clearly linked task package directory.

11. Require `feature_list.json` for executable task packages.
Use `feature_list.json` to split work into user-verifiable feature items. Each item must include:

- function / feature description
- user operation steps
- acceptance method
- `passes: false`

All feature items start with `passes: false`. An agent may set `passes` to `true` only after running the corresponding user-path test and recording evidence. Failed or unverified items must remain `false` with a note explaining what is missing.

12. Require `progress.md` for every execution round.
At the end of each execution round, append to `progress.md`:

- what this round completed
- which files changed
- what was tested
- where the screenshots / logs / command evidence live
- what remains
- any unresolved or unexplained failure
- where the next agent should continue
- git commit hash and whether `git status` is clean

`progress.md` must let the next agent continue without asking the user to reconstruct context.

13. Enforce the development round-close checklist.
Before ending any development execution round, the executing agent must:

1. run at least one user-path test for the affected flow
2. update `progress.md`
3. create a git commit
4. confirm `git status` is clean

This checklist applies to development execution rounds, not to pure clarification-only or PRD-only rounds. If a round cannot satisfy an item, the agent must explain the blocker in `progress.md`, keep affected `feature_list.json` items at `passes: false`, and state the remaining risk.

14. Require main-agent audit.
For multi-agent or handoff work, the main agent's review must audit more than the code diff. It must check:

- whether `feature_list.json` was truthfully updated
- whether every `passes: true` item has test evidence
- whether `progress.md` is sufficient for the next agent to continue
- whether screenshots / logs / command evidence exist where required
- whether any failed or unverified item is unexplained
- whether the round has a git commit
- whether `git status` is clean or any dirty state is explicitly explained
- whether the next agent can continue without asking the user

Write the audit result back to `progress.md`.

## Hard Rules

- Do not skip code inspection for high-impact or multi-module tasks.
- Do not silently choose one interpretation when a requirement boundary is unclear.
- Do not write a requirement intake that only repeats the user's description. Include agent understanding, feedback, and suggestion status.
- Do not turn agent suggestions into requirements unless the user accepted them.
- Do not generate formal plan documents before the user approves the restated tasks.
- Do not start development before the user accepts the agent's restated requirements, acceptance criteria, and forbidden actions.
- Do not make the user review unnecessary low-level implementation details; expose flow, acceptance criteria, risks, and forbidden actions.
- Do not let a handoff agent rely only on the PRD. The document must tell it to rescan the code before implementation.
- Do not describe implementation without also stating why it matters and what user-facing impact it causes.
- Do not claim validation unless the exact validation was actually run.
- Do not mark a feature as passing in `feature_list.json` unless the corresponding user-path test was run and evidence was recorded.
- Do not end a development execution round without updating `progress.md`.
- Do not leave dirty git state at handoff unless the dirty files are explicitly explained in `progress.md`.
- Do not let main-agent review stop at code diff review for handoff work.

## Output Standard

When this skill produces task packages for another agent, make each task independently understandable. Each task must explain:
- user description and agent feedback, with user-approved requirements separated from agent suggestions
- background
- why the work exists
- development significance
- global impact
- modules to inspect first
- success criteria
- BDD acceptance scenarios
- forbidden actions
- feature-list mapping
- round-close checklist
- progress-log requirements
- task claim and completion record requirements

When this skill produces execution requirements, include:
- recommended quality mode and whether the user confirmed it
- required headful validation
- required headless validation
- required smoke validation
- human-readable success proof
- any remaining risks if a validation layer could not be completed

When this skill writes documents, use this naming pattern unless the user gives a stronger repo-local convention:

`<项目名>-<本次开发任务命名>-<YYYYMMDD>.md`

Example: `newchinab2c-ai-video-extension-20260511.md`

## Resources

- Read [references/workflow.md](references/workflow.md) when you need the full discovery and clarification checklist.
- Read [references/output-templates.md](references/output-templates.md) when drafting the final PRD, plan, or process log.
- Read [references/task-package-template.md](references/task-package-template.md) when restating or writing task packages for another agent.
- Read [references/verification-requirements.md](references/verification-requirements.md) when specifying TDD, validation, and success-proof requirements.
