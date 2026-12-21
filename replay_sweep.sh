#!/usr/bin/env bash
# Run from the repository root with a scratch folder dedicated to this checkout.
set -euo pipefail
n=${1:?usage: replay_sweep.sh BITS SCRATCH}
root=${2:?supply a scratch directory}
jobs=${JOBS:-5}
case "$n" in
    45|46|47|48|49|50) ;;
    *) echo "Choose a size from 45 through 50." >&2; exit 2 ;;
esac
work="$root/scan$n"
out="$root/archive"
python3 chunk_scan.py "$n" "$work" -j "$jobs"
python3 sweep_goals.py "$n" "$work"
python3 sweep_prove.py "$work" head full -j "$jobs"
python3 sweep_finish.py "$work" head full -j "$jobs"
python3 sweep_archive.py "$n" "$work" "$out"
python3 sweep_times.py "$n" --folder "$out" --write
python3 sweep_extra_times.py "$n" --folder "$out" --write
python3 sweep_check.py "$n" --folder "$out"
python3 sweep_graph.py "$n" --folder "$out" --write -j "$jobs" --export "$root/after-graph"
