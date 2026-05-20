#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

ENV_FILES="${ENV_FILES:-.env .env.local config/.env}"
LOG_DIR="${LOG_DIR:-output/init}"
CHECK_ONLY=0
SKIP_INSTALL="${SKIP_INSTALL:-0}"
SKIP_START="${SKIP_START:-0}"
OPEN_BROWSER="${OPEN_BROWSER:-0}"
HEALTH_RETRIES="${HEALTH_RETRIES:-}"
FAILURES=0

INSTALL_COMMAND="${INSTALL_COMMAND:-}"
START_COMMAND="${START_COMMAND:-}"
HEALTH_URLS="${HEALTH_URLS:-}"
KEY_URLS="${KEY_URLS:-}"

for arg in "$@"; do
  case "$arg" in
    --check-only) CHECK_ONLY=1; SKIP_START=1 ;;
    --skip-install) SKIP_INSTALL=1 ;;
    --skip-start) SKIP_START=1 ;;
    --open) OPEN_BROWSER=1 ;;
    *)
      echo "Usage: ./init.sh [--check-only] [--skip-install] [--skip-start] [--open]" >&2
      exit 2
      ;;
  esac
done

if [[ -z "$HEALTH_RETRIES" ]]; then
  if [[ "$CHECK_ONLY" == "1" || "$SKIP_START" == "1" ]]; then
    HEALTH_RETRIES=3
  else
    HEALTH_RETRIES=30
  fi
fi

section() { printf '\n== %s ==\n' "$1"; }
ok() { printf '  [ok] %s\n' "$1"; }
warn() { printf '  [warn] %s\n' "$1"; }
info() { printf '  [info] %s\n' "$1"; }
fail() { printf '  [fail] %s\n' "$1"; FAILURES=$((FAILURES + 1)); }

trim() {
  local value="$1"
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"
  printf '%s' "$value"
}

