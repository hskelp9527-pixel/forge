---
name: forge-deploy-server
description: Read-only remote server deployment scanner for Forge workflows. Use when you can SSH into a server and need to inspect app processes, env loading, database connectivity, health endpoints, Nginx, PM2/systemd, and recent logs after a web issue. Do not use for local startup checks or any write action.
---

# Forge Deploy Server

## Overview

Use this skill to inspect a remote server after a bad deploy, 5xx, or broken page. Keep it read-only and follow the shortest evidence path from host access to process, env, database, health, and logs.

## Workflow

1. Confirm the target: host, service name, release or branch, and app path on the server.
2. Verify SSH lands on the expected machine.
3. Check host pressure first: uptime, disk, memory, and obvious resource exhaustion.
4. Check the runtime layer: Nginx, PM2, systemd, Docker, or the process manager actually used on that server.
5. Check config loading: env file presence, required runtime keys, and whether the running process sees them. Never print secret values.
6. Check data access: database connectivity, tunnel/socket state, and migration state if relevant.
7. Check HTTP truth: local health endpoint, public URL, and one key page or API that proves traffic is working.
8. Check recent evidence: app logs, Nginx logs, crash loops, and deploy logs.

## Guardrails

- Stay read-only.
- Do not restart services, edit files, run migrations, or deploy unless the user explicitly asks for that next step.
- If SSH or credentials are missing, report the exact inspection gap and stop.
- If a secret is needed, only confirm presence or absence.

## Output

- Separate observed facts from inference.
- End with the most likely cause and the next read-only confirmation step.

## Reference

See `references/forge-deploy-server.md` for the scan order and common command patterns.
