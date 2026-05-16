#!/usr/bin/env sh
set -eu

file="frontend/controllers/DeliveryZoneController.php"

grep -q 'if (!\$model->save())' "$file"
grep -q "setFlash('error', "'$model'"->errors)" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/DeliveryZoneController.php").read_text()
action = text[text.index("public function actionRemoveTaxOverride"):text.index("/**", text.index("public function actionRemoveTaxOverride"))]
assert "$model->save();" not in action
assert "if (!$model->save())" in action
PY
