# External Implementation Conditions

## Rule

Distinguish reusable assets from runnable capability.

A prompt, UI, schema, or component can be reusable while the feature still cannot run because credentials, runtime services, storage, permissions, quotas, or deployment conditions are missing.

Do not write only `blocked`. For every missing condition, state:

- what is missing
- which reusable asset it blocks
- which user-visible capability cannot work
- what development must add
- what becomes reusable after the condition is added

## Conditions to Check

Check only conditions relevant to the feature.

### Provider/API/Credentials/Env

Examples:

- model provider key is absent
- target environment lacks API endpoint/base URL
- source uses a provider not available in target
- prompt is reusable but model output contract is not implemented

Output shape:

- Missing: `OPENAI_API_KEY` or provider adapter.
- Blocks: source prompt and generation service from producing real output.
- User-visible gap: user can fill the form but cannot receive generated results.
- Add during development: env example, runtime config, provider adapter, error/fallback behavior.
- Reusable after add: prompt structure, output schema, result rendering.

### Runtime Service / Worker / Queue

Examples:

- source is async but target only has sync request handling
- no job state, progress polling, retry, or cancellation
- no worker process in deployment

Output shape:

- Missing: queue/worker/job status table.
- Blocks: long-running generation or batch processing.
- User-visible gap: progress and completion state cannot be reliable.
- Add during development: job model, worker runner, status API, retry/error states.
- Reusable after add: staged workflow, progress UI, history lifecycle.

### Storage / History / Export

Examples:

- file upload exists visually but target has no storage driver
- source saves history but target has no ToolRun/audit table
- export UI exists but no artifact generation/storage

Output shape:

- Missing: storage driver or history persistence.
- Blocks: upload reuse, result reuse, export/download.
- User-visible gap: uploaded files or generated artifacts disappear after refresh.
- Add during development: storage adapter, metadata schema, retention rules, export service.
- Reusable after add: upload UI, file metadata mapping, export entry point.

### Permissions / Tenancy / Quota

Examples:

- source assumes single user but target is organization-scoped
- admin-only action lacks role checks
- no quota/credit check for paid generation

Output shape:

- Missing: organization boundary, role guard, or quota check.
- Blocks: safe reuse of API/service/history.
- User-visible gap: users may see other users' data or run unavailable actions.
- Add during development: auth guard, ownership filters, quota policy, admin visibility.
- Reusable after add: UI entry point, result page, history table.

### Deployment Environment

Examples:

- local feature depends on binaries or services not installed in production
- target deployment lacks env vars, volumes, writable upload dir, or HTTPS callback config

Output shape:

- Missing: production service/runtime configuration.
- Blocks: real execution outside local dev.
- User-visible gap: works locally but fails after deploy.
- Add during development: deployment docs, health check, startup script, env validation.
- Reusable after add: service layer and acceptance checks.

## Decision Language

Prefer this wording:

- `资产可复用，但运行条件未满足。`
- `不是迁移 blocker，而是开发阶段必须补齐的外部条件。`
- `当前只能复用产品结构/文案/交互，不能承诺复用执行链路。`

Avoid this wording:

- `无法迁移` when only credentials are missing.
- `可直接复用` when provider/runtime/storage has not been verified.
- `应该没问题` without evidence.
