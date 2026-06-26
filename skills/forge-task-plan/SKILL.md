---
name: forge-task-plan
description: Forge task planning workflow. Use for requirement confirmation, PRD, development packages, feature_list.json, progress.md, skill/agent routing, and handoff before coding.
---

# Forge Task Plan

Use this skill when a repo change should not jump straight into coding.

Typical triggers:

- 确认需求 / 先聊需求 / 先看代码 / 先扫描项目
- 先给方案 / 先别开发 / 我确认后再开发
- PRD / development plan / task package / agent handoff
- task breakdown / skill routing / subagent assignment
- `feature_list.json`, `progress.md`, evidence, continuation notes

## Core Rule

Do not treat the user's description as the whole requirement. First scan repo rules, relevant docs, and the real code surface. Then restate:

- user original request
- agent understanding
- agent feedback and risks
- alternative framing
- acceptance scenarios
- forbidden actions

For any durable package or agent handoff, assume the receiving agent has no chat context. The artifacts must explicitly state execution order, old package / old doc relationship, validation requirements, forbidden actions, and dirty worktree boundaries.

Wait for user approval before creating formal task artifacts or coding.

## Required Artifacts

For durable or handoff work, create:

- `prd.md`
- `feature_list.json`
- `progress.md`
- `evidence/`
- a Skill / Agent Routing section when the work uses multiple skills, subagents, or handoff lanes
- a Fresh-Context Handoff section when another conversation, agent, or future round may execute the package

All `feature_list.json` items start with `passes: false`. Set `passes: true` only after user-path validation with evidence.

## References

Load only what the task needs:

- `references/workflow.md`: full intake and handoff workflow
- `references/output-templates.md`: PRD and planning output shapes
- `references/task-package-template.md`: task package structure
- `references/task-routing.md`: skill/agent routing, fresh-context handoff, and review boundaries
- `references/verification-requirements.md`: BDD/TDD and evidence rules

## Output

End with the approved next step: continue clarification, write the task package, or proceed to development after approval.
