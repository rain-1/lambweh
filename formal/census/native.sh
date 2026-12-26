#!/usr/bin/env bash
# Run in the disposable Lake workspace. Compile local, trusted Lean sources only.
set -euo pipefail
export LEAN_PATH=".lake/build/lib/lean:."
case "${1:-}" in
  build)
    lake build +Packets:c.o +Five +Binary audit candidates retire
    # Lean 4.37.1 on Linux. Only link the proof imports, never the CLI entry points.
    mapfile -t objects < <(find .lake/build/ir -name '*.c.o.export' \
        ! -name Candidates.c.o.export ! -name Retire.c.o.export ! -name Check.c.o.export)
    leanc -shared -o joined.so "${objects[@]}"
    python3 reflect.py
    ;;
  part)
    for k in "${@:2}"; do
        echo "checking $k"
        time lean -s 65536 --load-dynlib=./joined.so -o "Part$k.olean" "$PWD/Part$k.lean"
        echo "passed $k"
    done
    ;;
  join)
    lean -s 65536 -o All44.olean "$PWD/All44.lean"
    lean -s 65536 "$PWD/Bind.lean"
    ;;
  *)
    echo 'usage: bash native.sh build | part N... | join' >&2
    exit 2
    ;;
esac
