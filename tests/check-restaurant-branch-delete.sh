#!/usr/bin/env sh
set -eu

file="frontend/controllers/RestaurantBranchController.php"

grep -q 'if (!\$model->delete())' "$file"
grep -q "setFlash('error', "'$model'"->errors)" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/RestaurantBranchController.php").read_text()
action = text[text.index("public function actionDelete"):text.index("protected function findModel")]
assert "$this->findModel($id, $storeUuid)->delete();" not in action
assert "if (!$model->delete())" in action
PY
