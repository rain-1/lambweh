#!/usr/bin/env bash
# From a new child directory of the disposable 44-bit build, after the join.
set -euo pipefail
export LEAN_PATH=../.lake/build/lib/lean:..:.
case "${1:-}" in
  build)
    for m in Inverse Delta; do
      lean -o "$m.olean" -c "$m.c" "$m.lean"
      leanc -DLEAN_EXPORTING -O3 -fPIC -c "$m.c" -o "$m.o"
    done
    leanc -shared -o delta.so Inverse.o Delta.o ../joined.so
    python3 extend.py
    ;;
  part)
    for n in "${@:2}"; do
      echo "checking $n"
      time lean -s 65536 --load-dynlib=../joined.so --load-dynlib=./delta.so \
        -o "New$n.olean" "$PWD/New$n.lean"
      echo "passed $n"
    done
    ;;
  join)
    for m in Frontier Delays Forward Parity Swap Kinds Supplement; do
      lean -s 65536 -o "$m.olean" -c "$m.c" "$m.lean"
      leanc -DLEAN_EXPORTING -O3 -fPIC -c "$m.c" -o "$m.o"
    done
    leanc -shared -o supplement.so Frontier.o Delays.o Forward.o Parity.o Swap.o Kinds.o Supplement.o ./delta.so ../joined.so
    lean -s 65536 --load-dynlib=../joined.so --load-dynlib=./delta.so --load-dynlib=./supplement.so \
      -o All45.olean "$PWD/All45.lean"
    lean -s 65536 "$PWD/Bind45.lean"
    ;;
  controls)
    lean -s 65536 --load-dynlib=../joined.so --load-dynlib=./delta.so --load-dynlib=./supplement.so \
      "$PWD/Controls45.lean"
    lean -s 65536 "$PWD/SwapClock.lean"
    ;;
  *) exit 2 ;;
esac
