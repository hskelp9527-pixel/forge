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

feature_list.json 映射：

- Feature ID: `<F001>`
- 初始状态必须是 `passes: false`
- 只有完成对应用户路径测试并记录证据后，才能改为 `passes: true`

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
- where to look first
- what “done” actually means
- how the user can verify it
- what the agent must not do
- which `feature_list.json` item it maps to
- what user-path test can turn `passes` from `false` to `true`
- where evidence should be saved
- how task claim and completion are recorded
- what the next agent should read first if the round stops here
