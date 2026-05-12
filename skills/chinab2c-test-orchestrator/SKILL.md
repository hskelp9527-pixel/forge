---
name: chinab2c-test-orchestrator
description: Coordinate testing for completed ChinaB2C project work when the user provides a test scope and needs recommended test types, a test branch, local service startup, subagent-based test execution, full-round issue collection, structured test reports, main-agent review, and repair suggestions. Use for unit, integration, system, acceptance, regression, smoke, UI, API, and mobile testing workflows in the ChinaB2C repository; trigger when the user asks to test a finished feature/module, choose tests, arrange subagents, or produce a test report.
---

# ChinaB2C Test Orchestrator

## Overview

Use this skill as a test coordinator for finished ChinaB2C work. First recommend the right test types from the user's stated scope; after the user selects one or more types, run one complete test round through a main agent plus focused subagents.

Do not fix defects during the test round unless the user explicitly changes the task from testing to repair. Finish the selected round, collect all findings, then report pass status or repair suggestions.

## Core Rules

- Start by reading the repository `AGENTS.md` and any relevant project docs before running commands.
- If the user only gives a scope, return the test type catalog, recommended selection, and success criteria; wait for their selection before starting execution.
- Normalize the duplicated original list item `5 集成测试` to `5 回归测试`; state this normalization once when presenting the catalog.
- When the user confirms selected test types, treat that as authorization to use this skill's subagent testing workflow.
- Create a test branch before execution. Prefer the repository's branch convention; for ChinaB2C use `chore/test-<scope-slug>-<yyyymmdd>` unless the user specifies another name.
- Check `git status` before branching. If there are uncommitted changes, summarize them and confirm whether the current worktree is the target under test. Never reset, stash, or discard user changes without explicit permission.
- Start the necessary local services from the repository's own commands. For ChinaB2C, prefer separate API and Vite processes with explicit ports when useful, and pass the exact URLs to subagents.
- Do not run destructive database operations. Do not delete data. Do not modify runtime configuration such as `ai_platforms`, `api_key`, `base_url`, enabled states, `config/.env`, deployment directories, or `server/uploads/` paths just to test.
- If a selected test would write data, upload files, call paid AI providers, or affect shared production-backed resources, explain the impact and ask for confirmation before that part of the test.
- Subagents must complete their assigned full pass and continue after finding defects. They report all issues at the end instead of stopping at the first failure.
- The main agent reviews subagent reports, removes duplicates, spot-checks important findings, and only then gives the user a final result.

## Test Type Catalog

Present this catalog when the user has not selected test types yet:

| # | Type | Main responsibility | Purpose |
|---|---|---|---|
| 1 | Unit testing | Pure functions, hooks, isolated component logic, small utilities | Catch low-level logic defects quickly and make failures easy to locate |
| 2 | Integration testing | Frontend-backend calls, module boundaries, shared services, data flow | Verify that separately working parts still work together |
| 3 | System testing | Complete business workflows across the application | Confirm the feature works as a whole in a realistic environment |
| 4 | Acceptance testing | User-stated requirements and business success criteria | Decide whether the feature is ready to accept from a product perspective |
| 5 | Regression testing | Existing critical paths around the changed area | Ensure the completed work did not break previous behavior |
| 6 | Smoke testing | Minimum viable happy paths and service health | Decide quickly whether deeper testing is worth continuing |
| 7 | UI testing | Layout, interaction states, empty/loading/error states, visual regressions | Catch usability, display, and interaction problems users directly feel |
| 8 | API testing | HTTP endpoints, request/response shape, validation, error handling | Verify backend contracts and integration assumptions |
| 9 | Mobile testing | Responsive layout, touch behavior, mobile viewport workflows | Confirm the feature remains usable on common phone sizes |

Recommendation heuristics:

- New or modified page: recommend `6,7,9`, plus `8` if it calls APIs.
- New or modified API: recommend `6,8`, plus `2` when the frontend depends on it.
- Cross-module workflow: recommend `2,3,6,8`.
- User-facing finished feature: recommend `3,4,6,7,9`, plus `8` when APIs are involved.
- Bug fix in an existing feature: recommend `5,6`, plus the test type that reproduces the original bug.
- Pure utility or calculation change: recommend `1`, plus `5` if existing behavior may be affected.
- In this repository, if no unit test framework exists for the target area, report that limitation; do not add a test framework during a test-only task.

