# Workflow Checklist

## 1. Start Conditions

Use this workflow when the request has at least one of these traits:

- touches multiple modules or systems
- changes permissions, configuration, data flow, admin tooling, or shared behavior
- asks for a PRD, development plan, or structured handoff
- needs multi-round execution, resumable progress, or main-agent audit
- needs skill/agent routing, subagent assignment, or a fresh-context continuation plan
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

## 5. Requirement Feedback and Alternative Thinking Layer

Before writing docs or developing, do not stop at `需求输入摘要`. Produce `需求输入、Agent 反馈与换路思考` so the user sees both their own description and the agent's judgment.

Required structure:

- `用户原始描述`: faithful summary of the user's stated goal and constraints
- `Agent 理解`: agent restatement of goal, success criteria, affected area, and likely intent
- `Agent 反馈`: 3-7 items labeled `建议`, `提醒`, `风险`, `待确认`, or `换个思路`
- `换路思考`: 1-3 alternative solution frames that challenge the user's first implementation path
- `建议采纳状态`: `建议采纳`, `暂不采纳`, or `待用户决定`

Good feedback items:

- expose missing context, contradictions, or hidden assumptions
- point out user-impact, data, permission, compatibility, cost, or validation risk
- suggest a simpler or safer path when the user's initial approach is over-scoped
- propose another way to solve the real problem, not just whether to do the requested work
- identify which items must be confirmed before implementation

Good alternative-thinking frames:

- smaller MVP first, then expand after evidence
- workflow/process change instead of product feature
- automation or rule configuration instead of manual UI
- validation/prototype before full build
- reuse or parameterize existing capability instead of creating a new module
- operational playbook or admin policy instead of code change

Do not inflate this into a long consulting report. If no meaningful issue exists, write `未发现需要改变方案的关键风险或反对意见`.

Do not leave `换路思考` empty. If the user's route is still best, state the strongest alternate path considered and why it loses.

Only ask the user about feedback that changes scope, cost, user experience, data risk, permission behavior, or acceptance criteria. Keep minor advice as visible recommendations that the user may ignore.

## 6. Solution + BDD Restatement Gate

Before writing docs or developing, restate:

- user-approved requirements, separated from agent suggestions
- total number of development tasks
- each task name
- each task purpose
- why it matters
- what it affects
- what is not included
- recommended next stage: write PRD, start development, or continue clarification
- 2-5 BDD scenarios in Given / When / Then form
- recommended quality mode: `轻量验证`, `关键路径 TDD`, or `完整 TDD`, with the reason and token/quality tradeoff
- acceptance criteria the user can judge without reading code
- forbidden actions

Do not move forward until the user accepts the restatement. If the user rejects or modifies it, revise and restate.

BDD is always part of requirement confirmation. TDD is not always mandatory; it becomes mandatory only after the user confirms the recommended quality mode.

Quality mode guidance:

- `轻量验证`: small, reversible, low-risk work; use focused smoke/user-path checks without formal red-green TDD
- `关键路径 TDD`: medium task or important regression risk; apply TDD only to core logic, permissions, data transforms, API contracts, or fragile paths
- `完整 TDD`: high-risk or multi-module work involving payment, credits, permissions, data loss, security, migrations, or broad shared behavior

## 7. Skill / Agent Routing Gate

Use this gate before writing the task package when the work has more than one execution lane, could benefit from different local skills, or may continue through subagents.

If `$task-skill-router` is available, use it to draft the routing table. If it is unavailable, create the same table directly.

For each lane, record:

- task name and user-visible purpose
- recommended skill or agent
- why this skill/agent fits better than nearby alternatives
- input evidence the receiving agent must read first
- completion standard and validation evidence
- owner boundary, especially files or responsibilities that should not be edited by another lane

Do not let routing replace requirement confirmation. The user still approves scope, acceptance criteria, forbidden actions, and quality mode before execution.

For multi-agent work, add a main-agent audit lane. Subagent findings are leads, not facts; the main agent must re-read cited code or evidence before accepting them.

## 8. Stage Recommendation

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

## 9. Documentation Naming

Unless a repo-local convention overrides this, name new planning documents as:

`<项目名>-<本次开发任务命名>-<YYYYMMDD>.md`

Examples:

