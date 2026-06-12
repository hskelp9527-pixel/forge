# Forge Ship Module

Use this module for shipping code to a remote repository.

## Value Assessment

This module is valuable and generic. It defines the user's current standard:

1. ask for repository, remote, upload branch, and upload scope on first use
2. remember the confirmed repository and upload branch in local Forge state
3. confirm upload scope before staging
4. push scoped work with an explicit refspec
5. run code review
6. open or update PR into the confirmed base branch
7. merge to the base branch only after review and explicit approval

## Local State

`forge-ship` is a generic skill. Do not hardcode a project path, remote URL, or upload branch in this skill.

Use local machine state to remember first-use answers:

```text
~/.forge/ship-repos.json
```

Suggested shape:

```json
{
  "version": 1,
  "defaultRepo": "/path/to/repo",
  "repos": {
    "/path/to/repo": {
      "remote": "origin",
      "remoteUrl": "https://github.com/user/repo.git",
      "uploadBranch": "user-confirmed-branch",
      "baseBranch": "main",
      "commitLanguage": "zh",
      "excludeByDefault": [
        "docs/tasks/",
        "docs/开发任务/",
        "skills/"
      ],
      "prePushChecks": [
        "scope-confirmation",
        "sensitive-file-scan",
        "explicit-refspec"
      ],
      "lastConfirmedAt": "YYYY-MM-DD"
    }
  }
}
```

Do not write machine-specific paths back into this skill or into the Forge repository. Project-specific delivery rules belong in the target repo's `AGENTS.md`.

## Non-Negotiables

- Never push directly to the base branch, especially `main`.
- Do not assume the upload branch name. Ask the user on first use and remember it for that repository.
- Always push with an explicit refspec:

```bash
git push <remote> HEAD:<user-confirmed-upload-branch>
```

- Do not use vague `git push`.
- Do not mix unrelated dirty work into the commit.
- Do not force push unless the user explicitly approves and the risk is explained.
- Do not merge to the base branch without code review and explicit approval.
- Commit intent defaults to concise Chinese unless the target repo has a stronger local rule or the user explicitly asks otherwise.
- Confirm upload scope before staging.
- Run a sensitive-file scan before committing or pushing.
- Do not include `docs/tasks/`, `docs/开发任务/`, or `skills/` by default. They can be uploaded only when the user's request explicitly targets task packages, development plans, or skill changes, and the reason is stated in the upload scope.

## First-Use Setup

On first use for a machine or repository:

1. Confirm the repository path.
2. Confirm the remote name and remote URL.
3. Confirm the base branch, usually `main` unless project rules say otherwise.
4. Ask the user what upload branch name to use. Do not default to a historical branch name.
5. Ask what content should be uploaded in this first shipment.
6. Write confirmed answers to `~/.forge/ship-repos.json`.

Ask in one compact block:

```text
首次启用 forge-ship，请确认：
- 仓库：<repo path>
- remote：<remote name> -> <remote url>
- base 分支：<base branch>
- 上传分支名：请指定
- 本次上传范围：请确认
```

If `~/.forge/ship-repos.json` exists and contains the current repo, do not ask for repository or branch again unless the user asks to change them, the remote URL changed, or the stored branch no longer exists and that matters for the current push.

## Preflight

Run from repo root:

```bash
git status --short --branch
git branch --show-current
git remote --verbose
git branch --all --verbose --no-abbrev
test -f ~/.forge/ship-repos.json && cat ~/.forge/ship-repos.json || true
```

Then:

- identify the exact files for this task
- leave unrelated dirty files unstaged
- fetch when freshness matters: `git fetch origin --prune`
- check whether the configured upload branch already exists on the configured remote
- compare current repo path and remote URL against `~/.forge/ship-repos.json`

## Upload Scope Confirmation

Before staging, classify changed files into three groups:

```text
可上传：
- files that are safe and directly requested

建议上传：
- files that are likely needed for this request; explain why

不建议上传：
- unrelated files
- secrets or local config
- generated output unless explicitly required
- docs/tasks/
- docs/开发任务/
- skills/
```

`docs/tasks/`, `docs/开发任务/`, and `skills/` default to `不建议上传` only because they often contain planning artifacts or reusable workflow changes. If the user's request explicitly asks to ship a task package, development plan, or skill update, move the relevant files to `建议上传` and state the reason.

Ask for confirmation before `git add`:

```text
是否按“建议上传”清单提交并推送到 <remote>/<upload-branch>？
```

If the user already named exact files in the current request, use those as the default upload scope, still show the classification, and still run the sensitive-file scan.

## Sensitive-File Scan

Before commit or push, scan staged and candidate files for obvious sensitive content:

```bash
git diff --cached --name-only
git diff --cached --check
git diff --cached --name-only | grep -E '(^|/)(\\.env|\\.env\\..*|.*\\.pem|.*\\.key|id_rsa|id_ed25519|credentials|secrets?)$' || true
git diff --cached | grep -Ei '(api[_-]?key|secret|token|password|passwd|AKIA[0-9A-Z]{16}|BEGIN (RSA|OPENSSH|PRIVATE) KEY)' || true
```

If the scan finds likely secrets, stop and ask. Do not commit by editing the secret out unless the user asks for that cleanup.

## Validation

Run the validation that matches the changed surface:

- docs-only: path and link checks, JSON/YAML parsing
- backend: tests, typecheck, targeted API smoke
- frontend: build/typecheck and browser smoke
- deployment-sensitive: production or staging check after merge

Do not push if validation fails unless the user asks for WIP sync.

## Commit

Stage exact files only:

```bash
git add <exact-files>
git diff --cached --name-only
git commit -m "简短中文提交意图"
```

Commit intent defaults to concise Chinese:

```bash
git commit -m "更新 Forge 交付规则"
```

If the target repo's `AGENTS.md`, `CLAUDE.md`, contribution guide, or explicit user instruction requires English, follow the stronger local rule.

## Push To Upload Branch

```bash
git push <remote> HEAD:<user-confirmed-upload-branch>
git ls-remote <remote> refs/heads/<user-confirmed-upload-branch>
```

Report the pushed commit hash.

## Code Review And PR

Prefer GitHub CLI if available:

```bash
gh pr create --base <base-branch> --head <user-confirmed-upload-branch> --title "<title>" --body "<body>"
gh pr checks
```

If a PR already exists, update it rather than creating duplicates.

Run a code-review pass before asking to merge. Findings first, then summary.

## Merge To Main

Only after explicit approval:

```bash
git fetch origin --prune
git checkout <base-branch>
git pull --ff-only <remote> <base-branch>
git merge --no-ff <remote>/<user-confirmed-upload-branch>
git push <remote> <base-branch>
```

If the repo requires GitHub PR merge instead, use the repo's policy.

Stop on conflicts. Do not force push.

## Final Report

Include:

- commit hash
- remote upload branch hash
- PR link or PR status
- code review status
- whether the base branch was merged
- deployment/check status when relevant
- unrelated dirty files left untouched

## Standalone Skill

For direct invocation use:

`skills/forge-ship/SKILL.md`
