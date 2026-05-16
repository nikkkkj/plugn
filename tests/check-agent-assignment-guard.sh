#!/usr/bin/env sh
set -eu

file="frontend/controllers/AgentController.php"

grep -q "The requested agent assignment does not exist." "$file"
grep -q 'if (!\$agentAssignment)' "$file"

python3 - <<'PY'
from pathlib import Path

text = Path("frontend/controllers/AgentController.php").read_text()
guard = text.index("if (!$agentAssignment)")
load = text.index("$agentAssignment->load")
assert guard < load, "agent assignment must be checked before load"
PY
