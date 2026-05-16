#!/usr/bin/env sh
set -eu

file="frontend/controllers/DeliveryZoneController.php"

grep -q '\$selectedAreas = \[\];' "$file"
grep -q "post('selectedAreas', \\[\\])" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/DeliveryZoneController.php").read_text()
action = text[text.index("public function actionRenderCitiesChecboxList"):text.index("public function actionIndex")]
assert "$selectedAreas = [];" in action
assert "$selectedAreas = Yii::$app->request->post('selectedAreas');" not in action
PY
