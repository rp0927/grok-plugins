---
name: plugin-lab
description: Official xAI plugin marketplace submission checklist. Use when the user wants to publish a Grok plugin, prepare an xai-org/plugin-marketplace PR, pin a SHA, or run /plugin-lab.
---

# Official marketplace submission

Prepare a plugin for [xai-org/plugin-marketplace](https://github.com/xai-org/plugin-marketplace). Do not open the official PR unless the user explicitly asks.

## Paths

- Plugin source repo: `/Users/gilje/42repos/grok-plugins`
- Official catalog fork: `/Users/gilje/42repos/grok/plugin-marketplace`
- GitHub user: `rp0927`

## Steps

1. Confirm the plugin lives under `plugins/<kebab-name>/` in `rp0927/grok-plugins`.
2. Confirm the plugin is **public**. Official CI fetches the pinned commit; a private repo fails review.
3. Validate the plugin:

```bash
grok plugin validate /Users/gilje/42repos/grok-plugins/plugins/<name>
```

4. Confirm the package has:

- `.grok-plugin/plugin.json` with `name`, `version`, `description`, `license`
- `README.md` that states purpose, network endpoints, and credentials
- A license (repo-level MIT is fine if the README states it)
- One focused skill or a small set of components. No `curl | bash`, no secret exfiltration, no unbounded hooks

5. Commit and push `rp0927/grok-plugins`. Then print the official catalog snippet:

```bash
bash /Users/gilje/42repos/grok-plugins/scripts/print-official-entry.sh <name>
```

6. Sync the official fork before editing:

```bash
cd /Users/gilje/42repos/grok/plugin-marketplace
git checkout main
git fetch upstream
git merge --ff-only upstream/main
git checkout -b add/<name>
```

7. Append **exactly one** plugin object to `.grok-plugin/marketplace.json`. Use the snippet from step 5. Keep valid JSON.

8. Regenerate and validate with the official scripts:

```bash
cd /Users/gilje/42repos/grok/plugin-marketplace
python3 scripts/generate-plugin-index.py
python3 scripts/validate-catalog.py
python3 scripts/generate-plugin-index.py --check
```

9. Show the user the diff and the PR template fields. Wait for an explicit "PR 올려" before running `gh pr create`.

## Review notes to include

- Source is a personal account (`rp0927`), not a company org. Say so in the PR notes.
- Keywords must be brand-scoped. Do not use generic terms like `deploy`, `api`, `cli`, `database`.
- Pin a full 40-character lowercase commit SHA. Never a branch or tag.

## Do not

- Do not vendor files under `external_plugins/` unless the user chooses a local source.
- Do not hand-edit `.grok-plugin/plugin-index.json`.
- Do not open the official PR from a dirty or unsynced fork.
