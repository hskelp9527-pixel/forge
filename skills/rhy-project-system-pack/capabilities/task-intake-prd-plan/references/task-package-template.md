# Task Package Template

Use this format when restating work to the user or writing handoff-ready task sections for another agent.

```md
#### 任务：<Task Name>

用户描述、Agent 反馈与换路思考：

用户原始描述：

- <忠实记录用户提出的目标、约束和明确要求>

Agent 理解：

- <用 agent 自己的话复述目标、成功标准、影响范围和隐含意图>

Agent 反馈：

| 类型 | 反馈内容 | 对用户的影响 | 建议采纳状态 |
| --- | --- | --- | --- |
| 建议 / 提醒 / 风险 / 待确认 / 换个思路 | <具体反馈> | <为什么用户需要知道> | 建议采纳 / 暂不采纳 / 待用户决定 |

换路思考：

| 路径 | 核心思路 | 和用户原始思路的差异 | 适用条件 | 取舍 |
| --- | --- | --- | --- | --- |
| 原始路径 | <沿用户原始描述推进> | <基准路径> | <什么时候适合> | <代价和风险> |
| 换路 A | <另一种解决问题的方式> | <差异> | <什么时候适合> | <代价和风险> |

如果最终仍建议使用原始路径，必须说明被比较过的替代路径为什么不如原始路径。

用户决定记录：

- 已采纳：
- 暂不采纳：
- 待确认：

背景：

- <what current problem or confusion exists>
- <what in the current system makes this necessary>

为什么开发：

- <why this should be done now>
- <why later tasks or users depend on it>

开发意义：

- <what this unlocks operationally or product-wise>
- <what risk or wasted effort it removes>

全局影响：

- <which modules / users / admin flows are affected>
- <what can break if done incorrectly>

接手 agent 先看这些模块，不要只看文档：

- `<path>`
- `<path>`
- `<path>`

接手 agent 必须自行扫描上述代码后再决定具体实现。不要只根据本文档直接编码。

接手后要完成什么：

- <deliverable 1>
- <deliverable 2>
- <deliverable 3>

feature_list.json 映射：

- Feature ID: `<F001>`
- 初始状态必须是 `passes: false`
- 只有完成对应用户路径测试并记录证据后，才能改为 `passes: true`

接手前必须复述并等待确认：

- 本次任务要做什么
- 本次任务不做什么
- 验收条件
- 用户已确认的质量模式
- 禁止执行项
- 哪些 Agent 建议或换路思考已经被用户确认采纳，哪些只是上一轮 agent 的提醒

如果用户没有认可复述要求和验收条件，继续确认，不得开发。

BDD 验收场景：

```gherkin
Scenario: <scenario name>
  Given <precondition>
  When <action>
  Then <observable result>
```

质量模式建议：

| 模式 | 是否推荐 | 原因 | Token / 质量取舍 | 用户确认状态 |
| --- | --- | --- | --- | --- |
| 轻量验证 | 是 / 否 | <适合小改动、低风险、可回滚> | <省 token，但覆盖较浅> | 待确认 / 已确认 / 不采用 |
| 关键路径 TDD | 是 / 否 | <适合中型任务或核心路径> | <只在高价值路径消耗 token> | 待确认 / 已确认 / 不采用 |
| 完整 TDD | 是 / 否 | <适合高风险、多模块、权限/资金/数据损失> | <质量最高，但 token 和时间成本最高> | 待确认 / 已确认 / 不采用 |

BDD 验收场景必须先定义；TDD 是否执行由用户确认质量模式后决定。接手 agent 不得把未确认的 TDD 建议当成强制要求。

完成标准：

- <observable success condition 1>
- <observable success condition 2>
- `feature_list.json` 中对应 feature 的状态真实反映测试结果
- `progress.md` 已追加本轮完成、修改文件、测试、证据、剩余工作和下一轮建议

禁止执行项：

- <forbidden action 1>
- <forbidden action 2>

每轮收工四件事：

1. 跑一次本任务涉及的用户路径测试。
2. 更新 `progress.md`。
3. 提交 git commit。
4. 确认 `git status` 干净。

如果任一项无法完成，必须在 `progress.md` 写明原因、剩余风险、下一轮处理建议，并保持未验证 feature 的 `passes: false`。

领取与完成记录：

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |
| <Task Name> | <agent-A> | `<branch>` | <YYYY-MM-DD HH:mm> | <YYYY-MM-DD HH:mm> | <待领取/进行中/已完成> | <note> |
```

## Quality Bar

A task package is not complete if it only contains feature names. It must explain:

- why the task exists
- why it matters
- what the user said and what the agent added as feedback
- what alternate solution frames were considered
- which agent suggestions the user accepted, rejected, or left undecided
- which quality mode the user confirmed and what verification that implies
- where to look first
- what “done” actually means
- how the user can verify it
- what the agent must not do
- which `feature_list.json` item it maps to
- what user-path test can turn `passes` from `false` to `true`
- where evidence should be saved
- how task claim and completion are recorded
- what the next agent should read first if the round stops here
