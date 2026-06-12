# AI Product Workflow Intake Module

Use this module only for AI product workflows that have multi-step generation, analysis, provider calls, user-editable artifacts, exports, or history.

## Value Assessment

This module is generic and valuable when an AI product feature has multiple user-visible stages. Its task-package rules overlap with `task-intake-prd-plan`, so do not duplicate them here.

## Trigger

Use when the user mentions:

- AI workflow
- generation flow
- analysis flow
- stage boundary
- real provider verification
- prompt / schema / artifact boundary
- upload, generate, export, history, or result reuse in the same AI feature

## Boundary Decision

Before coding, decide whether this module is actually needed:

- If the task is ordinary CRUD, layout, startup, deploy, docs, or task planning, do not use this module.
- If the task is only PRD/task-package creation, use `task-intake-prd-plan` instead.
- If the task is AI generation/analysis with multiple user-visible stages, use this module after the task package exists or after scope is clear.
- If the repo has project-specific AI workflow rules, load those as an overlay.

## Stage Boundary Rules

Keep ownership explicit:

- Input collection owns user intent, uploads, selection, and editable constraints.
- Analysis/planning owns structured interpretation and missing-information questions.
- Generation owns model/provider execution and deterministic fallback.
- Review owns user-visible output, edits, comparison, and approval.
- Export/history owns persistence, download, audit trail, and later reuse.

Do not merge later-stage rendering/export back into earlier planning unless the user asks.

## Product Semantics

Separate these layers:

- user intent
- domain facts
- schema/data model
- prompt/model execution
- visible result
- saved history
- export artifact

Do not expose model-debug text, internal prompt guards, token traces, or provider internals in the normal user workflow unless explicitly requested.

## Verification

Pick the narrowest proof that covers the changed path:

- build/typecheck for touched code
- API smoke for backend behavior
- browser path for UI changes
- real provider path for AI behavior unless mocks were explicitly requested
- auth/permission state separately from service health

Do not claim full completion from syntax checks alone.

## Project Overlay

Keep project-specific labels out of this generic module. Store them in the project `AGENTS.md`, project docs, or a project-specific skill.

Examples of overlay content:

- exact product surface names
- stage names used by the product UI
- provider choices and fallback policy
- export formats
- history/audit requirements
- project-specific forbidden actions

## Standalone Skill

For direct invocation use:

`skills/rhy-project-system-pack/capabilities/ai-product-workflow-intake/SKILL.md`
