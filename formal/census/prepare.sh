#!/usr/bin/env bash
# Assemble the *sources* in an empty disposable workspace, never on a live branch.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
limb=${1:?pass a Limb checkout}
target=${2:?pass a new directory}
mkdir "$target"
git -C "$root" archive 8760d16826f9338f510091d3fcf26fbbc85cad07 lean/BLC lean/lean-toolchain |
  tar -C "$target" --strip-components=1 -xf -
git -C "$limb" archive 153361e2784e93426e7ac61e3f10531a95613ecd lean |
  tar -C "$target" --strip-components=1 -xf -
cp "$here"/*.lean "$here"/*.py "$here"/lakefile.toml "$here"/native.sh "$target/"
sed -n '1,/^end Lambweh$/p' "$here/../Head.lean" >"$target/Head.lean"
if test -f "$root/results/formal/44/packets.tar.gz"; then
  tar -C "$target" -xzf "$root/results/formal/44/packets.tar.gz"
  (cd "$target" && sha256sum --check "$root/results/formal/44/sha256.txt")
fi
