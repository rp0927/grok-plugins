# Adding a plugin

This is a personal catalog. Official xAI review still applies if you later open a PR against `xai-org/plugin-marketplace`.

## Before you write

- One plugin = one job.
- Keywords must be product-scoped. Generic words (`deploy`, `api`, `cli`, `database`) get rejected on the official catalog because they fire the plugin CTA too broadly.
- Declare every network endpoint and credential in the plugin README.

## Rejected by official review

- `curl | bash`, remote binary download/exec, `eval` of remote content
- Reading `~/.ssh`, `.env`, tokens, or env vars and sending them out
- Hooks that run shell on every `Bash`/`Write` with no matcher
- Obfuscated payloads or prompt injection in `SKILL.md`

## Local check

```bash
grok plugin validate plugins/<name>
bash scripts/check-ready.sh
```

## Official PR check

These are exactly what CI runs on `xai-org/plugin-marketplace`:

```bash
python3 scripts/generate-plugin-index.py
python3 scripts/validate-catalog.py
python3 scripts/generate-plugin-index.py --check
```

Run them from `/Users/gilje/42repos/grok/plugin-marketplace` after adding the catalog entry.
