# Rhy ChinaB2C Workflow Pack

This pack groups Jason/Rhy's product-development and knowledge workflows.

## Skills

- `rhy-ai-dev-command-center`: demand clarification, project scanning, solution restatement, BDD acceptance criteria, and multi-agent development discipline.
- `rhy-debug-log-loop`: persistent issue/change logs for debugging, repeated-error prevention, and verification loops.
- `rhy-second-brain-wiki`: query or maintain the second-brain knowledge base and recurring workflow memory.
- `jason-WebUiChinab2c`: ChinaB2C web UI workbench design rules for AI tool pages and result-heavy workflows.

## Suggested Order

1. Use `rhy-ai-dev-command-center` before changing product code when the user expects planning before implementation.
2. Use `rhy-debug-log-loop` when errors repeat or debugging needs durable logs.
3. Use `jason-WebUiChinab2c` for ChinaB2C UI workbench pages.
4. Use `rhy-second-brain-wiki` when previous decisions, second-brain records, or knowledge capture matter.

## Install

Copy each directory under `skills/` into your Codex skills directory:

```bash
cp -R workflow-packs/rhy-chinab2c/skills/* ~/.codex/skills/
```

Then restart or refresh Codex so the skills list is reloaded.
