#!/usr/bin/env bash
set -euo pipefail

target="common/models/shipping/Dhlexpress.php"

clean_php="$(perl -0pe 's{/\*.*?\*/}{}gs; s{//.*$}{}mg' "$target")"

if printf '%s\n' "$clean_php" | rg -n "^\\s*echo '<h3>Response</h3>';" \
  || printf '%s\n' "$clean_php" | rg -n '^\\s*print_r\\(\\$result\\);' \
  || printf '%s\n' "$clean_php" | rg -n '^\\s*die\\(\\);'; then
  echo "DHL Express quote handling must not print the carrier response or terminate checkout." >&2
  exit 1
fi
