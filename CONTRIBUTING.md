# Contributing to Forge

Contributions should make an existing workflow clearer, safer, or easier to verify.

## Before opening a pull request

1. Decide whether the change belongs in `skills/`, `jason-skills/`, or the target project's own documentation.
2. Keep each `SKILL.md` focused on one user job and move detailed procedures into local `references/` only when needed.
3. Do not add credentials, `.env` files, machine-specific paths, copied third-party skill source, or private repository content.
4. Preserve read-only and explicit-approval boundaries in deploy and Git workflows.
5. Run:

```bash
bash scripts/verify-forge-skills.sh
python3 -m json.tool docs/catalog.json >/dev/null
```

If a change affects a skill's user-facing capability, input, output, or limit, update `docs/catalog.json` and regenerate `docs/index.html` with [SkillShowcase](https://github.com/hskelp9527-pixel/SkillShowcase).

## Pull request notes

Explain the user problem, changed skill boundary, verification performed, and any behavior intentionally left unchanged. Keep unrelated formatting or refactors out of the pull request.
