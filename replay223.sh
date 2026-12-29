#!/usr/bin/env bash
# Read-only replay. Set LIMB_VERIFY to include the archived Limb checks.
set -euo pipefail
cd "$(dirname "$0")"
ulimit -s 262144
if [[ -n "${LIMB_VERIFY:-}" ]]; then
    python3 -BO runtime49.py "$LIMB_VERIFY"
fi
python3 -B lift219.py
python3 -B price219.py
python3 -B heads46.py results/round218/remaining46.csv results/round219/open47.csv
python3 -B search222.py --ablate
python3 -B round223.py
