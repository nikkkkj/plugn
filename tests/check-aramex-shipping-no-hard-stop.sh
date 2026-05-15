#!/usr/bin/env bash
set -euo pipefail

target="common/models/shipping/Aramex.php"
clean_php="$(perl -0pe 's{/\*.*?\*/}{}gs; s{//.*$}{}mg' "$target")"

if printf '%s\n' "$clean_php" | rg -n '^\\s*echo\\s+"<pre>";' \
  || printf '%s\n' "$clean_php" | rg -n '^\\s*print_r\\(\\$total_res\\);' \
  || printf '%s\n' "$clean_php" | rg -n '^\\s*die\\(\\);'; then
  echo "Aramex quote handling must return method data without printing responses or terminating checkout." >&2
  exit 1
fi
