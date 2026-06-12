# Workflow Me

Reusable workflow skills for Codex and Claude.

## Current Skills

- `skills/forge-system/`: routing entry and resolver.
- `skills/forge-init/`: project rules, `AGENTS.md`, and docs taxonomy.
- `skills/forge-task-plan/`: PRD, task package, `feature_list.json`, and `progress.md`.
- `skills/forge-deep-prd/`: deep product PRD mode for zero-to-one products or major modules.
- `skills/forge-startup/`: local startup scan, dependency/env checks, and reusable `init.sh`.
- `skills/forge-ai-flow/`: AI product workflow stage boundaries and provider verification.
- `skills/forge-ship/`: push, review, PR, and merge workflow.

Forge uses one thin router plus six capability skills. They are stored as standalone top-level skill directories so Codex and Claude show only one visible entry per skill.

Old project-specific skill folders, obsolete workflow packs, and visible `*-pack` wrappers have been removed. Project-specific behavior should live in each project's own `AGENTS.md`, docs, or overlay package.

## Install

See `skills/forge-system/README.md`.
