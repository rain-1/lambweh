#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B test237.py
python3 -B full234.py
python3 -B round237.py
