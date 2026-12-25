# grok-plugins

Personal Grok plugin source repo for [rp0927](https://github.com/rp0927).

This repository is two things at once:

1. A **personal marketplace** you can add in Grok Build / Grok Bot
2. The **public source** official CI will fetch when a plugin is submitted to [xai-org/plugin-marketplace](https://github.com/xai-org/plugin-marketplace)

Official review requires a public, reachable commit SHA. Keep this repo public. Do not put secrets, `.env` files, or private company data here.

## Layout

```
.grok-plugin/marketplace.json   personal catalog index
plugins/<name>/                 one plugin per folder
plugins/_template/              copy this to start a new plugin
scripts/                        validate + official PR helpers
```

Each plugin is a normal Grok plugin directory:

| Path | Purpose |
|---|---|
| `.grok-plugin/plugin.json` | Manifest |
| `README.md` | What it does, network, credentials |
| `skills/` | `SKILL.md` capabilities |
| `commands/` | Slash commands (optional) |
| `agents/` | Subagents (optional) |
| `hooks/hooks.json` | Lifecycle hooks (optional) |
| `.mcp.json` | MCP servers (optional) |

## Use the personal marketplace

```bash
grok plugin marketplace add rp0927/grok-plugins
grok plugin marketplace list
grok plugin install plugin-lab --trust
```

Local checkout:

```bash
grok plugin marketplace add /Users/gilje/42repos/grok-plugins
```

## Add a new plugin

1. Copy `plugins/_template` to `plugins/<kebab-name>`
2. Replace `example-plugin` with the real name
3. Write the skill, README, and manifest
4. Add one entry to `.grok-plugin/marketplace.json` with a local source:

```json
{
  "name": "<kebab-name>",
  "description": "What it does and when to use it.",
  "category": "development",
  "source": { "type": "local", "path": "./plugins/<kebab-name>" },
  "homepage": "https://github.com/rp0927/grok-plugins/tree/main/plugins/<kebab-name>",
  "keywords": ["<kebab-name>"]
}
```

5. Validate:

```bash
bash scripts/check-ready.sh
```

## Submit to the official catalog

The official repo is an index. A PR adds one catalog entry that points at this repo + a pinned SHA + a subdirectory.

Local official fork: `/Users/gilje/42repos/grok/plugin-marketplace`  
Fork on GitHub: https://github.com/rp0927/plugin-marketplace

```bash
# 1. push this repo, then print the catalog snippet
bash scripts/print-official-entry.sh <kebab-name>

# 2. sync the official fork
bash scripts/sync-official-fork.sh

# 3. in the fork: add the snippet to .grok-plugin/marketplace.json
# 4. regenerate and validate
cd /Users/gilje/42repos/grok/plugin-marketplace
python3 scripts/generate-plugin-index.py
python3 scripts/validate-catalog.py
python3 scripts/generate-plugin-index.py --check
```

Do not open the official PR until a real plugin is ready and you have reviewed the diff.

## Account note

This catalog is published from the personal GitHub account `rp0927`. Official review prefers an organization account for branded products. Personal-account plugins are fine for experiments if the PR notes say so. If a later plugin is branded 42maru, move the source under that org before submitting.

## License

MIT. See [LICENSE](LICENSE).
