#!/usr/bin/env bash
# Validate every real plugin and the personal catalog.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
fail=0

if ! command -v grok >/dev/null 2>&1; then
  echo "error: grok CLI not found on PATH" >&2
  exit 1
fi

python3 - "$root/.grok-plugin/marketplace.json" <<'PY'
import json
import sys
from pathlib import Path

path = Path(sys.argv[1])
data = json.loads(path.read_text())
assert data.get("name"), "marketplace name missing"
assert isinstance(data.get("plugins"), list), "plugins must be an array"
print(f"catalog ok: {path} ({len(data['plugins'])} plugin(s))")
PY

shopt -s nullglob
for plugin_dir in "$root"/plugins/*/; do
  name="$(basename "$plugin_dir")"
  if [[ "$name" == _* ]]; then
    echo "skip template: $name"
    continue
  fi
  echo "validate: $name"
  if ! grok plugin validate "$plugin_dir"; then
    echo "FAIL: $name" >&2
    fail=1
  fi
done

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi

echo "all plugins ok"
