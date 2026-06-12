# Project Init Docs Module

Use this module to initialize or repair a repo's document and rule system.

## Procedure

1. Read existing `AGENTS.md`, `CLAUDE.md`, `README.md`, and `docs/`.
2. Identify project type, active app entry, build/test commands, deployment path, and sensitive files.
3. Create or update a concise `AGENTS.md`.
4. Create or update `docs/AGENTS.md`.
5. Establish docs taxonomy.
6. Add task package rules.
7. Validate paths and JSON files.

## Recommended Docs Taxonomy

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

Use domain-specific folders when appropriate. Avoid vague folders like `misc`, `temp`, `new`, or `其他`.

## AGENTS.md Should Contain

- project identity and source of truth
- must-read docs index
- docs storage rules
- task package rules
- build/test/start commands
- security and secret rules
- git/deploy rules
- forbidden actions

Keep long-lived details in dedicated docs. `AGENTS.md` should route, not archive everything.

## Standard Task Package Rule

Executable handoff tasks go under:

```text
docs/tasks/<YY-MM-DD>-<task-name>/
  prd.md
  feature_list.json
  progress.md
  evidence/
    screenshots/
    logs/
```

Every `feature_list.json` item starts as `passes: false`.

Only set `passes: true` after user-path validation and recorded evidence.
