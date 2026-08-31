#!/usr/bin/env bash
set -euo pipefail

failures=()
while IFS= read -r path; do
  case "$path" in
    .env.example) ;;
    .env|.env.*|config.yaml|feeds.yaml|data/*|deploy.sh|docs/private/*|docs/archive/*|docs/tasks/*|docs/production/*|.superpowers/*|.github/private/*|*.pem|*.key|*.sqlite|*.db|*.log)
      failures+=("forbidden private or runtime file: $path") ;;
  esac
done < <(git ls-files)

text_files=$(git ls-files '*.py' '*.md' '*.yml' '*.yaml' '*.json' '*.sh' '*.toml' '*.ini' '*.txt' \
  | grep -v -E '^(scripts/check-public-boundary\.sh|tests/test_deploy_build_config\.py)$' || true)
patterns=(
  '-----BEGIN .*PRIVATE KEY-----'
  'gh[pousr]_[A-Za-z0-9_]{20,}'
  'github_pat_[A-Za-z0-9_]{20,}'
  'sk(-proj)?-[A-Za-z0-9_-]{20,}'
  'xox[baprs]-[A-Za-z0-9-]{20,}'
  'https?://[^[:space:]@/]+:[^[:space:]@/]+@'
  'postgres(ql)?://[^[:space:]@/]+:[^[:space:]@/]+@'
  '/home/ubuntu'
  '/Users/lanser'
)
for pattern in "${patterns[@]}"; do
  if [ -n "$text_files" ] && printf '%s\n' "$text_files" | xargs -r rg -n -I -e "$pattern" -- 2>/dev/null; then
    failures+=("tracked text matches restricted public pattern")
  fi
done

if ((${#failures[@]})); then
  printf '%s\n' 'public boundary check failed:'
  printf ' - %s\n' "${failures[@]}"
  exit 1
fi
echo 'public boundary check passed'
