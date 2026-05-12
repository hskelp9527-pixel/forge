---
name: task-intake-prd-plan
description: Requirement confirmation workflow for repo changes that should not jump straight into coding. Use when the user says task prd plan, 确认需求, 先聊需求, 先看代码, 先扫描项目, 先给方案, 先别开发, 我确认后再开发, or asks for PRD / development plan / process log / agent handoff. Default to demand clarification, code inspection, solution restatement, BDD acceptance scenarios, and user approval before choosing PRD writing or development. Enforce document naming, agent self-scan instructions, task claim/completion records, and no execution until the user accepts the agent's restated requirements, acceptance criteria, and forbidden actions.
---

# Task Intake PRD Plan

## Overview

Use this skill to turn a fuzzy or high-impact codebase request into a confirmed task package before implementation starts. The default job is not "write a PRD"; the default job is to make the requirement clear enough that the user can decide whether the current stage should produce a PRD or proceed to development.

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

4. Restate the solution and BDD acceptance scenarios.
Before writing PRD documents or starting development, restate the work back to the user. Include:
- how many development tasks there are
- what each task is meant to solve
- why it should be developed
- which modules or systems it will affect
- what is explicitly out of scope
- 2-5 BDD-style Given / When / Then acceptance scenarios
- forbidden actions that the agent must not perform

Wait for user approval. If the user does not accept the restated requirements, acceptance criteria, and forbidden actions, continue clarification and restate again.

5. Recommend the next stage.
After the restatement is stable, tell the user which next stage is more suitable and why:
- Write PRD / development plan when the work is multi-agent, multi-module, high-risk, or needs durable handoff.
- Start development when the task is already narrow, reversible, and has clear acceptance scenarios.
- Continue clarification when requirements still contain material branching choices.

Do not force a PRD when immediate development is the better user outcome. Do not start development when a PRD or handoff plan is needed.

6. Write formal artifacts only after approval.
The usual outputs are:
- PRD + development plan
- process log
- optional status update to older task docs
Use the templates in:
- [references/output-templates.md](references/output-templates.md)
- [references/task-package-template.md](references/task-package-template.md)

7. Define execution requirements, not just features.
If the plan is for future development, include the required delivery standard:
- develop in TDD mode
- define the failing check first
- implement the smallest change to make it pass
- verify with headful, headless, and smoke validation
- explain success in language a non-programmer can understand
Use [references/verification-requirements.md](references/verification-requirements.md) when writing these sections.

8. Require agent handoff discipline.
When a PRD, plan, or development instruction is intended for another agent, explicitly require the receiving agent to:
- open the document, then independently scan the relevant code files before deciding how to implement
- restate the work plan, acceptance criteria, and forbidden actions before coding
- wait for user approval if the user has not accepted that restatement
- record task claim and completion status, including agent name, task name, branch, start time, completion time, and result

## Hard Rules

- Do not skip code inspection for high-impact or multi-module tasks.
- Do not silently choose one interpretation when a requirement boundary is unclear.
- Do not generate formal plan documents before the user approves the restated tasks.
- Do not start development before the user accepts the agent's restated requirements, acceptance criteria, and forbidden actions.
- Do not make the user review unnecessary low-level implementation details; expose flow, acceptance criteria, risks, and forbidden actions.
- Do not let a handoff agent rely only on the PRD. The document must tell it to rescan the code before implementation.
- Do not describe implementation without also stating why it matters and what user-facing impact it causes.
- Do not claim validation unless the exact validation was actually run.

## Output Standard

When this skill produces task packages for another agent, make each task independently understandable. Each task must explain:
- background
- why the work exists
- development significance
- global impact
- modules to inspect first
- success criteria
- BDD acceptance scenarios
- forbidden actions
- task claim and completion record requirements

When this skill produces execution requirements, include:
- TDD expectation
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
