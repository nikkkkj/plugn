#!/usr/bin/env sh
set -eu

file="frontend/controllers/BusinessLocationController.php"

grep -q '\$model->latitude' "$file"
grep -q '\$model->longitude' "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/BusinessLocationController.php").read_text()
assert "' lat: '. $lat" not in text
assert "' lng: '. $lng" not in text
assert "' lat: '. $model->latitude" in text
assert "', lng: '. $model->longitude" in text
PY
