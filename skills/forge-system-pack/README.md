# Forge System Pack

Forge is a personal workflow skill pack for product thinking, project setup, task planning, startup checks, AI workflow boundaries, and Git/PR shipping.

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

Copy each capability directory into Codex skills:

```bash
cp -R skills/forge-system-pack/capabilities/* ~/.codex/skills/
cp -R skills/forge-system-pack ~/.codex/skills/forge-system-pack
```

Invoke by skill name, for example `forge-task-plan` or `forge-deep-prd`.

## Install For Claude Code

Copy each capability directory into Claude skills:

```bash
mkdir -p ~/.claude/skills
cp -R skills/forge-system-pack/capabilities/* ~/.claude/skills/
cp -R skills/forge-system-pack ~/.claude/skills/forge-system-pack
```

Invoke with slash commands if your Claude Code setup exposes installed skills as slash commands, or reference the skill by name.

## Routing

Read `RESOLVER.md` when a request matches more than one skill.

## Verify

```bash
bash skills/forge-system-pack/scripts/verify-pack.sh
```
