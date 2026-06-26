# Forge Talk Template

Use this template for quick continuation briefs. Keep it compact; remove sections that do not change the next agent's action.

````md
## 接手结论

用 3-6 句说明：当前任务做到哪里、最重要的上下文是什么、下一位 agent 第一件事应该做什么。

## 用户目标

- 目标：
- 非目标：
- 用户特别强调：

## 当前上下文

- 项目 / 仓库：
- 当前目录：
- 当前分支：
- 任务包 / 文档：
- 相关文件：
- 现有脏改动：

## 已完成 / 未完成 / 未验证

### 已完成

-

### 未完成

-

### 未验证或风险

-

## 关键约束与不要踩的坑

-

## 下一步行动

1.
2.
3.

## 验收方式

-

## 给下一个 agent 的启动提示词

```text
你现在接手这个任务：

目标：

当前状态：

必须先读：

下一步：

验收：

不要做：
```
````

## Compression Rules

Keep:

- final user requirements and later corrections
- task package path, status, and evidence
- files, commands, errors, env names, providers, routes, and validation evidence
- decisions and rejected paths that change the next action
- pre-existing dirty worktree boundaries
- concrete next steps and pass/fail checks

Drop:

- repeated discussion
- casual conversation
- replaced ideas with no remaining effect
- generic best practices
- hidden reasoning that does not change the next action

Use `待确认` for uncertain facts.
