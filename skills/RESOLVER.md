# Forge Resolver

Use this file to choose the right core Forge skill.

## Routing

| User intent | Use | Stop condition |
| --- | --- | --- |
| New repo, docs taxonomy, AGENTS, task rules | `forge-init` | Rules and docs structure are clear |
| Executable task package, PRD-to-development handoff | `forge-task-plan` | Task package has acceptance criteria |
| Local startup, init.sh, env/service/health scan | `forge-startup` | Startup evidence exists |
| Remote server, process/env/DB/log scan | `forge-deploy-server` | Server state is readable without changing it |
| Current context, task goal, remaining work, next-agent prompt | `forge-talk` | Next agent can start from a concise continuation brief |
| Push, PR, review, merge, deploy follow-through | `forge-ship` | Repo, branch, upload scope, remote state, and review status are reported |

## Priority

When multiple skills match:

1. `forge-init`
2. `forge-task-plan`
3. `forge-deploy-server`
4. `forge-talk`
5. `forge-startup`
6. `forge-ship`

Exception: if the user explicitly asks to ship or push current work, use `forge-ship` after checking repo state.

## Non-Overlap

- `forge-task-plan` creates executable task packages; it does not force a full product PRD.
- `forge-startup` proves the project can run; it does not deploy.
- `forge-deploy-server` inspects a reachable remote server; it does not change it.
- `forge-talk` produces a quick continuation brief and next-agent prompt; it does not create a PRD or ship changes.
- `forge-ship` moves reviewed work through Git; it does not decide product scope.

Non-core personal workflows moved to `../jason-skills`: `jason-deep-prd`, `jason-ai-flow-review`, `jason-copy-brief`, and `jason-repo-activity-review`.
