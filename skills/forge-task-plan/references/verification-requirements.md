# Verification Requirements

## 1. TDD Requirement

Write execution plans so they require TDD by default.

TDD here means:

1. define the success condition first
2. create a failing check first
3. implement the smallest change that should make it pass
4. rerun the checks until they pass

If there is no existing test framework for that path, require the closest executable failing check:

- script
- API reproduction
- page flow reproduction
- smoke command

Do not allow “code first, test later” plans to claim TDD.

## 2. Three Validation Layers

Unless the environment truly blocks it, require all three:

- headful validation
  - verify the real visible user flow in a browser or UI
- headless validation
  - verify the same or adjacent critical flow with automation or scriptable checks
- smoke validation
  - verify the smallest end-to-end happy path still works

If one layer cannot be done, the output must state:

- which layer was blocked
- why it was blocked
- what risk remains
- which other layers were completed

## 3. Human-Readable Success Proof

Every execution-oriented output should include a success-proof section that a non-programmer can understand.

Use this structure:

### 目标
- what problem was supposed to be fixed

### 现在用户能做什么
- describe the new successful behavior in plain language

### 我是怎么验证的
- headful
- headless
- smoke

### 成功证据
- what exact visible outcomes prove the change worked

### 剩余风险
- what is still unverified or environment-limited

## 4. User-Path Evidence Requirement

For task packages that include `feature_list.json`, every feature marked `passes: true` must have evidence from a user-path test.

Acceptable evidence includes:

- browser screenshot for headful UI validation
- browser automation log for headless validation
- API request / response log for backend-only flows
- command output from a targeted smoke script
- test runner output for the specific scenario

The evidence path should be recorded in both:

- the feature item's `evidence` array in `feature_list.json`
- the current round section in `progress.md`

If evidence cannot be captured, leave `passes: false` and explain the blocker, risk, and next step in `progress.md`.

## 5. Round-Close Verification

Before ending a development execution round, verify and record:

1. which user-path test was run
2. where its evidence is saved
3. which `feature_list.json` items changed
4. which commit contains the round
5. whether `git status` is clean
6. whether any pre-existing or unrelated dirty files remained untouched

If any item is blocked, the round may stop only if the blocker and dirty state are explicitly documented in `progress.md`.

## 6. Handoff Validation Contract

For a package that another conversation or agent may execute, validation requirements must be written before execution starts. Name:

- the pre-change failing check or reproduction, when the task is a bug fix
- the user-path test that can move each `feature_list.json` item from `passes: false` to `passes: true`
- the exact commands, browser paths, API calls, provider paths, or manual checks required
- the evidence file location under `evidence/`
- the validation layer that is allowed to be skipped only with a documented blocker
- the old package or old doc whose validation claims are still trusted, if any

A receiving agent must not mark success from memory, from an old package, or from a subagent summary. It must either rerun the required validation or record why rerun is blocked and keep the affected feature at `passes: false`.

## 7. Minimum Questions the Output Must Answer

For TDD + validation claims to be credible, the output must answer:

1. what was the failing check first?
2. how did it fail before the fix?
3. how did it pass after the fix?
4. what user-visible result proves the benefit?
5. which user-path evidence proves each `passes: true` feature?
6. can the next agent continue without asking the user?
7. what old package relationship, execution order, forbidden actions, validation requirements, and dirty worktree boundaries must the next agent follow?
