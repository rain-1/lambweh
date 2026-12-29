#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B round257.py
python3 -B cost253.py
python3 -B copy255.py
python3 -B reverse251.py
