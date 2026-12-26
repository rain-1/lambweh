#!/usr/bin/env bash
# Add the eight individual results to an existing completed 45-bit replay.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
base=$(cd "${1:?pass the completed base workspace containing next45}" && pwd)
data="$here/../../results/formal/45/eight"
test -f "$base/next45/All45.olean" && test -f "$base/next45/supplement.so" || {
  echo 'Run next.sh join first.' >&2
  exit 1
}
dir=$(mktemp -d "$base/eight.XXXXXX")
echo "Replay directory $dir"
cp "$here"/{Bottom,Interval,Returns,ReturnData,Letter,CutCore,CutJoin,CutCheck,CutData,Eight,ControlsEight}.lean "$dir/"
tar -C "$dir" -xzf "$data/tables.tar.gz"
cd "$dir"
# supplement.so was linked against ./delta.so in next45.
ln -s ../next45/delta.so ./delta.so
sha256sum --check "$data/sha256.txt"
export LEAN_PATH=.:../.lake/build/lib/lean:../next45:..
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-3}

# Native code accelerates the cuts and the executable regression checks.
build() {
  local m=$1
  shift
  lean -s 131072 "$@" -o "$m.olean" -c "$m.c" "./$m.lean"
  leanc -DLEAN_EXPORTING -O3 -fPIC -c "$m.c" -o "$m.o"
}
run() {
  for m in Returns Interval Letter Bottom CutCore CutJoin CutCheck; do
    build "$m"
  done
  leanc -shared -o checks.so Returns.o Interval.o Letter.o Bottom.o CutCore.o CutJoin.o CutCheck.o \
    ../next45/supplement.so ./delta.so ../joined.so
  flags=(--load-dynlib=../joined.so --load-dynlib=./delta.so
         --load-dynlib=../next45/supplement.so --load-dynlib=./checks.so)
  lean -s 131072 "${flags[@]}" -o ReturnData.olean ./ReturnData.lean
  lean -s 131072 "${flags[@]}" -o CutData.olean ./CutData.lean
  lean -s 131072 -o Eight.olean ./Eight.lean
  lean -s 131072 "${flags[@]}" ./ControlsEight.lean
}
run | tee axioms.txt
if grep -q 'sorryAx' axioms.txt; then exit 1; fi
cmp "$data/ledger.csv" ledger.csv
cmp "$data/remaining.csv" remaining.csv
echo 'Verified the eight decisions, exact exceptions and negative controls.'
