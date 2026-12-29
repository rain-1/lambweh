#!/usr/bin/env bash
# Read-only replay for notes 224–227.
set -euo pipefail
cd "$(dirname "$0")"
python3 -B three226.py
python3 -B full225.py
python3 -B round227.py
python3 -B projection227.py
python3 -B relay224.py
python3 -B relay224.py --cut
