# Forge Resolver

Use this file to choose the right Forge skill.

## Routing

| User intent | Use | Stop condition |
| --- | --- | --- |
| New repo, docs taxonomy, AGENTS, task rules | `forge-init` | Rules and docs structure are clear |
| Zero-to-one product thinking, full PRD, business/module shape | `forge-deep-prd` | Product PRD is approved |
| Executable task package, PRD-to-development handoff | `forge-task-plan` | Task package has acceptance criteria |
| Local startup, init.sh, env/service/health scan | `forge-startup` | Startup evidence exists |
| Remote server, process/env/DB/log scan | `forge-deploy-server` | Server state is readable without changing it |
| Recent commits, branch drift, repo handoff state | `forge-github-check` | Recent changes on the chosen branch are understood |
| AI generation/analysis flow with stages/provider/history/export | `forge-ai-flow` | Stage boundaries are explicit |
| Reuse/migrate/copy a source feature into a target module | `forge-copy` | Copy Brief identifies reusable assets, adaptation needs, missing runtime conditions, and handoff boundary |
| Push, PR, review, merge, deploy follow-through | `forge-ship` | Repo, branch, upload scope, remote state, and review status are reported |

## Priority

When multiple skills match:

1. `forge-init`
2. `forge-deep-prd`
3. `forge-task-plan`
4. `forge-github-check`
5. `forge-deploy-server`
6. `forge-ai-flow`
7. `forge-copy`
8. `forge-startup`
9. `forge-ship`

Exception: if the user explicitly asks to ship or push current work, use `forge-ship` after checking repo state.

## Non-Overlap

- `forge-deep-prd` thinks through a product; it does not create executable task tracking.
- `forge-task-plan` creates executable task packages; it does not force a full product PRD.
- `forge-ai-flow` adds AI workflow boundaries; it does not own PRD structure.
- `forge-copy` produces a Copy Brief for capability migration; it does not implement, copy code, or create a formal task package.
- `forge-startup` proves the project can run; it does not deploy.
- `forge-deploy-server` inspects a reachable remote server; it does not change it.
- `forge-github-check` reads recent commits and branch drift; it does not ship or modify history.
- `forge-ship` moves reviewed work through Git; it does not decide product scope.
