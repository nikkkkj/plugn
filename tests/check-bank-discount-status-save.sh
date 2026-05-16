#!/usr/bin/env sh
set -eu

file="frontend/controllers/BankDiscountController.php"

grep -q 'if (!\$model->save())' "$file"
grep -q "setFlash('error', "'$model'"->errors)" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/BankDiscountController.php").read_text()
action = text[text.index("public function actionChangeBankDiscountStatus"):text.index("public function actionDelete")]
assert "$model->save();" not in action
assert "if (!$model->save())" in action
PY
