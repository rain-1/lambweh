#!/bin/bash
# usage: ./climb.sh FIRST LAST : generate and kernel-check each bound, stopping at the first failure
cd "$(dirname "$0")"
for N in $(seq $1 $2); do
  g=$(timeout 1800 .lake/build/bin/gen $N); echo "$g" | grep -v "^OPEN"
  if ! echo "$g" | grep -q "open=0"; then echo "$g" | grep "^OPEN" | head -20; echo "STOP $N search"; break; fi
  s=$(date +%s); /usr/bin/env bash -c "timeout 3600 $HOME/.elan/bin/lake build Bounds.B$N.Main > build_$N.log 2>&1"; rc=$?
  echo "N=$N rc=$rc build_secs=$(($(date +%s)-s))"; grep axioms build_$N.log
  if [ $rc != 0 ]; then grep -A8 -m3 "^error" build_$N.log; echo "STOP $N build"; break; fi
done
