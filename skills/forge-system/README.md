# Forge Skills

Forge is a personal workflow skill set for product thinking, project setup, task planning, startup checks, AI workflow boundaries, and Git/PR shipping.

## Skills

| Skill | Use |
| --- | --- |
| `forge-system` | Index and router |
| `forge-init` | Project rules, `AGENTS.md`, docs taxonomy |
| `forge-deep-prd` | Full product PRD for zero-to-one work |
| `forge-task-plan` | Executable task packages with `feature_list.json` and `progress.md` |
| `forge-startup` | Local startup scan and `init.sh` |
| `forge-ai-flow` | AI product workflow stage boundaries |
| `forge-ship` | Push to `jason`, code review, PR, merge to `main` |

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

Read `RESOLVER.md` when a request matches more than one skill.

## Verify

```bash
bash skills/forge-system/scripts/verify-skills.sh
```
