#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B heads245.py
python3 -B round247.py
python3 -B test247.py
