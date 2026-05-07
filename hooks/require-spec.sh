#!/usr/bin/env bash
# PreToolUse hook: block Edit/Write/MultiEdit on src files unless an APPROVED spec exists.
# Reads stdin JSON; exits 0 to allow, 2 to block.
set -euo pipefail

input=$(cat)
tool=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;print(json.load(sys.stdin).get("tool_name",""))')
path=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("tool_input",{}).get("file_path",""))')

case "$tool" in Edit|Write|MultiEdit|NotebookEdit) ;; *) exit 0 ;; esac

# Allow edits to spec/doc/test/config (NOT package.json, Dockerfile, prod yamls)
case "$path" in
  */specs/*|*/tests/*|*/test/*|*/__tests__/*|*/.claude/*|*/.frame/*|*/docs/*|*.md|*.test.*|*.spec.*) exit 0 ;;
esac

# Walk up from path to find git root (path may not exist yet)
search_dir="$path"
while [[ -n "$search_dir" && "$search_dir" != "/" && ! -d "$search_dir" ]]; do
  search_dir=$(dirname "$search_dir")
done
[[ -z "$search_dir" || "$search_dir" == "/" ]] && search_dir="$(pwd)"

git_root=$(git -C "$search_dir" rev-parse --show-toplevel 2>/dev/null || true)
[[ -z "$git_root" ]] && exit 0

# Look for any spec with status APPROVED (anchored exact)
if [[ -d "$git_root/specs" ]] && grep -lE '^_Spec status: APPROVED_$' "$git_root/specs"/*.md >/dev/null 2>&1; then
  exit 0
fi

cat >&2 <<EOF
[frame-kit] BLOCKED: no APPROVED spec found in $git_root/specs/
FRAME → Requirements step is mandatory before implementation.
Run: /spec <ticket-id>   then change status line to: _Spec status: APPROVED_
File attempted: $path
EOF
exit 2
