#!/usr/bin/env bash
# Print a remote-source catalog snippet for xai-org/plugin-marketplace.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
name="${1:-}"

if [[ -z "$name" || "$name" == -* ]]; then
  echo "usage: $0 <plugin-name>" >&2
  echo "example: $0 plugin-lab" >&2
  exit 2
fi

plugin_dir="$root/plugins/$name"
if [[ ! -d "$plugin_dir" ]]; then
  echo "error: plugin not found: $plugin_dir" >&2
  exit 1
fi

if [[ ! -f "$plugin_dir/.grok-plugin/plugin.json" ]]; then
  echo "error: missing $plugin_dir/.grok-plugin/plugin.json" >&2
  exit 1
fi

if [[ -n "$(git -C "$root" status --porcelain)" ]]; then
  echo "warning: working tree is dirty. Official PRs should pin a pushed commit." >&2
fi

sha="$(git -C "$root" rev-parse HEAD)"
if [[ ! "$sha" =~ ^[0-9a-f]{40}$ ]]; then
  echo "error: HEAD is not a 40-char lowercase SHA: $sha" >&2
  exit 1
fi

python3 - "$plugin_dir/.grok-plugin/plugin.json" "$sha" "$name" <<'PY'
import json
import sys
from pathlib import Path

manifest = json.loads(Path(sys.argv[1]).read_text())
sha = sys.argv[2]
name = sys.argv[3]
entry = {
    "name": manifest.get("name", name),
    "description": manifest.get("description", ""),
    "category": "development",
    "source": {
        "source": "url",
        "url": "https://github.com/rp0927/grok-plugins.git",
        "sha": sha,
        "path": f"plugins/{name}",
    },
    "homepage": manifest.get(
        "homepage",
        f"https://github.com/rp0927/grok-plugins/tree/main/plugins/{name}",
    ),
    "keywords": manifest.get("keywords") or [name],
}
print(json.dumps(entry, indent=2, ensure_ascii=False))
print(f"\n# pin: {sha}", file=sys.stderr)
print("# copy the JSON object into plugin-marketplace/.grok-plugin/marketplace.json", file=sys.stderr)
PY