- `newchinab2c-ai-video-extension-20260511.md`
- `chinab2c-image-url-history-20260511.md`

## 10. Documentation Order

Preferred order:

1. find related old task packages, PRDs, progress logs, issue docs, or handoff notes
2. decide whether this package continues, replaces, splits from, or supersedes each old artifact
3. update old task doc status if needed
4. write the new PRD + development plan
5. create `feature_list.json` when the work is executable, multi-round, or handoff-oriented
6. create `progress.md` when the work is executable, multi-round, or handoff-oriented
7. write the process log

If there is no old package or related artifact, write `未发现旧包或相关文档` explicitly. Do not let a fresh-context agent guess whether an older package still applies.

## 11. Task Package Mode

Use task package mode when the task needs durable execution or future-agent handoff.

Preferred structure:

```text
docs/tasks/<task-name>-<YYYYMMDD>/
  prd.md
  feature_list.json
  progress.md
  evidence/
    screenshots/
    logs/
```

`feature_list.json` splits the work into user-verifiable feature items. Each item must include:

- feature description
- user operation steps
- acceptance method
- `passes: false`

All items start as `passes: false`. Only change an item to `passes: true` after running the corresponding user-path test and recording evidence.

`progress.md` must be appended at the end of every development round with:

- what this round completed
- which files changed
- what was tested
- where the evidence lives
- what remains
- unresolved or unexplained failures
- where the next agent should continue
- commit hash and clean / dirty git status

## 12. Fresh-Context Handoff Contract

Every durable package must include a section for a receiving agent that knows nothing except the files in the package. The section must state:

- execution order: exact first files to read, checks to run, and the first feature item to claim
- old package relationship: continue / replace / split / supersede / no related old package
- context boundary: what chat-only assumptions were moved into the document and what is still unknown
- prohibited actions: files, services, branches, data, providers, or UX paths the agent must not touch
- dirty worktree boundary: current dirty files, which ones are task-owned, which ones are pre-existing or unrelated, and which must not be staged, reformatted, deleted, or "cleaned up"
- validation requirements: required user-path, headless, smoke, provider, browser, or API checks, plus where evidence must be saved
- handoff stop rule: what to record in `progress.md` if any required validation, commit, or clean-status step is blocked

If the task starts in a dirty repo, the package must name the dirty files before development begins. A later agent may only modify dirty files that are explicitly task-owned or explicitly approved by the user.

## 13. Agent Handoff Rules

Every PRD / plan intended for execution must tell the receiving agent to:

- open the document first
- scan the referenced code files independently before choosing implementation details
- read the Fresh-Context Handoff section and follow its execution order
- restate work plan, acceptance criteria, forbidden actions, and which earlier agent suggestions were user-approved to the user
- wait if the user has not accepted the restatement
- record task claim and completion status
- keep `feature_list.json` and `progress.md` current
- complete the round-close checklist before handoff

## 14. Development Round-Close Checklist

Before ending a development execution round, the executing agent must:

1. run at least one user-path test for the affected flow
2. update `progress.md`
3. create a git commit
4. confirm `git status` is clean

This checklist applies to development execution rounds, not pure clarification or PRD-only rounds. If any item is blocked, explain the blocker, remaining risk, and next action in `progress.md`; keep unverified features at `passes: false`.

## 15. Main Agent Audit

For multi-agent or handoff work, the main agent review must check:

- `feature_list.json` was truthfully updated
- every `passes: true` item has evidence
- `progress.md` lets the next agent continue without asking the user
- required screenshots, logs, or command evidence exist
- failed or unverified items are explicitly explained
- the round has a git commit
- `git status` is clean or dirty state is explicitly explained
- pre-existing dirty files were not modified, staged, reformatted, or deleted unless the package marked them as task-owned

Write the audit result back to `progress.md`.

The user should be asked to confirm workflow and acceptance, not unnecessary low-level implementation details.

## 14. Planning Quality Bar

A good plan does all of these:

- reflects actual codebase facts
- separates the user's description from agent understanding, feedback, and suggestion status
- explains why, not just what
- highlights user-facing impact
- makes task boundaries clear
- is handoff-ready for another agent
- includes BDD-style acceptance scenarios
- includes explicit forbidden actions
- includes feature tracking when execution is multi-round or handoff-oriented
- includes progress and audit requirements when another agent may continue the work
