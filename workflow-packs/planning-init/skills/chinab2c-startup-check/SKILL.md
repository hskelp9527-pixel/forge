---
name: chinab2c-startup-check
description: Generic project startup scanner. Use when a repo needs a reusable init.sh that scans local project dependencies, env/database requirements, service start commands, health checks, and key pages or APIs before development. Despite the legacy name, this skill is not ChinaB2C-specific.
---

# Generic Startup Init Scanner

This skill creates or updates a project-local `init.sh` so every development round can begin with the same fast, evidence-based startup scan.

The folder keeps the legacy name `chinab2c-startup-check` for compatibility, but the workflow must stay generic. Do not hardcode ChinaB2C paths, ports, routes, database hosts, or service names unless the current repository scan proves they are correct for that repository.

## When To Use

Use this skill when the user says things like:

- 开工检查
- 初始化项目
- 扫描本地项目状态
- 生成 init.sh
- 启动前检查依赖 / 环境变量 / 数据库 / 服务
- 快速确认项目能不能跑

## Goal

Produce a reusable `init.sh` in the target repository that can:

- identify the project stack and package manager
- install or verify dependencies
- load `.env`-style files safely without executing secrets as shell code
- check required environment variables without printing secret values
- check database configuration and, when safe dependencies exist, connectivity
- start local services with repository-native commands
- run basic health checks
- verify key pages or API routes
- provide a `--check-only` mode for non-mutating diagnostics
- write logs under a local ignored directory such as `output/init/` or `.init/logs/`

## Workflow

1. Read repository rules.
   - Open `AGENTS.md`, `README.md`, package docs, and existing setup scripts.
   - If an `init.sh` already exists, inspect it first and patch it instead of replacing it blindly.

2. Scan the local project.
   - Detect package manager from lock files: `pnpm-lock.yaml`, `package-lock.json`, `yarn.lock`, `bun.lockb`, `uv.lock`, `poetry.lock`, `requirements.txt`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `Gemfile`, `composer.json`.
   - Detect service commands from `package.json` scripts, `Makefile`, `docker-compose*.yml`, `Procfile`, `scripts/`, and README setup sections.
   - Detect likely ports from `.env.example`, `.env`, `vite.config.*`, `next.config.*`, server entrypoints, Docker compose, and docs.
   - Detect health endpoints from route files and docs, commonly `/health`, `/api/health`, `/status`, or `/api/status`.
   - Detect key pages or APIs from router files, app directories, page files, OpenAPI specs, or README examples.

3. Decide the script contract.
   - Keep default behavior useful but safe.
   - Include `--check-only`, `--skip-install`, `--skip-start`, and `--open` when the platform supports it.
   - Prefer env overrides such as `FRONTEND_PORT`, `BACKEND_PORT`, `APP_URL`, `API_URL`, `HEALTH_URLS`, `KEY_URLS`, and `START_COMMAND`.
   - Never print full secret values. At most print whether a required variable is present.

4. Generate or patch `init.sh`.
   - Start from `templates/init.sh` if no project-local convention exists.
   - Tailor commands and health URLs to the repository scan.
   - Avoid global machine paths.
   - Make the script executable.

5. Verify.
   - Run `bash -n init.sh`.
   - Run a fast non-mutating scan, usually `./init.sh --check-only --skip-install`.
   - If services can safely start, run `./init.sh --skip-install` and verify the reported URLs.

## Script Design Rules

- Safe env loading is mandatory. Do not `source .env` directly because unquoted special characters in secrets can execute as shell syntax.
- Use the repository's existing install and start commands before inventing new ones.
- Do not run destructive database operations, migrations, resets, seeders, or deployment commands unless the user explicitly asks.
- Do not install new dependencies just to make the init script smarter.
- Do not fail merely because optional services are absent; separate required checks from warnings.
- If database connectivity cannot be checked safely, validate configuration presence and explain the limitation.
- If multiple services are needed, start each with a clear log file and PID file.
- Keep output concise: `[ok]`, `[warn]`, `[fail]`, next action.

## Expected Deliverables

- `init.sh` at the repository root, executable.
- A short summary of detected stack, inferred commands, health checks, and any assumptions.
- Verification evidence: syntax check plus at least one dry run or check-only run.

## Resources

- Use [templates/init.sh](templates/init.sh) as a generic starting point.
