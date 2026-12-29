#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
cg=${1:-../church-growth}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B archive259.py
if [[ ${REBUILD:-0} == 1 ]]; then
    python3 -B archive47.py -j2 50 > "$tmp/50.csv"
    cmp "$tmp/50.csv" results/archive50/50.csv
fi
python3 -B bounds261.py "$cg" > "$tmp/bounds.csv"
cmp "$tmp/bounds.csv" results/archive50/bounds.csv
python3 -B panel262.py "$cg" > "$tmp/panel.csv"
cmp "$tmp/panel.csv" results/archive50/panel.csv
python3 -B round263.py
