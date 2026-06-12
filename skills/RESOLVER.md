# Forge Resolver

Use this file to choose the right Forge skill.

## Routing

| User intent | Use | Stop condition |
| --- | --- | --- |
| New repo, docs taxonomy, AGENTS, task rules | `forge-init` | Rules and docs structure are clear |
| Zero-to-one product thinking, full PRD, business/module shape | `forge-deep-prd` | Product PRD is approved |
| Executable task package, PRD-to-development handoff | `forge-task-plan` | Task package has acceptance criteria |
| Local startup, init.sh, env/service/health scan | `forge-startup` | Startup evidence exists |
| AI generation/analysis flow with stages/provider/history/export | `forge-ai-flow` | Stage boundaries are explicit |
| Push, PR, review, merge, deploy follow-through | `forge-ship` | Repo, branch, upload scope, remote state, and review status are reported |

## Priority

When multiple skills match:

1. `forge-init`
2. `forge-deep-prd`
3. `forge-task-plan`
4. `forge-ai-flow`
5. `forge-startup`
6. `forge-ship`

Exception: if the user explicitly asks to ship or push current work, use `forge-ship` after checking repo state.

## Non-Overlap

- `forge-deep-prd` thinks through a product; it does not create executable task tracking.
- `forge-task-plan` creates executable task packages; it does not force a full product PRD.
- `forge-ai-flow` adds AI workflow boundaries; it does not own PRD structure.
- `forge-startup` proves the project can run; it does not deploy.
- `forge-ship` moves reviewed work through Git; it does not decide product scope.
