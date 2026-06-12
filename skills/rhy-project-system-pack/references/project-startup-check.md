# Project Startup Check Module

Use this module when a repo needs a repeatable startup scan or a project-local `init.sh`.

## Value Assessment

This module is valuable and generic. It customizes itself from the current repository scan.

## Goal

Create or maintain a safe `init.sh` that can:

- identify the stack and package manager
- inspect dependency and env requirements without printing secrets
- detect local service commands
- detect health endpoints and key pages/APIs
- support `--check-only`, `--skip-install`, `--skip-start`, and `--open`
- write logs to an ignored local directory

## Procedure

1. Read project rules: `AGENTS.md`, `README.md`, `docs/`, existing setup scripts.
2. If `init.sh` exists, patch it rather than replacing it blindly.
3. Detect package manager from lock files.
4. Detect service commands from scripts, Makefile, Docker Compose, Procfile, and docs.
5. Detect ports and health URLs from env examples, configs, route files, and docs.
6. Generate or patch `init.sh`.
7. Make it executable.
8. Verify with:
   - `bash -n init.sh`
   - `./init.sh --check-only --skip-install`

## Safety Rules

- Do not `source .env` directly. Parse key/value safely.
- Do not print secret values.
- Do not run migrations, resets, seeders, deployment, or destructive commands unless explicitly requested.
- Use the repo's native install/start commands before inventing new ones.
- Treat optional services as warnings, not hard failures.
- If connectivity cannot be safely checked, validate config presence and explain the limitation.

## Standalone Skill

For direct invocation use:

`skills/rhy-project-system-pack/capabilities/project-startup-check/SKILL.md`
