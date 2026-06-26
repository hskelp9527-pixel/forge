# Jason Copy Brief Workflow

## Purpose

Create a concise, PRD-like capability migration brief. Decide what can be reused from a source feature, what must be adapted for the target, what cannot be reused, and what runtime/external conditions must exist before the capability can actually run.

This is a planning skill. It may inspect files and docs. It must not change product code.

## 1. Start by Restating Scope

State:

- source feature
- target module
- input mode: `visual/source-description` or `project-path`
- assumptions
- forbidden actions, especially `no implementation`

If the request is too vague to identify source and target, ask one focused question. If source and target are clear enough, proceed with a stated assumption instead of blocking.

## 2. Scan Rules and Context

For any local project path, read applicable rules first:

- nearest `AGENTS.md`
- repo docs that define architecture, module boundaries, docs placement, or AI workflow rules
- source and target module files

For visual/source-description mode:

- inspect the supplied screenshot/page/text
- infer only visible user behavior, content structure, state transitions, and interaction model
- mark hidden implementation details as `unknown`, not reusable

## 3. Inspect Capability Layers

Check only layers relevant to the requested feature:

- **User goal and workflow**: what the user is trying to accomplish, entry point, steps, states, completion criteria.
- **UI and interaction**: layout, controls, input forms, result panels, review/edit flow, loading/error/empty states.
- **Prompt and generation logic**: prompt templates, system instructions, structured output contracts, deterministic fallback.
- **Data schema**: persisted entities, fields, validation, file metadata, relational boundaries, ownership.
- **API and services**: routes, handlers, client calls, provider adapters, storage, export, background jobs.
- **History/export/reuse**: saved runs, downloadable artifacts, audit trails, result reuse, admin visibility.
- **Components and assets**: reusable components, styles, icons, templates, copy blocks, examples.
- **Permissions and tenancy**: auth, organization/user boundaries, roles, admin operations.
- **Runtime and deployment**: environment variables, credentials, provider availability, queue/worker, file storage, quotas.

## 4. Classify Reuse

Use these labels consistently:

- `直接复用`: can be reused with minimal wiring or content renaming.
- `适配后复用`: useful, but target context needs field mapping, API changes, UI reshaping, prompt/domain adjustment, permission changes, or runtime integration.
- `只作参考`: concept or UX pattern is useful, but code/assets should not be copied.
- `不可复用`: conflicts with target architecture, data model, policy, quality bar, legality, security, or maintainability.
- `未知`: not visible or not inspectable from the provided source.

Do not let superficial UI similarity imply backend, prompt, schema, or provider reuse.

## 5. Decide Migration Strategy

Recommend one strategy:

- **Thin reuse**: reuse visible workflow/copy/UI structure, rebuild execution in target conventions.
- **Asset reuse**: reuse prompts, schemas, components, templates, or services after mapping.
- **Service reuse**: connect target module to an existing service/provider/storage/history boundary.
- **Reference-only rebuild**: rebuild from target architecture using source as product reference.
- **Do not migrate yet**: missing source/target context or external runtime conditions would make the plan misleading.

Give the reason and user impact, not just implementation convenience.

## 6. Handle Unknowns

Unknowns must be actionable:

- what is unknown
- why it cannot be known from current input
- how to verify it later
- which migration decision depends on it

For visual mode, hidden internals should remain unknown unless the user provides code, docs, API logs, or project paths.

## 7. Output Discipline

Use `copy-brief-template.md`. Keep the brief 纲领性: enough for product/engineering alignment, not a line-by-line implementation plan.

Do not create `feature_list.json`, `progress.md`, or `evidence/` unless the user explicitly switches from planning to executable task packaging.

## 8. Handoff Boundary

At the end, recommend:

- stay in discovery if source/target is under-specified
- proceed to `forge-task-plan` if the user wants a formal task package
- hand the Copy Brief to a later development agent only after the user explicitly approves a separate implementation step
