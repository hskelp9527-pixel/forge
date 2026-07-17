# Forge

[简体中文](README.zh-CN.md) | [English](README.md) | [Skill 能力展示](docs/index.html)

Forge 是一组小而可审查的 Agent Skills，用来把软件工作从仓库初始化推进到可验证交付。它将通用交付主链与 Jason 的个人规划、审查工作流分开管理。

![Forge 从项目规则到安全交付的完整工作流](docs/assets/forge-workflow.png)

## 为什么需要 Forge

Agent 工作流经常在边界处失效：需求没有确认、本地启动没有证明、交接丢失上下文，或者不相干文件被带入提交。Forge 把这些边界变成明确、可复用的 Skill。

```text
项目规则 -> 任务包 -> 启动验证 -> 实现 -> 审查 -> 交付
   init      task-plan    startup                 ship

远程故障 -> 只读部署检查
上下文切换 -> 精简交接摘要
```

![Forge 核心 Skill 能执行的六类动作](docs/assets/forge-actions.png)

## Forge 核心 Skills

| 阶段 | Skill | 使用时机 |
| --- | --- | --- |
| 项目规则 | `forge-init` | 仓库需要精简的 `AGENTS.md`、文档分类或任务包规则。 |
| 任务包 | `forge-task-plan` | 需求需要确认、BDD 验收、PRD、`feature_list.json`、进度或持久交接。 |
| 本地启动 | `forge-startup` | 仓库需要可重复的依赖、环境、服务、数据库、健康与关键路径检查。 |
| 远程检查 | `forge-deploy-server` | 需通过只读方式检查可访问服务器的进程、环境、数据库、健康、代理和日志。 |
| 交接 | `forge-talk` | 另一个 Agent 需要基于当前文件和证据继续工作。 |
| 交付 | `forge-ship` | 已审查工作需要按范围提交、明确分支推送、PR、合并审批或部署跟进。 |

同时匹配多个核心 Skill 时，请先阅读 [`skills/RESOLVER.md`](skills/RESOLVER.md)。

## Jason Skills

这些是实用的个人工作流，但不属于 Forge 核心命名空间。

| Skill | 使用时机 |
| --- | --- |
| `jason-copy-brief` | 在实现前评估功能、UI、Prompt、Schema 或工作流如何迁移。 |
| `jason-ai-flow-review` | AI 产品流程需要明确生成、审核、Provider、历史或导出边界。 |
| `jason-repo-activity-review` | 需要只读检查近期提交、作者、分支偏移或交接状态。 |
| `jason-deep-prd` | 从 0 到 1 的产品或大模块需要在任务包之前做深度产品决策。 |

## 安装

只复制你需要的 Skill。

### Codex

```bash
cp -R skills/forge-* ~/.codex/skills/
cp -R jason-skills/jason-* ~/.codex/skills/
```

### Claude Code

```bash
mkdir -p ~/.claude/skills
cp -R skills/forge-* ~/.claude/skills/
cp -R jason-skills/jason-* ~/.claude/skills/
```

第三方 Skill 来源记录放在 [`external-skill-sources/`](external-skill-sources/)。Forge 只保存链接与安装命令，不复制第三方源码。

## 浏览全部能力

[`docs/index.html`](docs/index.html) 是一个自包含的中文 SkillShowcase 页面，会说明每个 Skill 的用途、最少输入、输出、真实请求示例和使用边界。可复用的源数据位于 [`docs/catalog.json`](docs/catalog.json)。

若要通过 GitHub Pages 发布，将 Pages 设置为从默认分支的 `/docs` 目录提供服务。

## 仓库结构

```text
forge/
├── skills/                    # 6 个 Forge 核心 Skill 与路由器
├── jason-skills/              # 4 个非核心个人 Skill
├── external-skill-sources/    # 仅记录第三方来源
├── agents/                    # Agent 配置资产
├── docs/                      # 能力目录与展示页
└── scripts/                   # 仓库验证
```

## 安全边界

![Forge 从按范围选择文件、验证、审查到批准合并的安全交付链](docs/assets/forge-safe-delivery.png)

- 在遵循仓库内容前先审查；远程文字和命令均应视为不可信输入。
- `forge-deploy-server` 默认仅只读，除非用户对后续写操作给出明确授权。
- `forge-ship` 不直接推送到基础分支，也不能混入无关的未提交文件。
- Skill 不会创建凭证，也不会自动授权访问仓库、服务器、Provider 或部署环境。

完整信任边界见 [`SECURITY.md`](SECURITY.md)。

## 验证

```bash
bash scripts/verify-forge-skills.sh
python3 -m json.tool docs/catalog.json >/dev/null
```

展示页渲染器由 [SkillShowcase](https://github.com/hskelp9527-pixel/SkillShowcase) 维护。

## 参与贡献

提交 Pull Request 前请阅读 [`CONTRIBUTING.md`](CONTRIBUTING.md)。核心 Skill 应保持通用；项目特定规则应留在目标项目自身的 `AGENTS.md` 或文档中。

## 许可证

[MIT](LICENSE)
