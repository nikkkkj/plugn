#!/usr/bin/env sh
set -eu

file="api/modules/v2/controllers/AddressController.php"

grep -q '\$body = Yii::\$app->request->getBodyParams();' "$file"
grep -q 'foreach (\$fields as \$field)' "$file"
grep -q 'array_key_exists(\$field, \$body)' "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("api/modules/v2/controllers/AddressController.php").read_text()
update = text[text.index("public function actionUpdate($id)"):]
for field in ["area_id", "city_id", "address_1", "delivery_instructions"]:
    assert f"$address->{field} = Yii::$app->request->getBodyParam('{field}')" not in update
assert "$address->$field = $body[$field];" in update
PY
