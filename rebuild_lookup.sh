#!/usr/bin/env bash
# Run in the Lambweh checkout. Reuses the archived final verdicts.
set -euo pipefail
export LC_ALL=C OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
py=${PYTHON:-python3}
mkdir -p build
"${CXX:-g++}" -std=c++17 -O3 -fopenmp census.cc -o build/census
"${CXX:-g++}" -std=c++17 -O3 -fopenmp lookup_filter.cc -o build/both
for n in 42 43 44;do
    build/census "$n" | sort | build/both "$n" > "build/f$n"
done
awk '$2==1 {print $1}' build/f42 > build/head42
"$py" head42.py build/head42
"$py" build_closed.py build
