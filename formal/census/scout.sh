#!/usr/bin/env bash
# Run in the search folder. Only exact minimal closures of length 45 are new.
set -euo pipefail
export RAYON_NUM_THREADS=1
cli=${LIMB_CLI:-../../limb/target/fast-test/limb}
for n in "$@"; do
  test -s "raw/$n.log" || { echo "missing completed raw/$n.log" >&2; exit 1; }
  awk 'length==45' raw/$n.out >sets/$n.in
  if ! test -s sets/$n.in; then continue; fi
  nice -n 10 ./scout sets/$n <sets/$n.in
  wc -l sets/$n.{in,normal,todo,bulk}
  cat sets/$n.{normal,todo} | nice -n 10 ../.lake/build/bin/retire >sets/$n.hard
  if test -s sets/$n.hard; then
    nice -n 10 "$cli" prove --blc-file sets/$n.hard --certs sets/$n.prove --open-out sets/$n.miss >sets/$n.result
    cat sets/$n.result
  fi
done
