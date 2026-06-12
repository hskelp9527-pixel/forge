---
name: forge-startup
description: Generic project startup scanner. Use when a repo needs a reusable init.sh, local startup scan, dependency/env/database checks, service start commands, health checks, or key page/API verification before development. Customizes itself from the current repo's AGENTS.md, README, scripts, env examples, and route files.
---

# Forge Startup

Use this skill to create or update a project-local `init.sh` for repeatable local startup checks.

Load the module:

`skills/forge-system-pack/references/forge-startup.md`

Then follow it. If a repo already has `init.sh`, patch it. If no script exists, generate the smallest safe script that fits the repo scan.

For a generic starting template, reuse:

`skills/forge-system-pack/capabilities/forge-startup/templates/init.sh`
