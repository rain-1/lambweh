#!/usr/bin/env bash
# Check the single 45-B theorem with Lean 4.37.1 and the pinned BLC sources.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/BLC"
rev=8760d16826f9338f510091d3fcf26fbbc85cad07
for module in Core Head Decide; do
  git -C "$here" show "$rev:lean/BLC/$module.lean" > "$tmp/BLC/$module.lean"
done
cp "$here"/{Scan,InfinitePrefix}.lean "$tmp/"
cd "$tmp"
export LEAN_PATH="$tmp"
for module in BLC/Core BLC/Head BLC/Decide Scan InfinitePrefix; do
  lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done
