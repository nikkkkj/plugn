#!/usr/bin/env bash
set -euo pipefail

target="common/models/Restaurant.php"
clean_php="$(perl -0pe 's{/\*.*?\*/}{}gs; s{//.*$}{}mg' "$target")"

if printf '%s\n' "$clean_php" | rg -n 'die\(\$e->getMessage\(\)\)'; then
  echo "Restaurant deletion failures must roll back and return false instead of dying with internal errors." >&2
  exit 1
fi
