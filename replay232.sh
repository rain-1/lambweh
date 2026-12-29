#!/usr/bin/env bash
# Read-only replay for the 47-bit family proofs.
set -euo pipefail
cd "$(dirname "$0")"
python3 -B test232.py
python3 -B round232.py
