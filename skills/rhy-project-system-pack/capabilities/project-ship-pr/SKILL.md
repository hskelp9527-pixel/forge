---
name: project-ship-pr
description: Generic Git shipping workflow for Rhy/Jimm projects. Use when the user asks to push, upload, sync, ship, publish, open PR, code review, merge to main, or deploy. Enforces repo scan first, scoped commit, push to remote branch jason, code review and PR, then merge to main only after approval.
---

# Project Ship PR

Use this skill when shipping code to a remote repository.

Load the module:

`skills/rhy-project-system-pack/references/project-ship-pr.md`

Current standard:

1. commit only scoped files
2. push explicitly to remote branch `jason`
3. run code review
4. open or update PR into `main`
5. merge to `main` only after explicit approval

Use remote branch `jason` for the first remote sync.
