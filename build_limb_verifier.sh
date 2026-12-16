#!/usr/bin/env bash
# Linux build of Limb's BLC checker using its pinned Lean toolchain.
set -euo pipefail
cd "${1:?expected path to Limb checkout}"
out="$PWD/target/lean"
mkdir -p "$out/Theory"
export LEAN_PATH="$out"
lean --version
sources=()
for module in Trap Confluence Verify Omega Links Recurrence Height Routes \
              Theory/{Common,Schemes,Memory,Patterns,Rates,Intersections,Unitaries,IndSchemes,CounterMarks,IndexedMarks,Towers2} \
              BlcVerify Audit; do
    echo "$module"
    lean -R lean -o "$out/$module.olean" -c "$out/$module.c" "lean/$module.lean"
    sources+=("$out/$module.c")
done
leanc -O2 -o "$out/limb_verify" "${sources[@]}"
