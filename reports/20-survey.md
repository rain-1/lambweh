# What is still open at 43 bits?

*Lambweh note 20 · 16 December 2026 · Automatic proof search on goblin*

> This is the original frontier. [Note 29](29-complete-head.md) records the subsequent classification.

We enumerated every **closed BLC program of exactly 43 bits**. Two experiments use the same inputs. Weak-head call-by-name evaluation stops upon exposing an unapplied lambda. Full normalization also requires a normal body under every binder and normal arguments beneath rigid heads. A failure to find a proof is always counted as open.

| Question | Positive | Negative | Open | Total |
|---|---:|---:|---:|---:|
| Reaches weak head | 839,955,423 | 959,261 | **35** | 840,914,719 |
| Has a full beta-normal form | 837,753,646 | 3,160,993 | **80** | 840,914,719 |

These are computer-assisted classifications. Neither row is complete. No BBλ(43) score or record is claimed. This experiment says nothing about coverage of weak-head evaluation at exactly 42 bits.

**27 programs are open on both questions.** For the other eight weak-head holdouts there is already a proof excluding a full normal form. Those eight might still return a lambda. The 53 remaining full-normalization holdouts have known weak-head halts.

The [weak-head list](../results/head43-initial-open.csv) and [full list](../results/full43-initial-open.csv) give original inputs and reduced goals. Read both columns as text to preserve leading zeroes.

## Following the population

| Still open after each stage, in original programs | Weak head | Full |
|---|---:|---:|
| Bounded full normalization | 3,169,421 | 3,169,421 |
| Second C++ pass, specific to the question | 10,697 | 67,927 |
| Shallow flow analysis and, for full mode, small neutral templates | 1,089 | 1,372 |
| All procedures in the fresh run without table synthesis | 122 | 220 |
| Adding checked finite tables from the search campaign | **35** | **80** |

1. [census.cc](../census.cc) enumerates prefix trees, running a bounded full normalizer. Successful full normalization also implies weak-head convergence. The total agrees with the independent grammar recurrence in [blc.py](../blc.py).
2. [filter.cc](../filter.cc) uses the tests from [note 11](11-census.md). In head mode it returns immediately upon reaching an unapplied lambda. On the 3,169,421 first-pass survivors it proves 2,209,761 head halts and 4,645 full normalizations in the respective runs. The remaining outcomes outside the residual files are divergence proofs. [replay43.sh](../replay43.sh) checks the per-rule totals and SHA-256 of all three sorted residual files.
3. Nonexpanding beta contractions preserve both questions by confluence and standardization. In full mode we can also open a binder and require every argument of a rigid head. Fresh variables can share a rigid name because renaming or identifying free variables cannot create a redex or change the reduction positions. Each second-pass survivor here gives one goal. Deduplication gives 5,663 weak-head and 29,217 full goals. All totals above restore the original multiplicities.
4. [tactics.py](../tactics.py) searches from the goal syntax, with bounded attempts and no case file. It tries flow analysis, evaluation with shared subcomputations, symbolic inductions and other existing rules. Optional SMT search constructs finite models. The archived [head](../results/head43-initial.json.gz) and [full](../results/full43-initial.json.gz) proof maps use the fresh solver-free result wherever successful, then models from automatic searches at several sizes and budgets. Null means unknown. A model is accepted only after exhaustive checking of the supplied tables.
5. [survey.py](../survey.py) checks the mode and each goal. A full negative result alone is never used for a head verdict. A proved reduction to a Church numeral suffices for either positive result. A recorded head cost usually belongs to the simplified goal. Re-evaluate the original input for exact time claims, as in [note 19](19-tower-halt.md).

## What did each new proof method buy?

A procedure getting the first proof need not mean the other procedures would fail. [coverage43.py](../coverage43.py) takes just the goals assigned to the three new divergence rules, suppresses their answers and looks for another proof in the non-SMT portfolio.

| Procedure | First on distinct head goals | No substitute found | First on distinct full goals | No substitute found |
|---|---:|---:|---:|---:|
| [Indexed layers and cancellation](17-indexed.md) | 17 | 7 | 39 | 25 |
| [Argument counts](18-gain.md) | 3 | 2 | 3 | 0 |
| [Demand induction](16-demand.md) | 0 | 0 | 2 | 1 |

For example, ten of the seventeen indexed head results also have short internal contraction proofs. The two argument-count proofs that resisted replacement are two entrances to the same family. This ablation measures the reach of a bounded portfolio. It supplies no lower bound against arbitrary proofs. The new [halting induction](19-tower-halt.md) was tested separately on the entire reduced inventory after the fresh run. It added an infinite family of proofs without changing the frontier.

The stored finite tables supplied 62 additional head goals covering 87 inputs. In full mode 63 head-divergence tables and 50 full-normalization tables covered another 140 inputs. The head tables use three to nine labels. A found table size is an upper bound on the necessary size. Timeouts and unsuccessful attempts do not imply minimality.

## Reproduction

From the repository root on Linux with Python 3.13 and an OpenMP C++17 compiler, run

    ./replay43.sh
    python3 -m unittest test_survey
    python3 coverage43.py

The first command enumerates, reruns both C++ passes, checks all archived decisions against their goals and compares the exported open lists. It requires neither Z3 nor internet access. Some proof objects give explicit paths or tables. Others give parameters for recomputing a deterministic analysis. This replay shares code with the search. The implementation and the mathematical inductions remain trusted.

For fresh discovery with no archived proof input, choose a new output directory. The optional second command requires z3-solver.

    ./replay43.sh --search fresh
    ./replay43.sh --search with-models --smt

New runs can differ because of resource cutoffs, solver search order and additional procedures. To work on just one input, or to run a particular length from hexadecimal second-pass survivors, use

    python3 survey.py head --term 0100010110101000011000000111100101111011010
    python3 survey.py full --term 010001101000011000000111100111001111000110
    python3 survey.py head --bits 43 --residual head.hex --search a.gz --shard 0/2
    python3 survey.py head --bits 43 --residual head.hex --search b.gz --shard 1/2
    python3 survey.py head --bits 43 --residual head.hex --verify a.gz b.gz --merge both.gz --open todo.csv

Here head.hex is the output of the compiled filter invoked with 43 and --head on the first-pass survivors. A shard uses the SHA-256 of each canonical goal, so duplicate inputs need only one proof. Overlapping inventories are rejected and the merge checks complete coverage against the supplied residual. The two-shard solver-free head experiment on goblin reproduced all 5,663 entries of the single run exactly.

## The next experiment

Keep F x = x B(x). Compare B(x) y z = x (x y z) with B(x) y z = x (x z y). For the first, note 18 gives an automatic proof for F F F. For the second, the corresponding input

    0100010110101000011000000111100101111010110

is still open at weak head. Exchanging two operands leaves the same counts while redirecting the next call. A natural extension is to infer **which operand receives control** along with the number of arguments it receives. The two cases are a small test of whether the richer hypothesis is doing useful work.
