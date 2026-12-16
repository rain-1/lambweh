#!/usr/bin/env bash
# Run from the project root. A new search only writes in the chosen output directory.
set -euo pipefail
export LC_ALL=C
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-6}
python=${PYTHON:-python3}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if [[ $# == 0 ]]; then
    out="$tmp"
    search=0
elif [[ $# -ge 2 && $1 == --search ]]; then
    out=$2
    mkdir "$out"
    shift 2
    search=1
else
    echo 'Usage: ./replay43.sh [--search NEW_DIRECTORY [--smt]]' >&2
    exit 2
fi
for stage in census filter; do
    "${CXX:-g++}" -std=c++17 -Wall -Wextra -O3 -fopenmp "$stage.cc" -o "$tmp/$stage"
done
"$tmp/census" 43 > "$tmp/codes" 2> "$tmp/first"
cat "$tmp/first"
grep -Fxq 'n=43 total=840914719 residual=3169421 max_completed=8190' "$tmp/first"
sort "$tmp/codes" > "$tmp/sorted"
echo "fad490c909c63771a870cc4051ae6878eb935bd126d9666906ba4e0496095a6e  $tmp/sorted" | sha256sum --check
for mode in head full; do
    flags=()
    if [[ $mode == head ]]; then
        flags=(--head)
        expected='0=2209761 1=10697 2=430307 3=394800 4=0 5=0 6=84697 7=39159 8=0 max=0'
        digest=254c0b90968a4ccec43b4859e2532986042f9401953d29852d2b798cae30daa5
    else
        expected='0=4645 1=67927 2=1448265 3=994621 4=343192 5=0 6=188755 7=82611 8=39405 max=3022'
        digest=1a06329b941ee923a05923aa21e3ef973af1988e450406bc306a58a254efebfd
    fi
    "$tmp/filter" 43 "${flags[@]}" < "$tmp/sorted" 2> "$tmp/second" | sort > "$tmp/goals"
    cat "$tmp/second"
    grep -Fxq "$expected" "$tmp/second"
    echo "$digest  $tmp/goals" | sha256sum --check
    name="${mode}43"
    open="$out/$name-open.csv"
    if [[ $search == 1 ]]; then
        proofs="$out/$name.json.gz"
        action=(--search "$proofs" "$@")
    else
        proofs="results/$name.json.gz"
        action=(--verify "$proofs")
    fi
    "$python" survey.py "$mode" -j "$OMP_NUM_THREADS" --bits 43 --residual "$tmp/goals" --open "$open" "${action[@]}"
    if [[ $search == 0 ]]; then
        cmp "$open" "results/$name-open.csv"
    fi
    "$python" - "$mode" "$proofs" "$tmp/goals" "$tmp/second" <<'PY'
from collections import Counter
from pathlib import Path
import sys
import blc
import survey
_, mode, proofs, inputs, log = sys.argv
total = blc.count("bits", 43)
counts = [int(s.split("=")[1]) for s in Path(log).read_text().split()[:-1]]
if total != 840914719 or sum(counts) != 3169421:
    raise ValueError("census count")
data = survey.load(proofs)
groups = survey.inventory(inputs, 43, mode)
if len(groups) != counts[1]:
    raise ValueError("residual size")
decisions = Counter(survey.combine(vs, data) for vs in groups.values())
decisions["halt"] += total - sum(counts) + counts[0]
decisions["diverge"] += sum(counts[2:])
print(mode, total, dict(decisions))
PY
done
