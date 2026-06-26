---
name: forge-talk
description: Summarize the current context, task goal, task package state, and next-agent continuation brief. Use when the user asks to summarize current work, explain what remains, prepare another agent to take over, create a continuation prompt, or hand off a task package quickly.
---

# Forge Talk

Create a concise continuation brief for another agent. The brief must let the next agent understand the current situation, locate the task package, and start the next action without asking the user to restate context.

If you are unsure whether this is the right Forge skill, use `skills/RESOLVER.md` first.

## Boundary

Use this skill for a fast, conversational-to-executable context transfer:

- current context and goal
- task package or docs location
- what has already happened
- what remains to do
- constraints, risks, and user preferences that affect the next step
- a ready-to-send instruction for the next agent

Do not use this skill to create a full project PRD, implement code, or ship Git changes.

## Workflow

1. Read active project rules and any task package mentioned by the user.
2. Re-check current state when cheap and useful: `pwd`, git status, task docs, changed files, validation evidence, or open failures.
3. Separate confirmed facts from assumptions. Mark unknowns as `待确认`.
4. Compress the conversation into action-relevant context only.
5. Load `references/talk-template.md` for the output shape.
6. End with a copy-ready next-agent prompt.

## Output Rules

- Start with the conclusion: where the work stands and what the next agent should do first.
- Keep user goal, constraints, decisions, file anchors, and validation status explicit.
- Preserve task package names, `feature_list.json` status, `progress.md` state, commands, errors, and evidence paths when they matter.
- Do not claim work is complete without verification evidence.
- If the task package is stale or missing, say that directly and name the first recovery step.

## Quality Gate

Before finishing, confirm the brief answers:

1. What is the user trying to accomplish?
2. What context is already settled?
3. Where is the task package or source of truth?
4. What is complete, incomplete, blocked, or unverified?
5. What constraints must the next agent not violate?
6. What should the next agent do first?
7. How will the next agent know the next step passed?
