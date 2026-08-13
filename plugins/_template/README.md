# example-plugin

Copy this folder to `plugins/<kebab-name>/`, then replace every `example-plugin` string.

## Required before any official PR

- [ ] `.grok-plugin/plugin.json` name matches the folder name
- [ ] Description says what it does and when to use it
- [ ] License is stated (MIT at repo root, unless this plugin needs another)
- [ ] Network endpoints listed below, or "None"
- [ ] Credentials listed below, or "None"
- [ ] No hooks that run on every Bash/Write call
- [ ] No scripts that download and execute remote code

## Network endpoints

None.

## Credentials

None.

## Install locally

```bash
grok plugin validate ./plugins/<kebab-name>
# then add an entry to ../../.grok-plugin/marketplace.json
grok plugin marketplace update
grok plugin install <kebab-name> --trust
```
