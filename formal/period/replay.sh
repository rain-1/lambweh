#!/usr/bin/env bash
# Standalone replay for note 272. No search data or precompiled project modules.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
rev=8760d16826f9338f510091d3fcf26fbbc85cad07
if ! git -C "$here" cat-file -e "$rev^{commit}" 2>/dev/null; then
  echo 'Missing the pinned lean43 commit. Run git fetch origin lean43 and retry.' >&2
  exit 1
fi
mkdir "$tmp/BLC"
for module in Core Head Decide; do
  git -C "$here" show "$rev:lean/BLC/$module.lean" > "$tmp/BLC/$module.lean"
done
cp "$here/../census/Scan.lean" "$here/../census/Nonerase.lean" "$here/../square"/*.lean "$here"/*.lean "$tmp/"
cd "$tmp"
export LEAN_PATH="$tmp"
lean --version
modules=(BLC/Core BLC/Head BLC/Decide Scan Numerals Trees Arithmetic Tower Blocks Programs Comparison
  Values Table Action Growth Bounds Triple Launch Readout Record Swap Loop Nonerase Inherit Spines)
for module in "${modules[@]}"; do
  lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done | tee build.log
grep -Fxq "'Period.inputs' depends on axioms: [propext]" build.log
for theorem in growth launch readout record lower404 wins48 wins50 Triple.witness Swap.scores Swap.wins Loop.weak Loop.three Loop.four Inherit.forbidden Spines.spines; do
  grep -Fxq "'Period.$theorem' depends on axioms: [propext, Classical.choice, Quot.sound]" build.log
done
LEAN_NUM_THREADS=2 leanchecker --verbose "${modules[@]//\//.}"
