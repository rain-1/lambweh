#!/usr/bin/env bash
# Build in a temporary directory. Run from the project root.
set -euo pipefail
export LC_ALL=C
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-6}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for stage in census filter; do
    "${CXX:-g++}" -std=c++17 -Wall -Wextra -O3 -fopenmp "$stage.cc" -o "$tmp/$stage"
done
"$tmp/census" 42 > "$tmp/codes" 2> "$tmp/first"
cat "$tmp/first"
grep -Fxq 'n=42 total=452574468 residual=1721116 max_completed=7784' "$tmp/first"
sort "$tmp/codes" > "$tmp/sorted"
echo "d88c2492b0d336d88ca03fb0d4253fa73f10f9b235f2bb1a969d81a446712186  $tmp/sorted" | sha256sum --check
"$tmp/filter" 42 < "$tmp/sorted" > "$tmp/last" 2> "$tmp/second"
cat "$tmp/second"
grep -Fxq '0=2766 1=32116 2=815074 3=532305 4=181963 5=0 6=95077 7=41605 8=20210 max=3022' "$tmp/second"
if [[ ${CROSS:-1} == 1 ]]; then
    "${CXX:-g++}" -std=c++17 -Wall -Wextra -O3 -fopenmp cross42.cc -o "$tmp/cross"
    "$tmp/cross" < "$tmp/sorted" > "$tmp/large" 2> "$tmp/check"
    cat "$tmp/check"
    grep -Fxq "independent total=452574468 cutoff=1721045 outside=0 maximum=16021" "$tmp/check"
    python3 - "$tmp/large" "$tmp/last" <<'PY'
from pathlib import Path
import sys
from blc import parse
from frontier42 import inventory, proofs, check
from nf_reduce import goal
from normal_size import trees

inputs=inventory(Path(sys.argv[2]))
data=proofs()
large=Path(sys.argv[1]).read_text().splitlines()
if len(large)!=45: raise ValueError("large outputs")
for line in large:
    code, size = line.split()
    b = format(int(code,16), "042b")
    v = goal(b)
    if b not in inputs[v] or not check(v,data[v]) or trees(parse(b)).bits != int(size):
        raise ValueError(b)
print("45 large outputs agree")
PY
fi
python3 frontier42.py --filter "$tmp/last" "$@"
