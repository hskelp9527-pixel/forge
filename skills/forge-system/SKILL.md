---
name: forge-system
description: Forge workflow system. Use when choosing which Forge skill to invoke for project initialization, deep product PRD, task planning, startup checks, AI workflow boundaries, or ship/PR flow.
---

# Forge System

This is the Forge workflow index skill. Keep this file thin. Route to the matching standalone skill only when the task needs it.

Core idea:

- Thin `SKILL.md`: route the work.
- Fat references: hold reusable procedures.
- Project-local `AGENTS.md`: point to the right documents, not store every lesson.
- `docs/tasks/`: executable handoff packages.

## Standalone Skills

Forge is installed as visible standalone skills. `forge-system` is the index/router; the six capability skills sit next to it as separate skill directories.

| Need | Use | Load |
| --- | --- | --- |
| Project rules, docs taxonomy, AGENTS setup | `forge-init` | `../forge-init/SKILL.md` |
| PRD, requirement intake, development package, handoff | `forge-task-plan` | `../forge-task-plan/SKILL.md` |
| Full product PRD from zero-to-one product thinking | `forge-deep-prd` | `../forge-deep-prd/SKILL.md` |
| Startup scan, local init script, dependency/env/health checks | `forge-startup` | `../forge-startup/SKILL.md` |
| AI product workflow stage boundaries and provider verification | `forge-ai-flow` | `../forge-ai-flow/SKILL.md` |
| Commit, push with explicit refspec, code review, PR, merge to base branch | `forge-ship` | `../forge-ship/SKILL.md` |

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

Use Deep PRD when the user says:

- 深度 PRD
- 完整 PRD
- 产品方案
- 从 0 到 1
- 竞品分析
- 用户画像
- 商业化
- 新产品 / 新业务线 / 新大模块

Use Forge Startup when the user says:

- 重启服务
- 本地启动
- 生成 init.sh
- 开工检查
- 扫描项目能不能跑

Use Forge AI Flow when the user says:

- AI 工作流
- 阶段边界
- 真实 provider 验证
- 不要把业务流程做散

Use Forge Ship when the user says:

- 推送远程
- 上传代码
- 发 PR
- 合并 main
- 代码审查
- 部署前同步

If both apply, run in this order:

1. Project Init Docs: establish project rules and docs taxonomy.
2. Deep PRD: clarify zero-to-one product direction when product shape is still open.
3. Task Intake Plan: create the executable task package when planning or handoff is needed.
4. Forge AI Flow: add AI workflow stage boundaries only when the task is an AI product flow.
5. Forge Startup: verify local start path when the work requires runtime proof.
6. Forge Ship: only after validation and explicit user approval to push.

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
- Do not push directly to the base branch; push current work to the user-confirmed upload branch with an explicit refspec, open/review PR, then merge only after approval.

## Output

When finishing a project-workflow setup, report:

- which module was used
- files created or updated
- task package path, if any
- validation performed
- remaining decisions
