---
name: rhy-debug-log-loop
description: Rhy's debug and error-log loop. Use when the user mentions 报错记录, 错误日志, 使用日志, 开发日志, 避免重复错误, 排查困难, 每轮迭代记录, restart and verify, or asks to improve observability. Establish a persistent issue/change log, record reproduced errors and fixes, require agents to read the log before new work, and verify that the same error does not recur.
---

# Rhy Debug Log Loop

Use this when a task involves recurring bugs, unclear failures, production support, AI-generated code iterations, or usage logs.

## Core Rule

Logs are infrastructure. Do not treat them as afterthoughts. For repeated work, create or update a durable log before the next iteration ends.

## Workflow

1. Find the existing log first.
Look for files such as:
- `docs/task-and-issue-log.md`
- `docs/development-workflow.md`
- `docs/开发日志*.md`
- `docs/*问题*.md`
- `System/working-memory/maintenance_log.md`

If none exists and the task is multi-step or recurring, propose the smallest appropriate log file in the repo's docs area.

2. Record the failure in a useful shape.
Each issue entry should include:
- time or iteration
- symptom in user language
- exact technical error or log excerpt
- reproduction path
- suspected cause
- changed files
- fix applied
- verification result
- status

3. Make agents read the log.
For multi-agent or handoff work, require every developer and reviewer to read the issue log before coding or reviewing.

4. Prevent repeat errors.
Before closing a task, search the log for similar failures and verify they did not recur.

5. Keep user-facing and admin-facing errors separate.
User UI should show plain-language recovery guidance. Admin logs can keep technical detail, request IDs, stack traces, provider errors, and raw payload excerpts when safe.

## Minimal Log Template

```markdown
## YYYY-MM-DD Iteration N

- Status: open | fixed | verified | deferred
- User symptom:
- Technical evidence:
- Reproduction:
- Root cause:
- Fix:
- Verification:
- Follow-up:
```

## Verification

Use the narrowest evidence that proves the issue:
- targeted unit or integration test
- browser smoke test
- API request with expected response
- log query showing the new field or error detail
- manual reproduction path with exact result

Do not claim fixed until the verification is run.
