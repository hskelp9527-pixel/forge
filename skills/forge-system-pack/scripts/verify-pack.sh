#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
PACK_DIR="$ROOT_DIR/skills/forge-system-pack"

fail() {
  printf '[fail] %s\n' "$1" >&2
  exit 1
}

test -f "$PACK_DIR/SKILL.md" || fail "missing forge-system SKILL.md"
test -f "$PACK_DIR/RESOLVER.md" || fail "missing RESOLVER.md"

for skill in forge-init forge-task-plan forge-deep-prd forge-startup forge-ai-flow forge-ship; do
  file="$PACK_DIR/capabilities/$skill/SKILL.md"
  test -f "$file" || fail "missing $file"
  grep -q "^name: $skill$" "$file" || fail "bad or missing name for $skill"
  grep -q "^description: " "$file" || fail "missing description for $skill"
done

for ref in forge-init forge-task-plan forge-deep-prd forge-startup forge-ai-flow forge-ship; do
  test -f "$PACK_DIR/references/$ref.md" || fail "missing references/$ref.md"
done

legacy_pattern="$(
  printf '%s|' "rhy-project""-system" \
    "project-init""-doc-rules" \
    "task-intake""-prd-plan" \
    "project-startup""-check" \
    "ai-product""-workflow-intake" \
    "project-ship""-pr" \
    "/Users/jimm/.codex/""skills" \
    "chinab2c-startup""-check" \
    "jason-WebUi""Chinab2c" \
    "jason""-push"
)"
legacy_pattern="${legacy_pattern%|}"

if grep -R -nE "$legacy_pattern" "$PACK_DIR" --exclude='verify-pack.sh' >/tmp/forge-pack-verify-grep 2>/dev/null; then
  cat /tmp/forge-pack-verify-grep >&2
  fail "legacy names or local absolute paths found"
fi

printf '[ok] forge pack verified\n'
