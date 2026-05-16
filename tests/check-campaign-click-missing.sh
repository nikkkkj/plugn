#!/usr/bin/env sh
set -eu

file="api/modules/v2/controllers/CampaignController.php"

grep -q "throw new NotFoundHttpException('The requested campaign does not exist.');" "$file"
grep -q '\$model->no_of_clicks = \$model->no_of_clicks + 1;' "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("api/modules/v2/controllers/CampaignController.php").read_text()
missing_guard = text.index("if (!$model)")
click_increment = text.index("$model->no_of_clicks = $model->no_of_clicks + 1;")
assert missing_guard < click_increment, "missing campaign guard must run before click increment"
PY
