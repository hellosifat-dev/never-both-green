#!/usr/bin/env bash
# Frees disk, adds swap and sets the folders. Both build jobs need the same paths, so nothing here is chosen at run time.
set -euo pipefail
sudo rm -rf /usr/share/dotnet /opt/ghc /usr/local/lib/android /opt/hostedtoolcache/CodeQL
swap="${1:-16}"
sudo swapoff -a || true
sudo rm -f /swap-build
sudo fallocate -l "${swap}G" /swap-build && sudo chmod 600 /swap-build && sudo mkswap /swap-build >/dev/null && sudo swapon /swap-build
grep -m1 'model name' /proc/cpuinfo; nproc; free -g; df -h /
grep -qw avx2 /proc/cpuinfo || { echo "This machine has no AVX2, which Rattle needs."; exit 1; }
