#!/usr/bin/env bash
set -euo pipefail

target="backend/controllers/QueueController.php"
clean_php="$(perl -0pe 's{/\*.*?\*/}{}gs; s{//.*$}{}mg' "$target")"

if printf '%s\n' "$clean_php" | rg -n "die\\('invalid store'\\)"; then
  echo "Queue publish-store failures must use Yii exceptions instead of dying." >&2
  exit 1
fi
