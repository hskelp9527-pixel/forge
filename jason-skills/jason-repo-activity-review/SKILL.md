---
name: jason-repo-activity-review
description: Personal read-only GitHub repo and branch activity checker for new-project onboarding and multi-person maintenance. Use when you need to inspect recent commits, compare the current branch or a specified branch, confirm local versus remote state, or quickly learn what others changed before touching code.
---

# Jason Repo Activity Review

Use this skill to inspect Git activity without changing anything.

1. Resolve the repo root and current branch.
2. Ask which branch to inspect if the user did not name one.
3. Default to the current branch.
4. Ask how many days to inspect if the user did not confirm the time window.
5. Default to the last 1 day.
6. Confirm the GitHub remote URL on first use. If it is missing or ambiguous, ask the user for the repository URL before continuing.
7. Fetch the selected branch and compare local versus remote state.
8. Report recent commits, authors, touched files, merge commits, and ahead/behind drift.

## Guardrails

- Never stage, commit, push, or rewrite history.
- Treat the skill as read-only.
- Prefer the current branch unless the user asks for another branch.
- Highlight other authors and branch drift first.
- If the branch or remote cannot be resolved, ask before guessing.
