#!/usr/bin/env bash
# Deploys the obstacle game to obstacle.armands.dev.
# The game lives in the multimedia-assignment repository (archived); only index.html,
# game/ and assets/ are published (doc/ holds the course brief and stays out).
# REPO overrides the repository path (default: ../multimedia-assignment next to this repo).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=${REPO:-$here/../../../multimedia-assignment}
[ -d "$repo/.git" ] || { echo "No git repository at $repo; set REPO." >&2; exit 2; }
rm -rf "$here/site" && mkdir -p "$here/site"
git -C "$repo" archive HEAD index.html game assets | tar -x -C "$here/site"
find "$here/site" -name '*Zone.Identifier' -delete
cd "$here" && npx --yes wrangler@4 deploy
