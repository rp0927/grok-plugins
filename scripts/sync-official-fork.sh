#!/usr/bin/env bash
# Fast-forward the local official marketplace fork from upstream/main.
set -euo pipefail

fork="${PLUGIN_MARKETPLACE_DIR:-/Users/gilje/42repos/grok/plugin-marketplace}"

if [[ ! -d "$fork/.git" ]]; then
  echo "error: official fork not found at $fork" >&2
  exit 1
fi

cd "$fork"
if [[ -n "$(git status --porcelain)" ]]; then
  echo "error: $fork has uncommitted changes. commit or stash first." >&2
  exit 1
fi

git fetch upstream
git checkout main
git merge --ff-only upstream/main
echo "fork is even with upstream/main ($(git rev-parse --short HEAD))"
