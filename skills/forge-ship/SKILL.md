---
name: forge-ship
description: Generic Git shipping workflow for Rhy/Jimm projects. Use when the user asks to push, upload, sync, ship, publish, open PR, code review, merge to a base branch, or deploy. Enforces repo scan first, first-use repo and upload-branch confirmation, scoped commit, explicit push refspec, code review and PR, and merge to the base branch only after approval.
---

# Forge Ship

Use this skill when shipping code to a remote repository.

Load the module:

`references/forge-ship.md`

Current standard:

1. commit only scoped files
2. first use asks for repository, remote, upload branch, and upload scope
3. push with an explicit refspec to the user-confirmed upload branch
4. run code review
5. open or update PR into the confirmed base branch
6. merge to the base branch only after explicit approval

Do not push directly to the base branch.
