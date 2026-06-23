---
name: forge-startup
description: Local startup and environment scanner for repos. Use when you need repeatable checks for dev startup, dependency/env/database validation, service commands, health checks, running processes, or key page/API verification before development. Do not use for remote server inspection.
---

# Forge Startup

Use this skill to create or update a project-local `init.sh` for repeatable local startup checks, including the local app and backend process.

Load the module:

`references/forge-startup.md`

Then follow it. If a repo already has `init.sh`, patch it. If no script exists, generate the smallest safe script that fits the repo scan.

For a generic starting template, reuse:

`templates/init.sh`
