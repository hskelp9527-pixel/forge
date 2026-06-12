# Workflow Me

Reusable workflow skills for Codex and Claude.

## Current Pack

- `skills/forge-system-pack/`: Forge workflow system.

Forge uses one thin router plus six capability skills:

- `forge-system`: routing entry and pack index.
- `forge-init`: project rules, `AGENTS.md`, and docs taxonomy.
- `forge-task-plan`: PRD, task package, `feature_list.json`, and `progress.md`.
- `forge-deep-prd`: deep product PRD mode for zero-to-one products or major modules.
- `forge-startup`: local startup scan, dependency/env checks, and reusable `init.sh`.
- `forge-ai-flow`: AI product workflow stage boundaries and provider verification.
- `forge-ship`: push, review, PR, and merge workflow.

Old project-specific skill folders and obsolete workflow packs have been removed. Project-specific behavior should live in each project's own `AGENTS.md`, docs, or overlay package.

## Install

See `skills/forge-system-pack/README.md`.
