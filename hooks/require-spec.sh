#!/usr/bin/env bash
# PreToolUse hook: block Edit/Write/MultiEdit on src files unless an APPROVED spec exists.
# Reads stdin JSON; exits 0 to allow, 2 to block.
set -euo pipefail

input=$(cat)
tool=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;print(json.load(sys.stdin).get("tool_name",""))')
path=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("tool_input",{}).get("file_path",""))')

case "$tool" in Edit|Write|MultiEdit|NotebookEdit) ;; *) exit 0 ;; esac

# Allow edits to spec/doc/test/config files themselves
case "$path" in
  */specs/*|*/tests/*|*/test/*|*/.claude/*|*.md|*.yml|*.yaml|*.json|*.toml) exit 0 ;;
esac

# Skip when not in a git repo
git_root=$(git -C "$(dirname "$path")" rev-parse --show-toplevel 2>/dev/null || true)
[[ -z "$git_root" ]] && exit 0

# Look for any spec with status APPROVED
if [[ -d "$git_root/specs" ]] && grep -lE '^_Spec status: APPROVED' "$git_root/specs"/*.md >/dev/null 2>&1; then
  exit 0
fi

cat >&2 <<EOF
[frame-kit] BLOCKED: no APPROVED spec found in $git_root/specs/
FRAME → Requirements step is mandatory before implementation.
Run: /spec <ticket-id>   then mark status APPROVED in the generated file.
File attempted: $path
EOF
exit 2
