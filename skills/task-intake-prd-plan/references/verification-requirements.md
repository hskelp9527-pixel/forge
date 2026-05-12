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

## 4. Minimum Questions the Output Must Answer

For TDD + validation claims to be credible, the output must answer:

1. what was the failing check first?
2. how did it fail before the fix?
3. how did it pass after the fix?
4. what user-visible result proves the benefit?
