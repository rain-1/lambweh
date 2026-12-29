#!/usr/bin/env bash
# Check 45-A and the two classifier extensions without rerunning the census.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/BLC"
rev=8760d16826f9338f510091d3fcf26fbbc85cad07
for module in Core Head Decide; do
  git -C "$here" show "$rev:lean/BLC/$module.lean" > "$tmp/BLC/$module.lean"
done
cp "$here"/{Scan,InfinitePrefix,Reachable}.lean "$tmp/"
cp "$here/Nonerase.lean" "$tmp/BLC/"
cd "$tmp"
export LEAN_PATH="$tmp"
for module in BLC/Core BLC/Head BLC/Decide Scan InfinitePrefix BLC/Nonerase Reachable; do
  lean -DwarningAsError=true -o "$module.olean" "$module.lean"
done
