---
name: rhy-ai-dev-command-center
description: Rhy/Jason's AI development command-center workflow. Use when the user asks to先聊需求, 先扫描项目, 先出方案, 规划再开发, 多 Agent 分工, 让开发器/评估器执行, or wants a repo change planned before implementation. Enforce code inspection before conclusions, solution restatement before coding, BDD-style acceptance criteria, explicit forbidden actions, task ownership, independent review, and user approval before execution unless the user explicitly asks to implement now.
---

# Rhy AI Dev Command Center

Use this skill as the default high-level workflow for Rhy's product-development tasks. The goal is not to produce a long plan; the goal is to prevent unclear requirements from turning into wasted development.

## Core Rule

Do not jump straight into coding when the user asks for planning, demand clarification, architecture, agent assignment, or says "先". First inspect the repo and restate the work in user-facing terms.

## Workflow

1. Read local rules first.
Open `AGENTS.md` and any referenced project docs that govern the target files. If the task touches a known project rule file, read it before making recommendations.

2. Inspect reality before planning.
Scan the relevant routes, UI pages, APIs, data models, docs, logs, and tests. Treat old docs and user memory as clues, not proof.

3. Convert the request into a task package.
Output:
- What problem this solves
- Who uses it
- What this version includes
- What is explicitly out of scope
- A recommended simplest path and why
- User-facing impact
- Risks and rollback or recovery path

4. Add BDD acceptance criteria.
Write 2-5 short scenarios:
```gherkin
Given ...
When ...
Then ...
```

5. Define task ownership before multi-agent work.
For each task, state:
- owner role
- write scope
- read-before-write files
- forbidden actions
- verification command or manual check
- handoff artifact or log entry

6. Require independent review.
For non-trivial changes, include a separate review lane that checks behavior, UI/UX, duplicate mistakes, and tests before claiming completion.

7. Wait for approval unless execution is explicitly requested.
If the user asked for plan/方案/先聊/规划, stop after the recommended plan and ask for the next concrete action. If the user explicitly asked to implement now, execute with the plan as the checklist.

## Output Shape

Keep the response practical:
- `结论`
- `方案`
- `验收`
- `风险`
- `需要你确认`

Do not make the user read low-level implementation trivia unless it changes the decision.

## Hard Rules

- Do not silently pick between materially different interpretations.
- Do not create PRD or task docs before the core requirement is stable.
- Do not let handoff agents rely only on docs; instruct them to rescan code.
- Do not claim "done" without exact verification evidence.
- Do not add unrequested features or future-proof abstractions.
