# Task Package Template

Use this format when restating work to the user or writing handoff-ready task sections for another agent.

```md
#### 任务：<Task Name>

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

接手前必须复述并等待确认：

- 本次任务要做什么
- 本次任务不做什么
- 验收条件
- 禁止执行项

如果用户没有认可复述要求和验收条件，继续确认，不得开发。

BDD 验收场景：

```gherkin
Scenario: <scenario name>
  Given <precondition>
  When <action>
  Then <observable result>
```

完成标准：

- <observable success condition 1>
- <observable success condition 2>

禁止执行项：

- <forbidden action 1>
- <forbidden action 2>

领取与完成记录：

| 任务 | 领取 agent | 分支 | 领取时间 | 完成时间 | 状态 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |
| <Task Name> | <agent-A> | `<branch>` | <YYYY-MM-DD HH:mm> | <YYYY-MM-DD HH:mm> | <待领取/进行中/已完成> | <note> |
```

## Quality Bar

A task package is not complete if it only contains feature names. It must explain:

- why the task exists
- why it matters
- where to look first
- what “done” actually means
- how the user can verify it
- what the agent must not do
- how task claim and completion are recorded
