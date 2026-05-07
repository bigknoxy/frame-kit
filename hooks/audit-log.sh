#!/usr/bin/env bash
# PostToolUse hook → tamper-evident hash-chained audit log.
# Captures: timestamp, tool, target, prev-hash, this-hash. Append-only.
set -euo pipefail

input=$(cat)
ts=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
tool=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;print(json.load(sys.stdin).get("tool_name",""))' 2>/dev/null || echo "?")
target=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;d=json.load(sys.stdin);t=d.get("tool_input",{});print(t.get("file_path") or t.get("command","")[:120])' 2>/dev/null || echo "")
session=${CLAUDE_SESSION_ID:-unknown}

git_root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
mkdir -p "$git_root/.frame"
log="$git_root/.frame/audit.log"
prev=$(tail -n1 "$log" 2>/dev/null | awk -F'sha256=' 'NF>1{print $NF}' || true)
[[ -z "$prev" ]] && prev="GENESIS"

line="${ts}|session=${session}|tool=${tool}|target=${target}|prev=${prev}"
hash=$(printf '%s' "$line" | shasum -a 256 | awk '{print $1}')
printf '%s|sha256=%s\n' "$line" "$hash" >> "$log"

exit 0
