#!/bin/sh
# Replay the post-graph portfolio and compare all new frontiers byte for byte.
set -eu
jobs=${JOBS:-5}
source_dir=${1:-results/sweep}
recipes=${2:-results/thin}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for stage in thin develop; do
    python3 thin.py --source "$source_dir" --out "$recipes" --stage "$stage" --export "$work/$stage" -j "$jobs"
done
python3 lazy_flow.py --source "$work/develop" --out "$recipes" --export "$work/lazy" -j "$jobs"
python3 intensive.py --source "$work/lazy" --out "$recipes" --export "$work/mix" -j "$jobs"
cp "$work"/lazy/remaining4[789].csv "$work"/lazy/remaining50.csv "$work/mix/"
python3 lazy_flow.py --deep --source "$work/mix" --out "$recipes" --export "$work/deep" -j "$jobs"
python3 eta_transfer.py --source "$work/deep" --out "$recipes" --export "$work/final"
python3 doubling_pairs.py --source "$work/final" --export "$work/final"
for file in "$work"/final/*; do
    cmp "$file" "$recipes/$(basename "$file")"
done
echo 'Verified all six frontiers'
