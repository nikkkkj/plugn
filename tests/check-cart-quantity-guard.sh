#!/usr/bin/env sh
set -eu

file="api/modules/v2/controllers/Cart.php"

grep -q "private function isValidQuantity" "$file"
grep -q "Invalid item quantity" "$file"
grep -q 'return \$allowZero ? \$qty >= 0 : \$qty > 0;' "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("api/modules/v2/controllers/Cart.php").read_text()
assert text.count("isValidQuantity($qty") == 3
update_guard = text.index("if (!$this->isValidQuantity($qty, true))")
find_item = text.index("$item = $cart->getCartItems()")
assert update_guard < find_item, "invalid cart quantity must be rejected before item mutation"
PY
