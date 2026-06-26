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

## 1. 需求输入、Agent 反馈与换路思考

### 1.1 用户原始描述

- <忠实记录用户提出的目标、约束和明确要求>

### 1.2 Agent 理解

- <用 agent 自己的话复述目标、成功标准、影响范围和隐含意图>

### 1.3 Agent 反馈

| 类型 | 反馈内容 | 对用户的影响 | 建议采纳状态 |
| --- | --- | --- | --- |
| 建议 / 提醒 / 风险 / 待确认 / 换个思路 | <具体反馈> | <为什么用户需要知道> | 建议采纳 / 暂不采纳 / 待用户决定 |

如果没有实质反馈，写：`未发现需要改变方案的关键风险或反对意见，但仍已检查是否存在更小、更稳或不同路径`。

### 1.4 换路思考

| 路径 | 核心思路 | 和用户原始思路的差异 | 适用条件 | 取舍 |
| --- | --- | --- | --- | --- |
| 原始路径 | <沿用户原始描述推进> | <基准路径> | <什么时候适合> | <代价和风险> |
| 换路 A | <另一种解决问题的方式> | <差异> | <什么时候适合> | <代价和风险> |

如果最终仍建议使用原始路径，必须说明被比较过的替代路径为什么不如原始路径。

### 1.5 用户决定记录

- 已采纳：
- 暂不采纳：
- 待确认：

## 2. 背景与目标

## 3. 当前项目事实

接手 agent 必须先自行扫描这些代码文件，不允许只读本文档就开始实现：

- `<path>`
- `<path>`
- `<path>`

### 3.1 旧包 / 旧文档关系

| 旧包或文档 | 当前关系 | 仍需继承 | 已废弃或不适用 | 接手 agent 动作 |
| --- | --- | --- | --- | --- |
| `<path>` / 未发现 | 继续 / 替代 / 拆分 / 归档 / 无关系 | <仍有效内容> | <过期结论> | <先读 / 只作参考 / 不再执行> |

如果没有相关旧包，写：`未发现旧包或相关文档，本 PRD 是当前唯一执行依据`。

### 3.2 当前工作区与脏改边界

| 文件 | 状态 | 归属 | 本任务是否允许修改 | 处理要求 |
| --- | --- | --- | --- | --- |
| `<path>` | modified / untracked / deleted | 本任务 / 预先存在 / 无关 | 是 / 否 | <可编辑 / 不碰 / 不 stage / 不格式化 / 需用户确认> |

接手 agent 不得修改、清理、格式化、stage 或提交标记为预先存在或无关的脏改。

## 4. 核心判断

## 5. PRD

### 5.1 范围

### 5.2 用户角色

### 5.3 功能需求

### 5.4 非目标

## 6. 数据设计

## 7. 接口与实现方案

## 8. 页面改造范围

## 9. 开发步骤

### 9.1 接手前确认流程

接手 agent 开始开发前必须先完成：

1. 打开本文档。
2. 打开 `feature_list.json` 与 `progress.md`。
3. 按 `3.1` 判断旧包关系，确认没有沿用过期结论。
4. 按 `3.2` 确认脏改边界，不能碰无关脏改。
5. 自行扫描上方列出的相关代码文件，做深度确认。
6. 复述本次任务要做什么、验收条件是什么、禁止执行项是什么，以及哪些 Agent 建议已经被用户确认采纳。
7. 如果用户没有认可复述内容，继续确认，不得开发。

用户只需要确认流程、验收条件和禁止执行项；更细的开发实现细节由接手 agent 基于代码扫描后自行决定。

### 9.2 Fresh-Context Handoff

| 项目 | 交接内容 |
| --- | --- |
| 接手前执行顺序 | 1. <读规则> 2. <读旧包关系> 3. <查脏改> 4. <读代码入口> 5. <领取一个 feature> 6. <复述并等待确认> |
| 当前上下文摘要 | <把聊天里必须知道的信息写进来> |
| 已确认范围 | <用户已确认要做什么> |
| 明确不做 | <不在本轮做什么> |
| 禁止事项 | <不能改的文件、服务、数据、provider、分支、UX 路径> |
| 验证要求 | <必须跑的验证、命令、用户路径和证据路径> |
| 停止条件 | <遇到旧包矛盾、脏改不清、验证失败、权限不足时如何停下并记录> |

### 9.5 Skill / Agent Routing

| 子任务 | 任务性质 | 推荐 skill / agent | 为什么适合 | 接手前必须读取 | 完成标准 | 禁止越界 |
| --- | --- | --- | --- | --- | --- | --- |
| <A> | <规划 / 前端 / 排障 / 审查 / 验证 / skill 更新> | `<skill-name>` / `<agent-name>` | <为什么不是其他 skill> | `<path>` / <证据> | <用户可验收结果> | <不能改什么> |

说明：

- 如果需要先由 `$think` 判断方向，再由 `$task-skill-router` 拆 skill 路由，把两个阶段分开写。
- 如果工作需要任务包、`feature_list.json`、`progress.md` 或多轮接手，路由后的执行规划仍归 `$forge-task-plan` 管。
- Subagent 的输出必须由主 Agent 复核；不能把 subagent finding 直接写成已验证事实。

## 10. BDD 验收场景

```gherkin
Feature: <功能名称>

Scenario: <场景名称>
  Given <前置条件>
  When <用户动作或系统事件>
  Then <用户可见或系统可验证结果>
```

## 11. 质量模式建议

