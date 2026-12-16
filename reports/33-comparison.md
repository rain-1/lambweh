# Comparing Lambweh and Limb on 840,914,719 inputs

*Lambweh note 33 · 16 December 2026 · Full beta normalization, exactly 43 bits*

We ran two implementations on goblin. The inputs are all closed Tromp BLC strings of length 43. Both questions ask whether a full beta-normal form exists. The two snapshots are [Lambweh 1ef4d61](https://github.com/rain-1/lambweh/tree/1ef4d61) and [David Beteta's Limb d684526](https://github.com/bVidDa/Limb/tree/d684526ef4251484065b0332c2cf70b672a81344). The Limb results here are from our run of that revision. They make no claim about unpublished work or a newer version.

| Lambweh ↓ / Limb → | Normal | No normal form | Open | Total |
|---|---:|---:|---:|---:|
| Normal | 837,753,655 | 0 | **4** | 837,753,659 |
| No normal form | 0 | 3,161,029 | **7** | 3,161,036 |
| Open | 0 | **21** | **3** | 24 |
| Total | 837,753,655 | 3,161,050 | 14 | 840,914,719 |

There are **zero conflicting verdicts**. Combining the results gives 837,753,659 normalizing inputs, 3,161,057 inputs without a normal form, and [three open cases](../results/joint43-open.txt). All three reach weak head. This leaves the exact BBλ(43) score undetermined.

## What was checked

[compare43.py](../compare43.py) joins by the original 43-bit code. It reconstructs Lambweh's negative and open sets from the two C++ passes and the full proof map. It checks the hashes of both residual inventories, the per-rule filter counts and the set of proof keys. Limb supplies a complete divergence certificate file and an open list. The comparison checks uniqueness, counts and disjointness. Normal inputs are the complements within the same closed universe. Set differences expose conflicts even when headline totals agree. The [ledger](../results/coordination43.csv) contains every input left open by either run. Read BLC columns as text to preserve leading zeroes.

The native checker built from Limb's Lean 4.37.0 sources accepted all 3,161,050 divergence records in our census run. We extracted [the 21 needed here](../results/limb43-frontier.certs), retaining only referenced tables and renumbering them, then ran the Lean checker again. The extracted set uses 13 indexed marks, five table or periodic certificates, one counter mark, one induction scheme and one pattern. A separate single-term search found a different distribution of methods for the same 21 verdicts. First successful method depends on search order.

In the other direction [the 11 Lambweh proofs](../results/lambweh43-frontier.json) contain four positive and seven negative answers. Each original input is reduced to its recorded goal and the proof is checked against that goal. The handoff includes [beta-only alternatives](32-beta-types.md) for both iteration proofs.

The census and the Python theorem schemas still rely on their implementations and mathematical arguments. The Lean check covers Limb's divergence certificates. It does not establish all the normalizing answers, the complete enumeration, or the Lambweh inductions. The combined count is computer-assisted.

## Short replay

In a fresh Lambweh checkout, run the first command to check the eleven answers with just Python. To include the 21 Limb proofs, use a sibling checkout and a Linux environment with elan and a C toolchain. The build script uses the Lean version selected by Limb.

    python3 verify_joint43.py
    git clone https://github.com/bVidDa/Limb.git ../Limb
    git -C ../Limb checkout --detach d684526ef4251484065b0332c2cf70b672a81344
    ./build_limb_verifier.sh ../Limb
    python3 verify_joint43.py ../Limb

The short replay assumes the two published inventories. It checks the proofs that move a case from open in one run to decided in the combination. For fresh discovery on the Lambweh holdouts, build the Rust CLI and use a new output directory.

    cargo build --release --locked --manifest-path ../Limb/Cargo.toml -p limb-cli
    python3 verify_joint43.py ../Limb --discover fresh-proofs

Only original-input divergence certificates accepted by the external checker count in that extension. Different runs can find different certificates.

## Reproduce the full comparison

After building both Limb tools above, run from the Lambweh root with GNU coreutils, OpenMP and Python 3.13. The temporary data includes two copies of the large certificate stream. Choose a fresh directory.

    export LC_ALL=C OMP_NUM_THREADS=6 RAYON_NUM_THREADS=7
    ./replay43.sh
    mkdir check43
    g++ -std=c++17 -O3 -fopenmp census.cc -o check43/census
    g++ -std=c++17 -O3 -fopenmp filter.cc -o check43/filter
    check43/census 43 > check43/first
    check43/filter 43 --classified < check43/first | sort -k1,1 > check43/sorted
    ../Limb/target/release/limb ait census 43 43 --certs check43/all.certs --open-out check43/limb-open --json > check43/run.json
    ../Limb/target/lean/limb_verify blc check43/all.certs 3161050
    python3 compare43.py check43/sorted check43/run.json check43/all.certs check43/join
    diff -u results/coordination43.csv check43/join/coordination43.csv
    ../Limb/target/lean/limb_verify blc check43/join/limb43-frontier.certs 21

The full Limb certificate stream in this run had SHA-256 `1b8142510e36e4eb1e999af1f83bf5fa4fd9dde4d1d29adff9cfd03d1dd9cb69`. The 14-line open file had SHA-256 `6d45e30be69a73dd3be9ff2d60cbb8b3820a7df20eab62ddfe8464af4649d54d`. The small extracts are committed in this repository.
