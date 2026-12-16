#!/usr/bin/env bash
# Run from the project root. A new search only writes in the chosen output directory.
set -euo pipefail
export LC_ALL=C
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-6}
python=${PYTHON:-python3}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if [[ $# == 0 || ( $# == 1 && $1 != --search ) ]]; then
    out="$tmp"
    search=0
elif [[ $# -ge 2 && $1 == --search ]]; then
    out=$2
    mkdir "$out"
    shift 2
    search=1
else
    echo 'Usage: ./replay44.sh [LIMB_DIRECTORY | --search NEW_DIRECTORY [--smt]]' >&2
    exit 2
fi
for stage in census filter; do
    "${CXX:-g++}" -std=c++17 -Wall -Wextra -O3 -fopenmp "$stage.cc" -o "$tmp/$stage"
done
"$tmp/census" 44 > "$tmp/codes" 2> "$tmp/first"
cat "$tmp/first"
grep -Fxq 'n=44 total=1573331752 residual=6278126 max_completed=8190' "$tmp/first"
sort "$tmp/codes" > "$tmp/sorted"
echo "3fe936b5415a8df2a89114d87a599920cc564addfc526488749d538bcb61603c  $tmp/sorted" | sha256sum --check
for mode in head full; do
    flags=()
    if [[ $mode == head ]]; then
        flags=(--head)
        expected='0=4412600 1=19136 2=843692 3=768197 4=0 5=0 6=155650 7=78851 8=0 max=0'
        digest=ccbf35aba861771acfb059831f26524cc31b06fb3a861c2764193d24dbabfff1
    else
        expected='0=12066 1=131932 2=2863202 3=1992133 4=672242 5=0 6=361004 7=166684 8=78863 max=3612'
        digest=8f0b966344aa9935a4f79d9a864c8a28ace56f0dce9ee7b9e3837b6a2ae5faa0
    fi
    "$tmp/filter" 44 "${flags[@]}" < "$tmp/sorted" 2> "$tmp/second" | sort > "$tmp/goals"
    cat "$tmp/second"
    grep -Fxq "$expected" "$tmp/second"
    echo "$digest  $tmp/goals" | sha256sum --check
    name="${mode}44"
    open="$out/$name-open.csv"
    if [[ $search == 1 ]]; then
        proofs="$out/$name.json.gz"
        action=(--search "$proofs" "$@")
    else
        proofs="results/$name.json.gz"
        action=(--verify "$proofs")
    fi
    "$python" survey.py "$mode" -j "$OMP_NUM_THREADS" --bits 44 --residual "$tmp/goals" --open "$open" "${action[@]}"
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
total = blc.count("bits", 44)
counts = [int(s.split("=")[1]) for s in Path(log).read_text().split()[:-1]]
if total != 1573331752 or sum(counts) != 6278126:
    raise ValueError("census count")
data = survey.load(proofs)
groups = survey.inventory(inputs, 44, mode)
if len(groups) != counts[1]:
    raise ValueError("residual size")
decisions = Counter(survey.combine(vs, data) for vs in groups.values())
decisions["halt"] += total - sum(counts) + counts[0]
decisions["diverge"] += sum(counts[2:])
print(mode, total, dict(decisions))
PY
done
if [[ $search == 0 && $# == 1 ]]; then
    "$python" finish44.py "$1"
    "$python" advance44.py --discover
elif [[ $search == 0 ]]; then
    echo "Standalone results. Supply a built Limb checkout to check the additional full proofs."
fi
