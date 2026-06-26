---
name: jason-copy-brief
description: "Personal capability-migration planning skill for reusing or adapting a source feature into a target module without coding. Use when the user says \"用 jason-copy-brief\", asks to migrate/copy/reuse/port a feature, UI, prompt, generation logic, schema, history/export behavior, service, or workflow from one product/module/project to another, or needs a PRD-like Copy Brief that decides what can be reused, adapted, rebuilt, or blocked by external runtime conditions. Defaults to documentation only: no code changes, no implementation, no formal task package creation."
---

# Jason Copy Brief

Use this skill to produce a capability-migration plan, not to copy code.

The user should be able to say roughly: `用 jason-copy-brief：把 <源功能> 迁移/复用到 <目标模块>`.

## Core Rule

Default to documentation only:

- Do not edit product code.
- Do not implement the migration.
- Do not create a formal `docs/tasks/...` task package unless the user explicitly asks after reading the Copy Brief.
- Do not mark unknown internals as reusable when the source is only a screenshot, webpage, or visual description.

## Required References

Always load:

- `references/workflow.md`: inspection modes, reuse classification, and output flow.
- `references/copy-brief-template.md`: final Copy Brief structure.
- `references/external-conditions.md`: provider/runtime/storage/permission gate.

## Input Modes

Choose the mode before scanning:

- **Visual/source-description mode**: screenshot, website, demo, product description, or user narration as source. Mark invisible code, API, prompts, schemas, storage, permissions, and provider details as `unknown`.
- **Project-path mode**: source project path/module plus target project/module. Scan real source and target rules, docs, routes, UI, API, schemas, prompts, services, history/export, and runtime config surfaces.

If both modes are present, use project-path mode for anything backed by local files and visual mode for externally observed behavior.

## Output

Produce a `Copy Brief` in Chinese unless the user asks otherwise. It must separate:

- user-visible capability
- reusable assets
- assets needing adaptation
- non-reusable or missing parts
- external implementation conditions
- recommended migration strategy
- acceptance checks for later development

End with the recommended next action: keep as planning doc, ask for missing source/target context, or hand off to `forge-task-plan` for a formal executable package.
