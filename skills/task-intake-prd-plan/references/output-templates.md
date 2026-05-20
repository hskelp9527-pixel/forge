# Output Templates

## File Naming Rule

Unless repo-local instructions override it, name new planning documents as:

```text
<项目名>-<本次开发任务命名>-<YYYYMMDD>.md
```

Example:

```text
newchinab2c-ai-video-extension-20260511.md
```

## PRD + Development Plan Skeleton

```md
# <Title>

日期：<YYYY-MM-DD>

状态：需求已确认，待开发

## 1. 背景与目标

## 2. 当前项目事实

接手 agent 必须先自行扫描这些代码文件，不允许只读本文档就开始实现：

- `<path>`
- `<path>`
- `<path>`

## 3. 核心判断

## 4. PRD

### 4.1 范围

### 4.2 用户角色

### 4.3 功能需求

### 4.4 非目标

## 5. 数据设计

## 6. 接口与实现方案

## 7. 页面改造范围

## 8. 开发步骤

### 8.1 接手前确认流程

接手 agent 开始开发前必须先完成：

1. 打开本文档。
2. 自行扫描上方列出的相关代码文件，做深度确认。
3. 复述本次任务要做什么、验收条件是什么、禁止执行项是什么。
4. 如果用户没有认可复述内容，继续确认，不得开发。

用户只需要确认流程、验收条件和禁止执行项；更细的开发实现细节由接手 agent 基于代码扫描后自行决定。

## 9. BDD 验收场景

```gherkin
Feature: <功能名称>

Scenario: <场景名称>
  Given <前置条件>
  When <用户动作或系统事件>
  Then <用户可见或系统可验证结果>
```

## 10. 验收标准

## 11. 禁止执行项

## 12. 任务领取与完成记录

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |
| <A> | <agent-A> | `<branch>` | <YYYY-MM-DD HH:mm> | <YYYY-MM-DD HH:mm> | <待领取/进行中/已完成> | <note> |

领取任务时必须记录 agent、任务名、分支和时间。完成任务时必须记录完成时间、验证结果和剩余风险。

## 13. 风险与取舍

## 14. 结果定义
```

## Task Package Directory Skeleton

Use this layout when the work needs multi-round execution, agent handoff, auditability, or explicit process logging.

```text
docs/tasks/<task-name>-<YYYYMMDD>/
  prd.md
  feature_list.json
  progress.md
  evidence/
    screenshots/
    logs/
```

If the repo has a stronger document naming convention, keep that convention and place `feature_list.json` and `progress.md` next to the task document or in a clearly linked directory.

## feature_list.json Skeleton

Every executable feature starts as `passes: false`. Set it to `true` only after the corresponding user-path test has run and evidence is recorded.

```json
[
  {
    "id": "F001",
    "feature": "<功能描述>",
    "user_steps": [
      "<用户第一步做什么>",
      "<用户第二步做什么>"
    ],
    "acceptance": [
      "<怎么验收>",
      "<看到什么算通过>"
    ],
    "passes": false,
    "evidence": [],
    "notes": ""
  }
]
```

Rules:

- Each item must contain a feature description, user operation steps, acceptance method, and `passes: false`.
- Do not change `passes` to `true` without a user-path test and linked evidence.
- Keep failed, blocked, or unverified items at `passes: false`.
- Use `notes` to explain blockers, partial completion, or remaining risk.

## progress.md Skeleton

Append one round section at the end of every development execution round. Do not rewrite previous rounds except to fix obvious typos.

```md
# <Title> Progress

用途：让下一轮 agent 不问人也能继续。

## Current State

- Status: <planning / in-progress / blocked / complete>
- Active branch: `<branch>`
- Latest commit: `<hash or none>`
- Feature list: `feature_list.json`

## Round <N> - <YYYY-MM-DD HH:mm>

### 本轮完成了什么

### 修改了哪些文件

### 测试了什么

### 证据在哪里

- Screenshots:
- Logs:
- Commands:

### 还剩什么

### 未说明 / 未解决的失败项

### 下轮建议从哪里继续

### Git 状态

- Commit: `<hash>`
- git status: clean / not clean
```

## Main Agent Audit Skeleton

Append this to `progress.md` after code review / integration review for multi-agent or handoff work.

```md
## Main Agent Audit - <YYYY-MM-DD HH:mm>

### 审计结果

通过 / 不通过

### 检查项

- feature_list.json 是否真实更新：通过 / 不通过
- 每个 passes:true 是否有测试证据：通过 / 不通过
- progress.md 是否能让下一轮接手：通过 / 不通过
- 测试截图 / 日志 / 命令证据是否存在：通过 / 不通过
- 是否存在未说明的失败项：通过 / 不通过
- git commit 是否存在：通过 / 不通过
- git status 是否干净：通过 / 不通过
- 下一轮 Agent 能否不问人直接继续：通过 / 不通过

### 发现的问题

### 修复动作

### 下一轮建议
```

## Process Log Skeleton

```md
# <Title> 过程日志

日期：<YYYY-MM-DD>

用途：记录需求确认、代码扫描结论、设计取舍，供后续复盘或技能化抽取。

## 1. 需求输入摘要

## 2. 代码扫描结论

## 3. 关键设计判断

## 4. 本轮确认后的范围

## 5. 页面与交互口径

## 6. BDD 验收场景

## 7. 用户确认记录

- 已确认的复述：
- 已确认的验收条件：
- 已确认的禁止执行项：
- 下一阶段建议：<写 PRD / 进入开发 / 继续确认>

## 8. 任务领取与完成记录

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |

## 9. 输出文档清单
```

## Old Doc Status Update Pattern

```md
状态：已确认完成（<YYYY-MM-DD>）

完成确认：

- <why this doc is now complete>
- <where the next-phase work moved>
```
