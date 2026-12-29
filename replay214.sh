#!/usr/bin/env bash
# From the repository root. Read-only replay of notes 212–214.
set -euo pipefail
cd "$(dirname "$0")"
python3 -B -m unittest -v test_round214
python3 -BO word28.py
python3 -BO external49.py
python3 -BO strict46.py
python3 -BO feedback46.py
for file in reports/{212a-reverse,212d-residues,213e-height}.md; do
    echo "$file"
    sed -n '/^~~~python$/,/^~~~$/p' "$file" | sed '1d;$d' | python3 -B -
done
python3 -BO eager_cycles.py | cmp - results/runtime49/eager.csv
python3 -BO round214.py