## Intake Output

When the user provides a scope but has not chosen types, reply in Chinese with:

1. Restated scope.
2. Recommended test types and why.
3. The full test catalog or the relevant subset.
4. Success criteria for this round.
5. A prompt asking the user to choose numbers, for example `请选择测试类型，例如：6,7,8,9`。

Keep this step concise. Do not branch, start services, or spawn subagents yet.

## Execution Workflow

After the user selects test types:

1. Inspect context.
   - Read `AGENTS.md`, `package.json`, relevant docs, routes, API files, and target feature files.
   - Identify service commands, likely URLs, credentials or test data needs, and environment risks.

2. Prepare the branch and services.
   - Run `git status`.
   - Create the test branch after handling dirty-worktree concerns.
   - Start API and frontend services with explicit ports.
   - Verify service health with a lightweight HTTP check before assigning work.

3. Split the test lanes.
   - Use one subagent per independent lane when more than one lane is selected and the user's selection authorizes this workflow.
   - Prefer these lanes:
     - API lane: `8` and backend-facing parts of `2`.
     - UI desktop lane: `6`, `7`, and page-level parts of `3`.
     - Mobile lane: `9`.
     - Acceptance and regression lane: `4`, `5`, and business-critical old flows.
     - Unit lane: `1`; if no framework exists, document feasibility and inspect manually without adding tooling.
   - Do not duplicate the same lane across agents unless the scope is large enough to require parallel coverage.

4. Give each subagent a bounded task.
   - Include scope, selected test types, exact local URLs, branch name, relevant files/docs, allowed commands, and risk limits.
   - State that they are not alone in the codebase, must not revert others' work, and must not modify business code during testing.
   - Require a complete pass, issue collection after the full pass, and a structured report.

5. Supervise and review.
   - Keep services running until all required reports are received.
   - If a subagent is blocked by environment setup, fix the environment or record the block; do not let one block cancel unrelated test lanes.
   - After reports arrive, reproduce or spot-check P0/P1 findings and any surprising results.

6. Finalize.
   - Stop services started for the round if they are no longer needed.
   - Summarize results, coverage, evidence, issues, and repair suggestions.
   - Do not commit, push, or repair unless the user asks.

## Subagent Prompt Template

Use this structure when assigning a test lane:

```text
Use the ChinaB2C test workflow for this lane.

Scope: <feature/module/user flow>
Selected test types: <numbers and names>
Branch: <branch>
API URL: <url>
Frontend URL: <url>
Relevant files/docs: <paths>

Rules:
- You are not alone in the codebase. Do not revert or overwrite changes made by others.
- Do not modify business code; this is a test-only pass.
- Do not run destructive DB operations or change runtime configuration.
- Continue after defects. Complete the full assigned pass before reporting.
- Capture evidence with command output summaries, HTTP statuses, screenshots, viewport sizes, or reproduction notes as appropriate.

Deliver a report with: coverage, cases executed, pass/fail/block counts, issue list, evidence, risks, and suggested retests.
```

## Report Format

Require each subagent report to include:

```text
Test Lane:
Scope:
Environment:
Branch:
Commands/Tools:

Summary:
- Passed:
- Failed:
- Blocked:

Coverage:
- <covered area>

Cases:
| ID | Type | Scenario | Steps/Evidence | Expected | Actual | Result |

Issues:
| ID | Severity | Area | Symptom | Reproduction | User Impact | Evidence | Suggested Fix | Retest |

Gaps/Risks:
- <untested or uncertain area>
```

Severity definitions:

- `P0`: Blocks core workflow, data safety, login, or service availability.
- `P1`: Breaks an important user path or produces materially wrong output.
- `P2`: Noticeable defect with workaround or limited scope.
- `P3`: Minor visual, copy, or polish issue.

## Main Agent Final Response

The final response must be in Chinese and lead with the outcome:

- `本轮测试通过` when no material issues remain.
- `本轮测试发现问题` when issues exist.
- `本轮测试存在阻塞` when environment or missing prerequisites prevent meaningful coverage.

Then include:

1. Scope and selected test types.
2. Environment and branch.
3. Pass/fail/block counts.
4. High-signal issues only, sorted by severity.
5. Repair suggestions and retest plan when issues exist.
6. Coverage gaps or residual risk.

Keep final answers concise. Put detailed raw logs in the report only when the user asks for them.
