#!/usr/bin/env bash
# half.sh first|second FOLDER: runs one half of the official rattle/bootstrap.sh, cut at `echo "Stage 2"`.
# A free runner's job ends after six hours, so the build takes two. Both halves are lines of the official file.
set -euo pipefail
cd "$2"
line() { local n; n=$(grep -nF -- "$1" bootstrap.sh | cut -d: -f1); [ "$(wc -w <<< "$n")" = 1 ] || { echo "bootstrap.sh changed: '$1'"; exit 1; }; echo "$n"; }
clean=$(line 'rm -rf build/stage{1..5}'); cache=$(line 'export ANTT_CACHE_DIR='); two=$(line 'echo "Stage 2"')
if [ "$1" = first ]; then
  sed -n "1,$((two - 1))p" bootstrap.sh > half.gen.sh
else
  { sed -n "1,$((clean - 1))p" bootstrap.sh; sed -n "${cache}p" bootstrap.sh; sed -n "${two},\$p" bootstrap.sh; } > half.gen.sh
fi
cat half.gen.sh
( while sleep 900; do date -u +%T; free -m | sed -n 2,3p; done ) & beat=$!
trap 'kill "$beat" || true' EXIT
time bash half.gen.sh
