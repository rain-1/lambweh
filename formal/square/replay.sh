#!/usr/bin/env bash
# Standalone replay for note 203. No search data or precompiled project modules.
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
cp "$here/../census/Scan.lean" "$here"/*.lean "$tmp/"
cd "$tmp"
export LEAN_PATH="$tmp"
lean --version
modules=(BLC/Core BLC/Head BLC/Decide Scan Numerals Trees Arithmetic Tower Blocks Programs Comparison)
for module in "${modules[@]}"; do
  lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done | tee build.log
for theorem in comparison padded million same_length; do
  grep -Fxq "'Square.$theorem' depends on axioms: [propext, Classical.choice, Quot.sound]" build.log
done
LEAN_NUM_THREADS=2 leanchecker --verbose "${modules[@]//\//.}"
