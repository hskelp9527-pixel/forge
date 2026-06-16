# Copy Brief Template

Use this structure for the final output. Write in Chinese by default.

## 结论

- 推荐迁移方式：
- 迁移价值：
- 最大风险：
- 当前是否具备后续开发条件：

## 1. 输入范围

- 源功能：
- 目标模块：
- 输入模式：
- 已检查材料：
- 明确不做：

## 2. 源功能能力拆解

| 能力层 | 已确认内容 | 证据/来源 | 不确定项 |
| --- | --- | --- | --- |
| 用户目标/流程 |  |  |  |
| UI/交互 |  |  |  |
| Prompt/生成逻辑 |  |  |  |
| 数据/schema |  |  |  |
| API/服务 |  |  |  |
| 历史/导出/复用 |  |  |  |
| 权限/组织边界 |  |  |  |
| 运行环境/外部依赖 |  |  |  |

## 3. 目标模块适配判断

- 目标模块已有能力：
- 目标模块缺口：
- 与现有架构冲突点：
- 对用户路径的影响：

## 4. 复用清单

| 资产/能力 | 分类 | 复用方式 | 需要调整 | 用户价值 |
| --- | --- | --- | --- | --- |
|  | 直接复用/适配后复用/只作参考/不可复用/未知 |  |  |  |

## 5. 外部实现条件 Gate

Use `external-conditions.md` for this section.

| 条件 | 当前状态 | 阻塞的可复用资产 | 用户侧不可用能力 | 开发时应补什么 | 补齐后可复用什么 |
| --- | --- | --- | --- | --- | --- |
| Provider/API/credentials/env |  |  |  |  |  |
| Runtime service/worker/queue |  |  |  |  |  |
| Storage/export/history |  |  |  |  |  |
| Permission/quota/deployment |  |  |  |  |  |

## 6. 推荐迁移方案

- 路径：
- 为什么：
- 对用户的影响：
- 不建议的路径：

## 7. 后续开发验收口径

List acceptance checks for a later implementation task. Do not mark them passed.

- 用户能：
- 系统应：
- 历史/导出应：
- 权限/错误状态应：
- 外部条件应：

## 8. 下一步

Choose one:

- 继续补充源/目标上下文。
- 保留为规划文档。
- 用户确认后交给 `forge-task-plan` 创建正式任务包。
- 用户确认后交给后续开发 Agent 基于本文档再拆解和实现。
