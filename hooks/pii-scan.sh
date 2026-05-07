#!/usr/bin/env bash
# PreToolUse hook on Edit/Write/MultiEdit. Block if content contains PII patterns.
# Exit 2 = block, surface stderr to model + user.
set -euo pipefail

input=$(cat)
content=$(printf '%s' "$input" | /usr/bin/python3 -c '
import sys,json
d=json.load(sys.stdin)
ti=d.get("tool_input",{})
print(ti.get("content") or ti.get("new_string") or "")
')

[[ -z "$content" ]] && exit 0

# SSN ###-##-####
if printf '%s' "$content" | grep -qE '\b[0-9]{3}-[0-9]{2}-[0-9]{4}\b'; then
  echo "[frame-kit] BLOCKED: content contains SSN-shaped pattern. Redact before writing." >&2
  exit 2
fi

# Credit card (loose 13-19 digit run)
if printf '%s' "$content" | grep -qE '\b(?:[0-9]{4}[ -]?){3,4}[0-9]{1,4}\b'; then
  if printf '%s' "$content" | grep -qiE 'card|pan|cc[ _-]?num'; then
    echo "[frame-kit] BLOCKED: probable credit card number near 'card'/'pan'/'cc' label." >&2
    exit 2
  fi
fi

# Bank account hint near number
if printf '%s' "$content" | grep -qiE '(account|routing|aba)[^A-Za-z0-9]+[0-9]{6,}'; then
  echo "[frame-kit] BLOCKED: probable account/routing number. Use a fixture or redact." >&2
  exit 2
fi

# AWS / generic API key
if printf '%s' "$content" | grep -qE 'AKIA[0-9A-Z]{16}|sk-[A-Za-z0-9]{20,}'; then
  echo "[frame-kit] BLOCKED: API key pattern detected. Use env var or secrets manager." >&2
  exit 2
fi

exit 0
