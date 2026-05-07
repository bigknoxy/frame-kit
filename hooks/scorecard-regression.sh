#!/usr/bin/env bash
# PostToolUse hook on Write to .frame/scorecards/*.md.
# If new scorecard shows a regression vs prior, surface a /retro suggestion.
set -euo pipefail

input=$(cat)
path=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("tool_input",{}).get("file_path",""))' 2>/dev/null || echo "")

case "$path" in *.frame/scorecards/*.md) ;; *) exit 0 ;; esac
[[ ! -f "$path" ]] && exit 0

# Heuristic: if the new scorecard has any '❌' status row, alert.
if grep -q '❌' "$path"; then
  cat >&2 <<EOF
[frame-kit] Scorecard regression detected in $(basename "$path").
Run \`/retro <spec-id>\` to capture lesson. Pattern persists 3+ retros → /promote-learning.
EOF
fi
exit 0
