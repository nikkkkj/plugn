#!/usr/bin/env sh
set -eu

file="frontend/controllers/BankDiscountController.php"

grep -q 'private function applyDurationRange(BankDiscount \$model): bool' "$file"
grep -q 'count(\$duration) !== 2' "$file"
grep -q "Invalid bank discount duration" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/BankDiscountController.php").read_text()
assert "list($model->valid_from, $model->valid_until) = explode" not in text
assert text.count("applyDurationRange($model)") == 2
PY
