# plugin-lab

Personal lab plugin for preparing submissions to the [official xAI plugin marketplace](https://github.com/xai-org/plugin-marketplace).

This plugin ships one skill: a submission checklist. It does not run hooks, MCP servers, or network calls.

## Install (personal marketplace)

```bash
grok plugin marketplace add rp0927/grok-plugins
grok plugin install plugin-lab --trust
```

Or from a local checkout:

```bash
grok plugin marketplace add /Users/gilje/42repos/grok-plugins
grok plugin install plugin-lab --trust
```

Then run `/plugin-lab`.

## What it contains

- Skill: `skills/plugin-lab/SKILL.md`
- Manifest: `.grok-plugin/plugin.json`
- License: MIT (repo root)

## Network and credentials

None. This plugin only provides instructions.

## Official catalog entry (when submitting)

Remote source, pinned SHA, subdirectory path:

```json
{
  "name": "plugin-lab",
  "description": "Checklist and workflow for publishing a Grok plugin to the official xAI marketplace.",
  "category": "development",
  "source": {
    "source": "url",
    "url": "https://github.com/rp0927/grok-plugins.git",
    "sha": "<40-char-commit-sha>",
    "path": "plugins/plugin-lab"
  },
  "homepage": "https://github.com/rp0927/grok-plugins/tree/main/plugins/plugin-lab",
  "keywords": ["plugin-lab", "xai plugin marketplace", "grok plugin submit"]
}
```

Generate the current SHA with `bash scripts/print-official-entry.sh plugin-lab` from the repo root.
