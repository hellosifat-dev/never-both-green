#!/usr/bin/env bash
# Fetches the official anthropics/rattle at the one commit that this repository uses.
set -euo pipefail
git init -q "$1"
git -C "$1" fetch -q --depth 1 https://github.com/anthropics/rattle.git "$RATTLE_COMMIT"
git -C "$1" checkout -q --detach FETCH_HEAD
test "$(git -C "$1" rev-parse HEAD)" = "$RATTLE_COMMIT"