load_env_file() {
  local file="$1" line key value first_char last_char
  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    [[ "$line" =~ ^[[:space:]]*$ || "$line" =~ ^[[:space:]]*# ]] && continue
    line="$(trim "$line")"
    [[ "$line" == export\ * ]] && line="${line#export }"
    [[ "$line" == *"="* ]] || continue
    key="$(trim "${line%%=*}")"
    value="$(trim "${line#*=}")"
    first_char="${value:0:1}"
    last_char="${value: -1}"
    if [[ ${#value} -ge 2 && (( "$first_char" == "\"" && "$last_char" == "\"" ) || ( "$first_char" == "'" && "$last_char" == "'" )) ]]; then
      value="${value:1:${#value}-2}"
    fi
    if [[ "$key" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
      export "$key=$value"
    else
      warn "Skipping invalid env key: ${key}"
    fi
  done <"$file"
}

load_env() {
  section "Environment"
  local loaded=0 file
  for file in $ENV_FILES; do
    if [[ -f "$file" ]]; then
      load_env_file "$file"
      ok "Loaded $file"
      loaded=1
    fi
  done
  [[ "$loaded" == "1" ]] || warn "No env file loaded"
}

detect_install_command() {
  [[ -n "$INSTALL_COMMAND" ]] && return
  if [[ -f pnpm-lock.yaml ]]; then INSTALL_COMMAND="pnpm install --prefer-offline"; return; fi
  if [[ -f package-lock.json ]]; then INSTALL_COMMAND="npm install"; return; fi
  if [[ -f yarn.lock ]]; then INSTALL_COMMAND="yarn install"; return; fi
  if [[ -f bun.lockb ]]; then INSTALL_COMMAND="bun install"; return; fi
  if [[ -f uv.lock || -f pyproject.toml ]]; then INSTALL_COMMAND="uv sync"; return; fi
  if [[ -f requirements.txt ]]; then INSTALL_COMMAND="python3 -m pip install -r requirements.txt"; return; fi
  if [[ -f go.mod ]]; then INSTALL_COMMAND="go mod download"; return; fi
  if [[ -f Cargo.toml ]]; then INSTALL_COMMAND="cargo fetch"; return; fi
}

detect_start_command() {
  [[ -n "$START_COMMAND" ]] && return
  if [[ -f package.json ]] && command -v node >/dev/null 2>&1; then
    local script
    script="$(node -e "const p=require('./package.json'); const s=p.scripts||{}; console.log(s.dev?'dev':s.start?'start':s.server?'server':'')" 2>/dev/null || true)"
    if [[ -n "$script" ]]; then
      if [[ -f pnpm-lock.yaml ]]; then START_COMMAND="pnpm $script"; return; fi
      if [[ -f yarn.lock ]]; then START_COMMAND="yarn $script"; return; fi
      if [[ -f bun.lockb ]]; then START_COMMAND="bun run $script"; return; fi
      START_COMMAND="npm run $script"; return
    fi
  fi
  if [[ -f docker-compose.yml || -f compose.yml ]]; then START_COMMAND="docker compose up"; return; fi
  if [[ -f Makefile ]]; then START_COMMAND="make dev"; return; fi
}

check_tools() {
  section "Tools"
  [[ -f package.json ]] && command -v node >/dev/null 2>&1 && ok "node $(node --version)"
  [[ -f package.json ]] && command -v npm >/dev/null 2>&1 && ok "npm $(npm --version)"
  [[ -f pnpm-lock.yaml ]] && command -v pnpm >/dev/null 2>&1 && ok "pnpm $(pnpm --version)"
  [[ -f yarn.lock ]] && command -v yarn >/dev/null 2>&1 && ok "yarn $(yarn --version)"
  [[ -f bun.lockb ]] && command -v bun >/dev/null 2>&1 && ok "bun $(bun --version)"
  [[ -f pyproject.toml || -f requirements.txt ]] && command -v python3 >/dev/null 2>&1 && ok "python3 $(python3 --version)"
}

install_deps() {
  section "Dependencies"
  detect_install_command
  if [[ -z "$INSTALL_COMMAND" ]]; then warn "No install command detected"; return; fi
  if [[ "$CHECK_ONLY" == "1" || "$SKIP_INSTALL" == "1" ]]; then warn "Skipped: $INSTALL_COMMAND"; return; fi
  info "Running: $INSTALL_COMMAND"
  eval "$INSTALL_COMMAND"
  ok "Dependencies ready"
}

check_env_requirements() {
  section "Config"
  local has_db=0
  if [[ -n "${DATABASE_URL:-${POSTGRES_URL:-${PG_CONNECTION_STRING:-}}}" ]]; then has_db=1; fi
  if [[ -n "${PGHOST:-}" && -n "${PGUSER:-}" && -n "${PGDATABASE:-}" ]]; then has_db=1; fi
  if [[ "$has_db" == "1" ]]; then ok "Database config present"; else warn "No common database config detected"; fi
}

http_ok() {
  local url="$1"
  curl -fsS --max-time 5 "$url" >/dev/null 2>&1
}

wait_for_url() {
  local url="$1" label="$2"
  for _ in $(seq 1 "$HEALTH_RETRIES"); do
    if http_ok "$url"; then ok "$label: $url"; return; fi
    sleep 1
  done
  fail "$label timeout: $url"
}

start_services() {
  section "Services"
  detect_start_command
  if [[ -z "$START_COMMAND" ]]; then warn "No start command detected"; return; fi
  if [[ "$SKIP_START" == "1" ]]; then warn "Skipped: $START_COMMAND"; return; fi
  mkdir -p "$LOG_DIR"
  local log_file="$LOG_DIR/service.log"
  info "Starting: $START_COMMAND"
  nohup bash -lc "$START_COMMAND" >"$log_file" 2>&1 &
  echo "$!" >"$LOG_DIR/service.pid"
  ok "Service starting pid=$! log=$log_file"
}

health_checks() {
  section "Health"
  if [[ -z "$HEALTH_URLS" ]]; then warn "Set HEALTH_URLS to verify endpoints"; return; fi
  local url
  for url in $HEALTH_URLS; do
    wait_for_url "$url" "Health check"
  done
}

key_checks() {
  section "Key URLs"
  if [[ -z "$KEY_URLS" ]]; then warn "Set KEY_URLS to verify pages or APIs"; return; fi
  local url first_url=""
  for url in $KEY_URLS; do
    [[ -z "$first_url" ]] && first_url="$url"
    wait_for_url "$url" "Key check"
  done
  if [[ "$OPEN_BROWSER" == "1" && -n "$first_url" && "$(uname -s)" == "Darwin" ]]; then
    open "$first_url"
  fi
}

main() {
  section "Startup Init Scan"
  ok "Project: $ROOT_DIR"
  load_env
  check_tools
  install_deps
  check_env_requirements
  start_services
  health_checks
  key_checks

  section "Result"
  if [[ "$FAILURES" -gt 0 ]]; then
    printf '  [fail] %s checks failed\n' "$FAILURES"
    exit 1
  fi
  ok "Startup scan complete"
}

main
