#!/usr/bin/env sh
set -eu

file="api/modules/v2/controllers/payment/StripeController.php"

grep -q "Stripe callback received without a local payment record" "$file"
grep -q '\$order = \$payment ?: \$this->findOrder' "$file"
grep -q "'/payment-failed/' . "'$order'"->order_uuid" "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("api/modules/v2/controllers/payment/StripeController.php").read_text()
guard = text.index("if (!$payment)")
retrieve = text.index("$paymentIntent = $stripe->paymentIntents->retrieve(")
assert guard < retrieve, "missing local payment guard must run before Stripe retrieve"
assert "'/payment-failed/' . $payment->order_uuid" not in text
PY
