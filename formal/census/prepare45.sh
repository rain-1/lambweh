#!/usr/bin/env bash
# The first argument must be a completed native.sh workspace.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
base=$(cd "${1:?pass the completed 44-bit build directory}" && pwd)
data="$here/../../results/formal/45"
test -f "$base/All44.olean" && test -f "$base/joined.so" || {
  echo 'Run the 44-bit build and join first.' >&2
  exit 1
}
dir="$base/next45"
mkdir "$dir"
cp "$here"/{Inverse,Delta,Frontier,Delays,Forward,Parity,Swap,SwapClock,Kinds,Supplement,Controls45}.lean "$dir/"
cp "$here"/{extend,inventory45,pack45,gather,trace45}.py "$here"/next.sh "$dir/"
tar -C "$dir" -xzf "$data/packets.tar.gz"
cd "$dir"
sha256sum --check "$data/sha256.txt"
cmp "$data/final.certs" cert/final.certs
cmp "$data/frontier.bits" cert/final.bits
cmp "$data/deferred.bits" cert/45.open
python3 extend.py
cmp "$here/All45.lean" All45.lean
cmp "$here/Bind45.lean" Bind45.lean
