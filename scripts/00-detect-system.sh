#!/usr/bin/env bash
set -euo pipefail
printf 'OS: %s (%s)\n' "$(uname -s)" "$(uname -m)"
for cmd in node bun python3 npm pnpm yarn brew gh vercel claude jq git curl playwright; do
 if command -v "$cmd" >/dev/null; then printf '%s : installé\n' "$cmd"; else printf '%s : absent\n' "$cmd"; fi
done
