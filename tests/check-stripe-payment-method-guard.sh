#!/usr/bin/env sh
set -eu

file="api/modules/v2/controllers/payment/StripeController.php"

grep -q "use yii\\\\web\\\\ServerErrorHttpException;" "$file"
grep -q "Stripe payment method is not configured." "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("api/modules/v2/controllers/payment/StripeController.php").read_text()
assert text.count("if (!$paymentMethod)") == 2
assert text.count("throw new ServerErrorHttpException('Stripe payment method is not configured.');") == 2
for segment in text.split("$paymentMethod = PaymentMethod::findOne(['payment_method_code' => PaymentMethod::CODE_STRIPE]);")[1:]:
    guard = segment.index("if (!$paymentMethod)")
    deref = segment.index("$order->payment_method_id = $paymentMethod->payment_method_id;")
    assert guard < deref, "Stripe payment method guard must run before dereference"
PY
