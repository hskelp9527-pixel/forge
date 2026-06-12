---
name: rhy-project-system
description: Personal project operating-system skill for Rhy/Jimm. Use when initializing a project, setting AGENTS.md, organizing docs, choosing task package workflow, creating PRD/feature_list/progress handoff packages, or deciding which project workflow skill to invoke.
---

# Rhy Project System

This is the personal project-workflow index skill. Keep this file thin. Load the referenced module only when the task needs it.

Core idea:

- Thin `SKILL.md`: route the work.
- Fat references: hold reusable procedures.
- Project-local `AGENTS.md`: point to the right documents, not store every lesson.
- `docs/tasks/`: executable handoff packages.

## Five Capability Skills

This package has five capability skills. `rhy-project-system` is only the index/router and is not counted as a capability skill.

| Need | Use | Load |
| --- | --- | --- |
| Project rules, docs taxonomy, AGENTS setup | `project-init-doc-rules` | `references/project-init-docs.md` |
| PRD, requirement intake, development package, handoff | `task-intake-prd-plan` | `references/task-intake-plan.md` |
| Startup scan, local init script, dependency/env/health checks | `project-startup-check` | `references/project-startup-check.md` |
| AI product workflow stage boundaries and provider verification | `ai-product-workflow-intake` | `references/ai-product-workflow-intake.md` |
| Commit, push to `jason`, code review, PR, merge to `main` | `project-ship-pr` | `references/project-ship-pr.md` |

## Routing Rules

Use Project Init Docs when the user says:

- 新项目初始化
- 写 AGENTS.md
- docs 怎么分类
- 文档储存规则
- 项目规则初始化
- 以后项目都按这个来

Use Task Intake Plan when the user says:

- 先别开发
- 先梳理需求
- 写 PRD
- 输出开发包 / 任务包
- 后续 agent 接手
- feature_list / progress
- 我确认后再开发

Use Project Startup Check when the user says:

- 重启服务
- 本地启动
- 生成 init.sh
- 开工检查
- 扫描项目能不能跑

Use AI Product Workflow Intake when the user says:

- AI 工作流
- 阶段边界
- 真实 provider 验证
- 不要把业务流程做散

Use Project Ship PR when the user says:

- 推送远程
- 上传代码
- 发 PR
- 合并 main
- 代码审查
- 部署前同步

If both apply, run in this order:

1. Project Init Docs: establish project rules and docs taxonomy.
2. Task Intake Plan: create the executable task package when planning or handoff is needed.
3. AI Product Workflow Intake: add AI workflow stage boundaries only when the task is an AI product flow.
4. Project Startup Check: verify local start path when the work requires runtime proof.
5. Project Ship PR: only after validation and explicit user approval to push.

## Project Customization

Generic skills define the default operating system. Each repository customizes behavior through its own `AGENTS.md`, `docs/AGENTS.md`, task packages, and architecture docs.

Rules:

- Read project-local rules before applying a generic module.
- Use generic skills for process, not project facts.
- Put project-specific routes, commands, ports, domains, business labels, and deployment details in the project docs.
- Do not copy ChinaB2C-specific labels into other projects unless that project actually uses them.
- If project-local rules conflict with the generic module, follow the more specific project rule unless higher-priority instructions say otherwise.

## Non-Negotiables

- Do not start implementation before approved requirements and acceptance criteria.
- Do not let `AGENTS.md` become a long diary.
- Do not mark `feature_list.json` items as passing without evidence.
- Do not use `docs/开发任务/` as a substitute for `docs/tasks/` executable packages.
- Do not copy project-specific rules from one repo into another unless they are clearly generic.
- Do not push directly to `main`; push current work to remote branch `jason`, open/review PR, then merge to `main`.

## Output

When finishing a project-workflow setup, report:

- which module was used
- files created or updated
- task package path, if any
- validation performed
- remaining decisions
