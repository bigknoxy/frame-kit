#!/usr/bin/env bash
# Verify .frame/audit.log hash-chain integrity. Exit 0 = intact, 1 = broken.
# Usage: bash verify-audit.sh [path-to-audit.log]
set -euo pipefail

log="${1:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)/.frame/audit.log}"
[[ ! -f "$log" ]] && { echo "No audit log at $log"; exit 1; }

prev="GENESIS"
line_no=0
ok=1
while IFS= read -r line; do
  line_no=$((line_no+1))
  # Skip blank/comment
  [[ -z "$line" || "$line" =~ ^# ]] && continue
  # Extract recorded fields
  recorded_prev=$(printf '%s' "$line" | sed -E 's/.*\|prev=([^|]+)\|sha256=.*/\1/')
  recorded_hash=$(printf '%s' "$line" | sed -E 's/.*\|sha256=([a-f0-9]+)$/\1/')
  body=$(printf '%s' "$line" | sed -E 's/\|sha256=[a-f0-9]+$//')
  expected_hash=$(printf '%s' "$body" | shasum -a 256 | awk '{print $1}')

  if [[ "$recorded_prev" != "$prev" ]]; then
    echo "BROKEN at line $line_no: prev mismatch (expected $prev, got $recorded_prev)"
    ok=0
  fi
  if [[ "$recorded_hash" != "$expected_hash" ]]; then
    echo "BROKEN at line $line_no: hash mismatch"
    ok=0
  fi
  prev="$recorded_hash"
done < "$log"

if [[ $ok -eq 1 ]]; then
  echo "OK: $line_no entries, chain intact, head=$prev"
  exit 0
else
  exit 1
fi
