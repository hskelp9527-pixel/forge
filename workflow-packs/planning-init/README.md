# Planning Init Workflow Pack

This pack combines two skills for starting development work with clear requirements and a repeatable local startup check.

## Skills

- `task-intake-prd-plan`: confirms requirements, scans the codebase, restates acceptance criteria, and creates auditable task packages before implementation.
- `chinab2c-startup-check`: a generic startup scanner that creates or updates a project-local `init.sh` for dependency checks, env/database checks, service startup, and health verification.

## Suggested Order

1. Use `task-intake-prd-plan` when the request is ambiguous, high-impact, multi-module, or needs a PRD/task package.
2. Use `chinab2c-startup-check` before development begins in a repository so the project has a reusable `init.sh`.
3. Run the generated `./init.sh --check-only` before changing code.
4. After implementation, run the repository's normal verification commands plus the generated startup check when relevant.

## Install

Copy each directory under `skills/` into your Codex skills directory:

```bash
cp -R workflow-packs/planning-init/skills/* ~/.codex/skills/
```

Then restart or refresh Codex so the skills list is reloaded.
