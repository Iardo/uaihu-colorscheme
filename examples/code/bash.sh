#!/usr/bin/env bash
# comment
set -euo pipefail

readonly MAX_COUNT=10
name="World"
declare -a items=("a" "b" "c")
declare -A map=([key]="value")

greet() {
  local target="${1:-$name}"
  echo "Hello, ${target}! Items: ${#items[@]} ${items[0]} $(date +%Y)"
}

if [[ -f "$HOME/.bashrc" && "$name" == W* ]]; then
  greet "$name"
elif [ "$MAX_COUNT" -gt 5 ] || ! command -v git &>/dev/null; then
  echo 'single quoted $not_expanded'
else
  exit 1
fi

for i in {1..3}; do
  echo "$i" | grep -E '^[0-9]+$' >> output.log 2>&1
done

while read -r line; do
  case "$line" in
    start) echo "starting" ;;
    stop|halt) echo "stopping" ;;
    *) echo "unknown" ;;
  esac
done < <(cat <<EOF
start
stop
EOF
)

result=$(( MAX_COUNT * 2 + 1 ))
cat <<'RAW'
raw heredoc $not_expanded
RAW
trap 'echo "bye"' EXIT
