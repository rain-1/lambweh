# Fourteen programs left at 44 bits

*Lambweh note 40 · 16 December 2026 · Two exhaustive runs on goblin*

All **1,573,331,752** closed BLC terms of exactly 44 bits were enumerated. Eight still lack a weak-head verdict. Thirteen still lack a full beta-normalization verdict after proof exchange with [David Beteta's Limb](https://github.com/bVidDa/Limb/tree/d684526ef4251484065b0332c2cf70b672a81344). Seven occur in both lists, giving **[14 distinct original inputs](../results/frontier44.csv)**. This is an incomplete classification. No exact BBλ score is claimed.

| Question and evidence | Yes | Proved no | Open |
|---|---:|---:|---:|
| Reaches weak head | 1,571,466,838 | 1,864,906 | 8 |
| Has a normal form, Lambweh replay | 1,567,074,166 | 6,257,526 | 60 |
| Has a normal form, Limb census | 1,567,074,162 | 6,257,559 | 31 |
| Has a normal form, combined with two further certificates | 1,567,074,166 | 6,257,573 | 13 |

Weak head means a lambda reached by deterministic call-by-name reduction. The other question asks for the existence of a full beta-normal form. A negative weak-head proof answers both. A negative full proof can coexist with a weak-head halt.

## Where the work went

The first C++ pass left 6,278,126 inputs. The second pass retained 19,136 for weak head and 131,932 for full normalization. Sharing the reduced goals gave 10,135 and 54,212 distinct questions respectively. Goal counts and program counts must be kept separate.

| Distinct goals still open | Weak head | Full |
|---|---:|---:|
| Early search, including reused 43-bit proof candidates | 180 | 351 |
| After extended search | 37 | 115 |
| Final Python archive | 8 | 60 |

The [late goal ledger](../results/late44.csv) records the result of extended search and the eventual Lambweh rule on every early survivor. The first run capped individual timed attempts at about 0.11 seconds. Later passes used longer runs, alternate strategies, and new arguments. These snapshots record one search history. They measure which ideas helped at this frontier. Neither the timings nor the first successful rule bound the shortest possible proof from below.

The last **37 weak-head** questions give a useful breakdown. Fourteen fell to strict arrow tables, seven to delay rates, four to numerical grades, two to mixed composition words, one to a complete-development cycle and one to a projected head recurrence. The last eight still resist this portfolio. [Note 38](38-numeral-orbits.md) covers the positive proofs including numerical orbits. [Note 39](39-delay-rates.md) proves the delay lemmas and [note 39b](39b-head-invariants.md) covers the other head methods. The parallel CTL work in [note 35](35-ctl.md) supplied 200 weak-head and 505 full goal proofs in the final archives.

## What each search missed

The [comparison](../compare43.py) matches original bit strings, including leading zeroes. It checks the digests and bucket counts of the first two passes, the inventory of reduced goals, the counts of Limb certificates and the open lists. A missing negative certificate is never counted as a positive result unless the matching complete census totals and open inventories are present.

| Lambweh full verdict | Limb normal | Limb divergent | Limb open |
|---|---:|---:|---:|
| Normal | 1,567,074,162 | 0 | 4 |
| Divergent | 0 | 6,257,514 | 12 |
| Open | 0 | 45 | 15 |

There were **zero contradictory verdicts**. The two systems share some techniques, and the Lambweh archive includes proofs found using Limb search hints. Agreement is useful evidence with those dependencies in mind.

The [76-row ledger](../results/coordination44.csv) retains all inputs open in either standalone run. The [Lambweh packet](../results/lambweh44-frontier.json.gz) answers 16 of Limb's 31, including four positive answers. The [Limb packet](../results/limb44-frontier.certs) answers 45 in return. The entire Limb run and these 45 extracted records passed the upstream Lean checker separately.

Two of the 15 common holdouts admit a second route. Use the [full goal reducer](../nf_reduce.py) and ask the single-program Limb prover about the **closed** goal inside the outer lambdas. The [two additional records](../results/limb44-reduced.json.gz) use BInd and BIx respectively.

| Original input | Necessary closed goal |
|---|---|
| `00000100011000110000001010111010000110110110` | `0100011000110000001010111010000110110110` |
| `00010001101000011000011100001011000001111010` | `010001101000011000011100001011000001111010` |

Both original programs halt at weak head in zero steps. Each is a sequence of lambdas with the indicated closed body, and a normal form would require that body to normalize. The short replay recomputes the reduction, checks closedness, compares the certificate target, and runs Lean separately on each certificate. This leaves 13 full questions.

## A starting point for the next search

Five of the six full-only survivors have a shared skeleton. Write D x = x x, H x y = x (B y). Look for D F with either F x = x (H x) x or F x = x (x (H x)). In the first pair B y z w is y (w z) or y (z w). In the second triple it is z (y w), y (w z) or y (z w). These programs take respectively 59, 27, 12, 16 and 16 steps to weak head. The other full-only survivor begins with a lambda. One of the eight weak-head holdouts already has a negative full proof. For that input, a stronger proof must exclude an infinite computation confined below a lambda as the sole explanation of divergence.

## Replaying the evidence

The two short commands check the 16 outgoing proofs and then both sides of the exchange, respectively. The full script repeats enumeration, checks each archive and regenerates the raw open lists before checking the exchange. Run in the project root. The compiler needs OpenMP, and the supplied run used Python 3.13 on Linux. Search using SMT additionally needs z3-solver.

    python3 finish44.py
    git clone https://github.com/bVidDa/Limb.git ../Limb
    git -C ../Limb checkout --detach d684526ef4251484065b0332c2cf70b672a81344
    ./build_limb_verifier.sh ../Limb
    python3 finish44.py ../Limb
    OMP_NUM_THREADS=6 ./replay44.sh ../Limb

Without a Limb checkout, `./replay44.sh` verifies the standalone Python and C++ results and stops at 60 full questions. `./replay44.sh --search fresh44` requests new proof search and can take much longer. Discovery is budget-sensitive and the separate Limb-assisted searches are optional. The archive replays the proofs regardless of how they were found.

To repeat the input-by-input comparison, build Limb's release CLI, then run the following in a fresh output directory. The native Lean checker verified **6,257,559** negative certificates in our complete run. Keep several GB free for intermediate results.

    (cd ../Limb && cargo build --locked --release -p limb-cli)
    mkdir check44
    export LC_ALL=C OMP_NUM_THREADS=6 RAYON_NUM_THREADS=5
    ../Limb/target/release/limb ait census 44 44 --certs check44/all.certs --open-out check44/open --json > check44/run.json
    ../Limb/target/lean/limb_verify blc check44/all.certs 6257559
    g++ -std=c++17 -O3 -fopenmp census.cc -o check44/census
    g++ -std=c++17 -O3 -fopenmp filter.cc -o check44/filter
    check44/census 44 | sort | check44/filter 44 --classified | sort -k1,1 > check44/classified
    python3 compare43.py --bits 44 check44/classified check44/run.json check44/all.certs check44/join
    ../Limb/target/lean/limb_verify blc check44/join/limb44-frontier.certs 45

For the two additional proofs use `../Limb/target/release/limb prove --blc GOAL --deep --json` on the goal column. Search can find different valid certificates. The committed proofs and tables include material derived from Limb, distributed under its [MIT license](../results/Limb-LICENSE-MIT).

The complete result is computer-assisted. Enumeration, goal reduction, the mathematical schemas, and their Python and C++ implementations remain part of the trusted argument. The Lean verification applies to the Limb certificates. No timeout, large stack, or unsuccessful search is a divergence proof.
