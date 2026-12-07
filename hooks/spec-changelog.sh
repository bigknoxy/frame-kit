#!/usr/bin/env bash
# PostToolUse hook on Edit/Write of specs/*.md.
# When a spec's frontmatter status flips to IMPLEMENTED, append to docs/CHANGELOG.md.
set -euo pipefail

input=$(cat)
path=$(printf '%s' "$input" | /usr/bin/python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("tool_input",{}).get("file_path",""))' 2>/dev/null || echo "")

case "$path" in *specs/*.md) ;; *) exit 0 ;; esac
[[ ! -f "$path" ]] && exit 0

git_root=$(git -C "$(dirname "$path")" rev-parse --show-toplevel 2>/dev/null || true)
[[ -z "$git_root" ]] && exit 0

# Parse frontmatter via python (one-shot)
read -r id status risk owner < <(/usr/bin/python3 - "$path" <<'PY'
import sys, re
p=sys.argv[1]
txt=open(p).read()
m=re.match(r'^---\s*\n(.*?)\n---', txt, re.S)
if not m:
    print("- - - -"); sys.exit(0)
fm=m.group(1)
def g(k):
    mm=re.search(rf'^{k}:\s*(.+?)\s*$', fm, re.M)
    return (mm.group(1).strip() if mm else "-").replace(' ','_') or '-'
print(g('id'), g('status'), g('risk'), g('owner'))
PY
)

[[ "$status" != "IMPLEMENTED" ]] && exit 0

changelog="$git_root/docs/CHANGELOG.md"
mkdir -p "$git_root/docs"
if [[ ! -f "$changelog" ]]; then
  printf '# Changelog\n\nAuto-generated from spec frontmatter on transition to IMPLEMENTED.\n\n' > "$changelog"
fi

date_iso=$(date -u +"%Y-%m-%d")
entry="- ${date_iso} — **${id}** (risk ${risk}, owner ${owner}) — see specs/$(basename "$path")"

if ! grep -qF "$entry" "$changelog"; then
  printf '%s\n' "$entry" >> "$changelog"
fi
exit 0
