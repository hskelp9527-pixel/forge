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
