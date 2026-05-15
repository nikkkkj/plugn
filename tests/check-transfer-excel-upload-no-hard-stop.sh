#!/usr/bin/env bash
set -euo pipefail

target="backend/models/TranferExcel.php"
clean_php="$(perl -0pe 's{/\*.*?\*/}{}gs; s{//.*$}{}mg' "$target")"

if printf '%s\n' "$clean_php" | rg -n '^\s*die\('; then
  echo "Transfer Excel uploads must report model errors instead of terminating the request." >&2
  exit 1
fi
