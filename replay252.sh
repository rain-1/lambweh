#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B heads250.py
python3 -B round252.py
python3 -B reverse251.py
