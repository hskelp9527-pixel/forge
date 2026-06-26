# Jason Deep PRD Module

Use this module for product-level thinking before implementation.

## Trigger

Use when the user asks for:

- 深度 PRD / 完整 PRD
- 产品方案
- 从 0 到 1
- 新产品 / 新业务线 / 新大模块
- 竞品分析 / 用户画像 / 商业化
- 前端视角 / 后端视角 / 移动优先 / 开源友好 product planning

Do not use when the task is already an executable development package. Use `forge-task-plan` instead.

## Product PRD Structure

Generate these chapters when the work truly needs a full PRD. Scale depth by importance; do not inflate obvious sections.

1. Product overview
   - one-sentence positioning
   - meaningful competitor differences
   - three user personas
   - feasibility boundaries
2. Layout and navigation
   - ASCII layout with real content
   - hierarchy and navigation logic
3. Core modules
   - UI ASCII with real content and states
   - normal flow and at least two failure paths
   - state list
   - dependencies and data flow
   - one to three real open decisions, or `无`
4. Differentiated features
   - why competitors structurally lack it
   - how this product implements it
   - end-to-end flow
   - risk and fallback
5. Data model
   - annotated JSON with `version`
   - every field commented
   - required/default fields marked
   - nesting depth no more than four
6. Technical architecture
   - ASCII layered architecture
   - dependency table with reason and package size if known
   - largest architecture risk and mitigation
7. Interaction details
   - non-obvious shortcuts
   - context menus when relevant
   - empty/error/loading states
8. Export and output system
   - formats
   - export package tree
   - batch flow when relevant
9. Development priorities
   - exactly P0/P1/P2/P3
   - prioritize by user behavior impact, not implementation difficulty
10. Performance metrics
   - specific numbers only
   - include measurement method and degradation threshold
11. Developer handoff
   - implementation order
   - three rework-prone decisions
   - strict vs flexible sections
   - known unknowns

## Rules

- Make product decisions; do not defer decisions that can be made from constraints.
- Distinguish product constraints from implementation details.
- If unclear, write `此处未解决: <specific issue>`.
- Use real content in ASCII diagrams.
- Do not claim platform/browser capabilities that cannot be delivered.
- Do not output a task package here. This skill writes the deep product PRD only.

## What To Promote Into Forge Task Plan

After approval, carry only these into `forge-task-plan`:

- scope and non-scope
- feasibility boundaries
- P0/P1/P2/P3 priorities
- accepted module list
- known unknowns
- performance targets
- developer handoff constraints

Do not copy the whole deep PRD into an implementation task package.