| 模式 | 是否推荐 | 原因 | Token / 质量取舍 | 用户确认状态 |
| --- | --- | --- | --- | --- |
| 轻量验证 | 是 / 否 | <适合小改动、低风险、可回滚> | <省 token，但覆盖较浅> | 待确认 / 已确认 / 不采用 |
| 关键路径 TDD | 是 / 否 | <适合中型任务或核心路径> | <只在高价值路径消耗 token> | 待确认 / 已确认 / 不采用 |
| 完整 TDD | 是 / 否 | <适合高风险、多模块、权限/资金/数据损失> | <质量最高，但 token 和时间成本最高> | 待确认 / 已确认 / 不采用 |

BDD 验收场景必须先定义；TDD 是否执行由用户确认质量模式后决定。

## 12. 验收标准

## 13. 禁止执行项

必须包含：

- 不得碰旧包关系中标记为只作历史参考或已废弃的执行路径。
- 不得碰 `3.2` 中标记为预先存在或无关的脏改。
- 不得在没有证据的情况下把 `feature_list.json` 的 `passes` 改为 `true`。

## 14. 任务领取与完成记录

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |
| <A> | <agent-A> | `<branch>` | <YYYY-MM-DD HH:mm> | <YYYY-MM-DD HH:mm> | <待领取/进行中/已完成> | <note> |

领取任务时必须记录 agent、任务名、分支和时间。完成任务时必须记录完成时间、验证结果和剩余风险。

## 15. 风险与取舍

## 16. 结果定义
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
- Related old package: `<path>` / none; relationship: continue / replace / split / supersede / no relation
- Dirty worktree boundary: <task-owned dirty files; pre-existing or unrelated dirty files that must not be touched>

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
- 本轮只提交任务相关文件：是 / 否；如果否，说明原因
- 预先存在或无关脏改是否保持未触碰：是 / 否 / 不适用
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
- 旧包关系是否写清楚：通过 / 不通过
- 脏改边界是否写清楚且未越界：通过 / 不通过

### 发现的问题

### 修复动作

### 下一轮建议
```

## Process Log Skeleton

```md
# <Title> 过程日志

日期：<YYYY-MM-DD>

用途：记录需求确认、代码扫描结论、设计取舍，供后续复盘或技能化抽取。

## 1. 需求输入、Agent 反馈与换路思考

### 用户原始描述

- <忠实记录用户提出的目标、约束和明确要求>

### Agent 理解

- <用 agent 自己的话复述目标、成功标准、影响范围和隐含意图>

### Agent 反馈

| 类型 | 反馈内容 | 对用户的影响 | 建议采纳状态 |
| --- | --- | --- | --- |
| 建议 / 提醒 / 风险 / 待确认 / 换个思路 | <具体反馈> | <为什么用户需要知道> | 建议采纳 / 暂不采纳 / 待用户决定 |

如果没有实质反馈，写：`未发现需要改变方案的关键风险或反对意见，但仍已检查是否存在更小、更稳或不同路径`。

### 换路思考

| 路径 | 核心思路 | 和用户原始思路的差异 | 适用条件 | 取舍 |
| --- | --- | --- | --- | --- |
| 原始路径 | <沿用户原始描述推进> | <基准路径> | <什么时候适合> | <代价和风险> |
| 换路 A | <另一种解决问题的方式> | <差异> | <什么时候适合> | <代价和风险> |

如果最终仍建议使用原始路径，必须说明被比较过的替代路径为什么不如原始路径。

### 用户决定记录

- 已采纳：
- 暂不采纳：
- 待确认：

## 2. 代码扫描结论

## 3. 关键设计判断

## 4. 本轮确认后的范围

## 5. 页面与交互口径

## 6. BDD 验收场景

## 7. 质量模式建议

| 模式 | 是否推荐 | 原因 | Token / 质量取舍 | 用户确认状态 |
| --- | --- | --- | --- | --- |
| 轻量验证 | 是 / 否 | <适合小改动、低风险、可回滚> | <省 token，但覆盖较浅> | 待确认 / 已确认 / 不采用 |
| 关键路径 TDD | 是 / 否 | <适合中型任务或核心路径> | <只在高价值路径消耗 token> | 待确认 / 已确认 / 不采用 |
| 完整 TDD | 是 / 否 | <适合高风险、多模块、权限/资金/数据损失> | <质量最高，但 token 和时间成本最高> | 待确认 / 已确认 / 不采用 |

BDD 验收场景必须先定义；TDD 是否执行由用户确认质量模式后决定。

## 8. 用户确认记录

- 已确认的复述：
- 已确认的验收条件：
- 已确认的禁止执行项：
- 已确认的质量模式：<轻量验证 / 关键路径 TDD / 完整 TDD>
- 已确认的 Skill / Agent 路由：
- 下一阶段建议：<写 PRD / 进入开发 / 继续确认>

## 9. Skill / Agent Routing

| 子任务 | 推荐 skill / agent | 输入证据 | 完成标准 | 状态 |
| --- | --- | --- | --- | --- |
| <A> | `<skill-name>` / `<agent-name>` | `<path>` / <证据> | <完成标准> | <待确认 / 已确认 / 不采用> |

## 10. 任务领取与完成记录

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |

## 11. 输出文档清单
```

## Old Doc Status Update Pattern

```md
状态：已确认完成（<YYYY-MM-DD>）

完成确认：

- <why this doc is now complete>
- <where the next-phase work moved>
```
