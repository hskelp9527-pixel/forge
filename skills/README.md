# Forge Core Skills

Forge core is the project-to-delivery backbone: project setup, task planning, startup checks, deploy inspection, and Git/PR shipping.

## Skill Map

| Category | Skill | Use when |
| --- | --- | --- |
| Project rules | `forge-init` | A repo needs `AGENTS.md`, docs taxonomy, or task-package rules. |
| Task package | `forge-task-plan` | A requirement needs PRD, `feature_list.json`, `progress.md`, handoff, or approval before coding. |
| Startup | `forge-startup` | A project needs local startup, dependency/env/database checks, health checks, or `init.sh`. |
| Deploy server | `forge-deploy-server` | A remote server needs read-only checks for process, env, DB, health, and logs after a web issue. |
| Talk | `forge-talk` | Current context, task goal, remaining work, and next-agent prompt need a quick continuation brief. |
| Ship | `forge-ship` | Work needs commit, push, review, PR, merge, or deploy follow-through with confirmed repo and branch scope. |

## Install For Codex

Copy the standalone skill directories into Codex skills:

```bash
cp -R skills/forge-* ~/.codex/skills/
```

Invoke by skill name, for example `forge-task-plan` or `forge-startup`.

## Install For Claude Code

Copy the standalone skill directories into Claude skills:

```bash
mkdir -p ~/.claude/skills
cp -R skills/forge-* ~/.claude/skills/
```

Invoke with slash commands if your Claude Code setup exposes installed skills as slash commands, or reference the skill by name.

## Routing

Read `RESOLVER.md` when a request matches more than one skill. Non-core personal skills live in `../jason-skills`.

## Verify

```bash
bash scripts/verify-forge-skills.sh
```
