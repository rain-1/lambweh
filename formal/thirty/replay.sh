#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cp *.lean lean-toolchain "$dir/"
cd "$dir"
export LEAN_PATH="$dir"
lean --version
modules=(Core Standard Unique Machine Tags Growth Read Return Main Rates Bounded ReadBound
         EvenCost EvenUpper OddTags OddMachine OddTrace Odd Parity Sandwich Records)
for module in "${modules[@]}"; do
  echo "Checking $module"
  lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done | tee audit.txt
for name in extended thirty general record Odd.numerical Odd.three Odd.one peaks \
            Upper.upper evenUpper evenBounds paperUpper total consecutive running; do
  grep -Fxq "'Thirty.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" audit.txt
done
LEAN_NUM_THREADS=2 leanchecker --verbose "${modules[@]}"
