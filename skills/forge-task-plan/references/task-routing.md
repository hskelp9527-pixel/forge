# Task Routing Reference

Use this reference when a Forge task package needs skill routing, subagent assignment, or fresh-context handoff.

## Routing Rules

- Keep `$think` as the decision layer. It can decide that routing is needed, but it should not become the task-package executor.
- Use `$task-skill-router` for "which skill should handle which part" when it is available.
- Use `$forge-task-plan` for durable PRD, `feature_list.json`, `progress.md`, evidence folders, and execution handoff.
- Assign each lane to one primary skill or agent. Adjacent helpers are allowed, but no lane should have unclear ownership.
- Prefer fewer lanes. Split only when the tasks require different evidence, tools, files, risk levels, or agent expertise.
- Keep a main-agent audit lane for multi-agent work.

## Routing Table

```md
| 子任务 | 任务性质 | 推荐 skill / agent | 为什么适合 | 接手前必须读取 | 完成标准 | 禁止越界 |
| --- | --- | --- | --- | --- | --- | --- |
| <A> | <规划 / 前端 / 排障 / 审查 / 验证 / skill 更新> | `<skill-name>` / `<agent-name>` | <why this lane fits> | `<path>` / <evidence> | <observable completion> | <scope boundary> |
```

## Fresh-Context Handoff

For each lane, provide the minimum durable context another agent needs:

- approved user outcome
- execution order and the first feature item to claim
- old package / old doc relationship, including which prior conclusions are still valid
- files or docs to read first
- accepted agent suggestions versus unapproved suggestions
- forbidden actions
- dirty worktree boundary: task-owned dirty files versus pre-existing or unrelated dirty files that must not be touched
- validation path and evidence location
- expected progress update location

Do not rely on chat memory for handoff. If a later agent must know it, place it in `prd.md`, `feature_list.json`, `progress.md`, or the task package evidence.

If the route table assigns work to more than one lane, the call order must be explicit. A lane may not start from an old package, a dirty file, or a subagent finding unless the main package says whether that input is authoritative, historical reference, or only a lead.

## Review Boundary

Subagent outputs are leads. The main agent must re-read the cited code, command output, screenshot, or doc before accepting a finding, marking a feature as passed, or writing final sign-off.

For review lanes, require high-confidence findings:

- exact file or evidence location
- triggering input or state
- user impact
- why existing guards do not already prevent it
- concrete fix direction

Clean review is valid. Do not manufacture findings to justify a reviewer lane.
