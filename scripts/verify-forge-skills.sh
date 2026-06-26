#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$ROOT_DIR/skills"
JASON_SKILLS_DIR="$ROOT_DIR/jason-skills"
EXTERNAL_SOURCES_DIR="$ROOT_DIR/external-skill-sources"

fail() {
  printf '[fail] %s\n' "$1" >&2
  exit 1
}

for skill in forge-init forge-task-plan forge-startup forge-deploy-server forge-talk forge-ship; do
  file="$SKILLS_DIR/$skill/SKILL.md"
  test -f "$file" || fail "missing $file"
  grep -q "^name: $skill$" "$file" || fail "bad or missing name for $skill"
  grep -q "^description: " "$file" || fail "missing description for $skill"
done

for skill in jason-copy-brief jason-ai-flow-review jason-repo-activity-review jason-deep-prd; do
  file="$JASON_SKILLS_DIR/$skill/SKILL.md"
  test -f "$file" || fail "missing $file"
  grep -q "^name: $skill$" "$file" || fail "bad or missing name for $skill"
  grep -q "^description: " "$file" || fail "missing description for $skill"
done

test -f "$SKILLS_DIR/RESOLVER.md" || fail "missing skills/RESOLVER.md"
test -f "$SKILLS_DIR/README.md" || fail "missing skills/README.md"
test -f "$JASON_SKILLS_DIR/README.md" || fail "missing jason-skills/README.md"
test -f "$EXTERNAL_SOURCES_DIR/README.md" || fail "missing external-skill-sources/README.md"
test -f "$EXTERNAL_SOURCES_DIR/sources.json" || fail "missing external-skill-sources/sources.json"
test -f "$SKILLS_DIR/forge-task-plan/references/workflow.md" || fail "missing forge-task-plan references"
test -f "$SKILLS_DIR/forge-startup/templates/init.sh" || fail "missing forge-startup template"
test -f "$SKILLS_DIR/forge-deploy-server/references/forge-deploy-server.md" || fail "missing forge-deploy-server reference"
test -f "$SKILLS_DIR/forge-talk/references/talk-template.md" || fail "missing forge-talk template"

for ref in forge-startup forge-deploy-server forge-ship; do
  test -f "$SKILLS_DIR/$ref/references/$ref.md" || fail "missing $ref/references/$ref.md"
done

test -f "$JASON_SKILLS_DIR/jason-deep-prd/references/jason-deep-prd.md" || fail "missing jason-deep-prd reference"
test -f "$JASON_SKILLS_DIR/jason-ai-flow-review/references/jason-ai-flow-review.md" || fail "missing jason-ai-flow-review reference"

python3 -m json.tool "$EXTERNAL_SOURCES_DIR/sources.json" >/dev/null || fail "external sources json is invalid"

PACK_DIR_NAME="forge-system""-pack"
test ! -d "$SKILLS_DIR/$PACK_DIR_NAME" || fail "visible $PACK_DIR_NAME directory must not exist"
ROUTER_DIR_NAME="forge-system"
test ! -d "$SKILLS_DIR/$ROUTER_DIR_NAME" || fail "visible $ROUTER_DIR_NAME skill directory must not exist"

legacy_pattern="$(
  printf '%s|' "rhy-project""-system" \
    "project-init""-doc-rules" \
    "task-intake""-prd-plan" \
    "project-startup""-check" \
    "ai-product""-workflow-intake" \
    "project-ship""-pr" \
    "forge-system""-pack" \
    "chinab2c-startup""-check" \
    "jason-WebUi""Chinab2c" \
    "jason""-push"
)"
legacy_pattern="${legacy_pattern%|}"

if grep -R -nE "$legacy_pattern" "$SKILLS_DIR" "$JASON_SKILLS_DIR" "$ROOT_DIR/AGENTS.md" --exclude='verify-forge-skills.sh' >/tmp/forge-skills-verify-grep 2>/dev/null; then
  cat /tmp/forge-skills-verify-grep >&2
  fail "legacy names or visible pack references found"
fi

if grep -R -nE 'name: forge-(copy|ai-flow|github-check|deep-prd|talk)|Use \$forge-(copy|ai-flow|github-check|deep-prd|talk)' "$JASON_SKILLS_DIR" >/tmp/forge-skills-verify-grep 2>/dev/null; then
  cat /tmp/forge-skills-verify-grep >&2
  fail "non-core jason skills still expose forge names"
fi

printf '[ok] forge core, jason skills, and external sources verified\n'
