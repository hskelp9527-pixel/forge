---
name: forge-task-plan
description: Forge task planning workflow. Use for requirement confirmation, PRD, development packages, feature_list.json, progress.md, and agent handoff before coding.
---

# Forge Task Plan

Use this skill when a repo change should not jump straight into coding.

Typical triggers:

- 确认需求 / 先聊需求 / 先看代码 / 先扫描项目
- 先给方案 / 先别开发 / 我确认后再开发
- PRD / development plan / task package / agent handoff
- `feature_list.json`, `progress.md`, evidence, continuation notes

## Core Rule

Do not treat the user's description as the whole requirement. First scan repo rules, relevant docs, and the real code surface. Then restate:

- user original request
- agent understanding
- agent feedback and risks
- alternative framing
- acceptance scenarios
- forbidden actions

Wait for user approval before creating formal task artifacts or coding.

## Required Artifacts

For durable or handoff work, create:

- `prd.md`
- `feature_list.json`
- `progress.md`
- `evidence/`

All `feature_list.json` items start with `passes: false`. Set `passes: true` only after user-path validation with evidence.

## References

Load only what the task needs:

- `references/workflow.md`: full intake and handoff workflow
- `references/output-templates.md`: PRD and planning output shapes
- `references/task-package-template.md`: task package structure
- `references/verification-requirements.md`: BDD/TDD and evidence rules

## Output

End with the approved next step: continue clarification, write the task package, or proceed to development after approval.
