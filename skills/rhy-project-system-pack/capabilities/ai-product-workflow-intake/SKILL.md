---
name: ai-product-workflow-intake
description: Generic AI product workflow stage-boundary skill. Use for AI generation or analysis features that need stage-boundary clarification, provider verification, history/export boundary decisions, or project-specific AI workflow overlays. Do not use for ordinary PRD/task-package work; use task-intake-prd-plan for that.
---

# AI Product Workflow Intake

Use this skill before implementing AI product workflows that include generation, analysis, upload, export, saved history, provider calls, or multi-stage user review.

This skill does not own PRD/task-package structure. Use `task-intake-prd-plan` for task packages, then use this skill only to add AI workflow boundaries.

Load the module:

`skills/rhy-project-system-pack/references/ai-product-workflow-intake.md`

Then follow it. If the repo is specifically `newchinab2c` and the user mentions A+ 页面生成、卖点图生成、旗舰店设计、说明书设计、品牌助手 or related exact handles, also load:

project-specific workflow rules from the current repository, such as `AGENTS.md`, `docs/AGENTS.md`, or a project-specific skill if one exists.
