#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -f "$tmp/run"; rmdir "$tmp"' EXIT
g++ -std=c++17 -O3 -Wall prefix308.cpp -o "$tmp/run"
"$tmp/run" "${1:-38}"
