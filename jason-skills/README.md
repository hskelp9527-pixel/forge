# Jason Skills

Personal non-core skills that are useful in Jason's workflow but should not carry the Forge name.

These skills can still be installed and used globally. They are separated from `../skills` so Forge stays focused on the core project-to-delivery chain.

## Skill Map

| Skill | Former name | Use when |
| --- | --- | --- |
| `jason-copy-brief` | `forge-copy` | A source feature/module should be reused or migrated into a target module as a Copy Brief before coding. |
| `jason-ai-flow-review` | `forge-ai-flow` | AI generation/analysis needs stage boundaries, provider verification, history, export, or fallback rules. |
| `jason-repo-activity-review` | `forge-github-check` | Recent commits, branch drift, or handoff state need a read-only check. |
| `jason-deep-prd` | `forge-deep-prd` | A product, major module, business line, competitor analysis, or product model needs deep thinking. |

## Install For Codex

```bash
cp -R jason-skills/jason-* ~/.codex/skills/
```

## Install For Claude Code

```bash
mkdir -p ~/.claude/skills
cp -R jason-skills/jason-* ~/.claude/skills/
```
