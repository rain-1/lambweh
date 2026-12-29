#!/usr/bin/env bash
# Read-only replay. Set TRANSFER_JOBS to include the wider 47/48/50-bit test.
set -euo pipefail
cd "$(dirname "$0")"
python3 -B -m unittest -v test_round218
python3 -B six46.py
python3 -B eleven46.py
python3 -B word_counters.py
python3 -B word_algebra.py
python3 -B word_family.py
python3 -B word_pump.py
python3 -B round218.py
if [[ -n "${TRANSFER_JOBS:-}" ]]; then
    python3 -B transfer218.py "$TRANSFER_JOBS"
fi
