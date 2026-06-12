# Project Ship PR Module

Use this module for shipping code to a remote repository.

## Value Assessment

This module is valuable and generic. It defines the user's current standard:

1. create or update remote branch `jason`
2. push scoped work to `jason`
3. run code review
4. open or update PR into `main`
5. merge to `main` only after review and explicit approval

## Non-Negotiables

- Never push directly to remote `main` as the first sync.
- Always push with an explicit refspec:

```bash
git push origin HEAD:jason
```

- Do not use vague `git push`.
- Do not mix unrelated dirty work into the commit.
- Do not force push unless the user explicitly approves and the risk is explained.
- Do not merge to `main` without code review and explicit approval.

## Preflight

Run from repo root:

```bash
git status --short --branch
git branch --show-current
git remote --verbose
git branch --all --verbose --no-abbrev
```

Then:

- identify the exact files for this task
- leave unrelated dirty files unstaged
- fetch when freshness matters: `git fetch origin --prune`
- check whether `origin/jason` already exists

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
git commit -m "type: short intent"
```

Use English commit messages unless the repo has a stronger local rule.

## Push To Jason

```bash
git push origin HEAD:jason
git ls-remote origin refs/heads/jason
```

Report the pushed commit hash.

## Code Review And PR

Prefer GitHub CLI if available:

```bash
gh pr create --base main --head jason --title "<title>" --body "<body>"
gh pr checks
```

If a PR already exists, update it rather than creating duplicates.

Run a code-review pass before asking to merge. Findings first, then summary.

## Merge To Main

Only after explicit approval:

```bash
git fetch origin --prune
git checkout main
git pull --ff-only origin main
git merge --no-ff origin/jason
git push origin main
```

If the repo requires GitHub PR merge instead, use the repo's policy.

Stop on conflicts. Do not force push.

## Final Report

Include:

- commit hash
- remote `jason` hash
- PR link or PR status
- code review status
- whether `main` was merged
- deployment/check status when relevant
- unrelated dirty files left untouched

## Standalone Skill

For direct invocation use:

`skills/rhy-project-system-pack/capabilities/project-ship-pr/SKILL.md`
