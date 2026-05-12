# Workflow Checklist

## 1. Start Conditions

Use this workflow when the request has at least one of these traits:

- touches multiple modules or systems
- changes permissions, configuration, data flow, admin tooling, or shared behavior
- asks for a PRD, development plan, or structured handoff
- explicitly says "task prd plan", "确认需求", "先聊需求", "先扫描项目", "先看代码", "先给方案", "先别开发", "确认后再写文档", or "我确认后再开发"

## 2. Read First

Before making judgments:

- open the repo `AGENTS.md`
- open any repo-local `AGENTS.md` or instruction file
- open the existing planning doc the user referenced
- note required output location, naming, and status conventions

## 3. Code Inspection Checklist

Do not inspect blindly. Target the real execution chain:

- frontend routes
- sidebar / navigation config
- admin pages
- shared hooks and guards
- API routes
- database init / schema / migrations in code
- logging or usage tables
- caches or client-side persistence
- config tables or runtime settings

For each inspected area, answer:

- what does it actually control?
- is it user-level, global, display-only, or execution-level?
- where can stale state or duplicated config cause confusion?

## 4. Multi-Round Clarification

Use short, high-signal questions only when they change task boundaries.

Good question categories:

- target outcome
- scope inclusion / exclusion
- counting rules
- permission model
- rollout impact
- desired document outputs

After each round, summarize:

- confirmed
- still open
- recommended default

## 5. Solution + BDD Restatement Gate

Before writing docs or developing, restate:

- total number of development tasks
- each task name
- each task purpose
- why it matters
- what it affects
- what is not included
- recommended next stage: write PRD, start development, or continue clarification
- 2-5 BDD scenarios in Given / When / Then form
- acceptance criteria the user can judge without reading code
- forbidden actions

Do not move forward until the user accepts the restatement. If the user rejects or modifies it, revise and restate.

## 6. Stage Recommendation

Recommend PRD / plan when:

- work will be split across agents or branches
- multiple modules, schema changes, permissions, or user-facing flows are involved
- the task needs durable handoff or future review

Recommend direct development when:

- the task is narrow and reversible
- code inspection found a clear implementation path
- acceptance criteria and forbidden actions are already stable

Recommend more clarification when:

- the next step has a material product or data-risk branch
- user-facing behavior cannot be inferred from code or docs
- the acceptance scenarios are still vague

## 7. Documentation Naming

Unless a repo-local convention overrides this, name new planning documents as:

`<项目名>-<本次开发任务命名>-<YYYYMMDD>.md`

Examples:

- `newchinab2c-ai-video-extension-20260511.md`
- `chinab2c-image-url-history-20260511.md`

## 8. Documentation Order

Preferred order:

1. update old task doc status if needed
2. write the new PRD + development plan
3. write the process log

## 9. Agent Handoff Rules

Every PRD / plan intended for execution must tell the receiving agent to:

- open the document first
- scan the referenced code files independently before choosing implementation details
- restate work plan, acceptance criteria, and forbidden actions to the user
- wait if the user has not accepted the restatement
- record task claim and completion status

The user should be asked to confirm workflow and acceptance, not unnecessary low-level implementation details.

## 10. Planning Quality Bar

A good plan does all of these:

- reflects actual codebase facts
- explains why, not just what
- highlights user-facing impact
- makes task boundaries clear
- is handoff-ready for another agent
- includes BDD-style acceptance scenarios
- includes explicit forbidden actions
