# Forge Skills

Forge is a personal workflow skill set for product thinking, project setup, task planning, startup checks, AI workflow boundaries, and Git/PR shipping.

## Skill Map

| Category | Skill | Use when |
| --- | --- | --- |
| Project rules | `forge-init` | A repo needs `AGENTS.md`, docs taxonomy, or task-package rules. |
| Product PRD | `forge-deep-prd` | A new product, major module, business line, competitor analysis, or product model needs deep thinking. |
| Task package | `forge-task-plan` | A requirement needs PRD, `feature_list.json`, `progress.md`, handoff, or approval before coding. |
| Startup | `forge-startup` | A project needs local startup, dependency/env/database checks, health checks, or `init.sh`. |
| Deploy server | `forge-deploy-server` | A remote server needs read-only checks for process, env, DB, health, and logs after a web issue. |
| GitHub check | `forge-github-check` | Recent commits, branch drift, or handoff state need a read-only check. |
| AI workflow | `forge-ai-flow` | AI generation/analysis needs stage boundaries, provider verification, history, export, or fallback rules. |
| Capability copy | `forge-copy` | A source feature/module should be reused or migrated into a target module as a PRD-like Copy Brief before coding. |
| Ship | `forge-ship` | Work needs commit, push, review, PR, merge, or deploy follow-through with confirmed repo and branch scope. |

## Install For Codex

Copy the standalone skill directories into Codex skills:

```bash
cp -R skills/forge-* ~/.codex/skills/
```

Invoke by skill name, for example `forge-task-plan` or `forge-deep-prd`.

## Install For Claude Code

Copy the standalone skill directories into Claude skills:

```bash
mkdir -p ~/.claude/skills
cp -R skills/forge-* ~/.claude/skills/
```

Invoke with slash commands if your Claude Code setup exposes installed skills as slash commands, or reference the skill by name.

## Routing

Read `RESOLVER.md` when a request matches more than one skill. The router is documentation, not a visible skill, so `/forge` shows only eight usable Forge skills.

## Verify

```bash
bash scripts/verify-forge-skills.sh
```
