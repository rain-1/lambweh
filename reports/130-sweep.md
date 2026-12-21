# Closed programs through 48 bits

*Lambweh note 130 · Exhaustive enumeration, bounded proof search*

Across **37,986,944,084** closed programs of exactly 45–48 bits, this run returned both verdicts for **37,986,922,006**. It left **22,078** programs with at least one question open. Including the [earlier index through 44 bits](76-lookup.md), the enumerations cover **41,379,804,992** closed programs. The [44-bit full question](inside-44.md) is still open.

Two of the hardest runs to time turned into new automatic proofs. [A parity law](131-reversed-parity.md) predicts the output of a reversed iterator. [A six-state application table](132-identity-layers.md) proves that a 5,100-digit wait ends in the identity. Both explain programs already found to normalize. The largest weak-head cost measured here has **19,730 digits**.

## What is left?

`head` asks whether ordinary call-by-name evaluation ever exposes a lambda. `full` asks whether the term has a β-normal form, including under lambdas and in the arguments of rigid variables. There is no η rule. A program may halt at weak head and diverge in full normalization. An exhausted budget proves nothing.

| Bits and open inputs | Closed programs | Head open | Full open | Either open | Both open |
|---|---:|---:|---:|---:|---:|
| [45](../results/sweep/open45.csv) | 2,933,097,201 | 297 | 804 | 890 | 211 |
| [46](../results/sweep/open46.csv) | 5,495,929,096 | 739 | 2,062 | 2,176 | 625 |
| [47](../results/sweep/open47.csv) | 10,275,069,737 | 2,028 | 5,938 | 6,318 | 1,648 |
| [48](../results/sweep/open48.csv) | 19,282,848,050 | 3,529 | 12,111 | 12,694 | 2,946 |
| Combined | 37,986,944,084 | 6,593 | 20,915 | 22,078 | 5,430 |

**How to use these lists.** This is a fixed-budget comparison across four sizes. For continuing the earlier intensive work, use the [six 45-bit full cases](../results/composition/remaining45.csv), [38 at 46 bits](../results/optional/remaining46.csv) and [13 archived 46-bit head questions](../results/optional/head46.csv). Every one of those questions survives this run in its respective mode. The larger CSV files also contain programs missed by the bounded selection of tactics that earlier searches could handle. We merge explicit proof records available to [lookup](../lookup.py). Absence from an old list supplies no verdict. In particular, 22,078 counts misses of this experiment, with no claim that these are all new mathematical problems.

| Bits and accounting | Head halts | Head diverges | Fully normalizes | Full diverges |
|---|---:|---:|---:|---:|
| [45](../results/sweep/summary45.json) | 2,929,772,913 | 3,323,991 | 2,921,437,044 | 11,659,353 |
| [46](../results/sweep/summary46.json) | 5,489,524,077 | 6,404,280 | 5,473,058,263 | 22,868,771 |
| [47](../results/sweep/summary47.json) | 10,263,350,185 | 11,717,524 | 10,231,983,762 | 43,080,037 |
| [48](../results/sweep/summary48.json) | 19,260,171,695 | 22,672,826 | 19,198,734,589 | 84,101,350 |

## Why the enumeration splits exactly

The [partitioner](../chunk_scan.py) reads complete BLC tokens until reaching at least 14 bits or finishing the term. It records a stack of lexical depths for the pending subtrees. At depth $d$, `00` replaces one hole by a hole at $d+1$, `01` replaces it by two holes at $d$, and a variable of index below $d$ removes it. Every valid term has exactly one such stopping prefix.

If $C(n,d)$ counts terms of size $n$ in scope $d$, the weight of a prefix with $r$ bits left is

$$
W(r;d,D)=\sum_{k=2}^r C(k,d) W(r-k;D),\qquad
W(r;\varnothing)=[r=0].
$$

The first subtree determines $k$ uniquely. Induction on the holes gives the exact number of completions. Assign prefixes in decreasing weight to the lightest of 128 chunks. The [C++ reader](../chunk_census.cc) reconstructs the pending application frames, including the saved depth of each right operand, then delegates suffixes to the [existing enumerator](../census.cc). We check each chunk against its predicted weight and all chunks against $C(n,0)$. A completed directory is renamed into place with counts and SHA-256 digests. The restart test checks that a corrupted checkpoint is rejected.

We ran the partitioned enumeration at 45, 46 and 48 bits. At 47 we reused the [earlier exhaustive census and filter passes](102-deep47.md), checking SHA-256 digests of both sorted residual lists. We ran the new proof search on **every** residual there, including those outside the earlier 6,321-program sample. The replay script can regenerate 47 from scratch and checks those same digests.

## From 38 billion programs to proof goals

| Bits | Missed first full pass | Head after filter | Distinct head goals | Full after filter | Distinct full goals |
|---:|---:|---:|---:|---:|---:|
| 45 | 11,704,582 | 41,621 | 18,962 | 275,844 | 104,803 |
| 46 | 22,973,633 | 85,123 | 36,652 | 558,787 | 199,861 |
| 47 | 43,291,745 | 175,151 | 74,949 | 1,156,412 | 390,662 |
| 48 | 84,558,815 | 340,546 | 134,381 | 2,307,240 | 725,837 |

1. The census gives full normalization 128 β-steps and 4,096 units of work. A success settles both modes. On the remainder the [filter](../filter.cc) runs independently in each mode, with 200 principal contractions and 10,000 work units per attempt. It retries inconclusive cases with simplification. It recognizes productive prefixes, stack pumps and repeated demands for full normalization. The first nine array entries in each summary count codes 0–8. Code 0 is success, 1 inconclusive, 2–4 divergence and 6–8 divergence after simplification. The last entry is a maximum completed output size.
2. [Goal extraction](../sweep_goals.py) applies up to twelve passes of size-nonincreasing β-contractions. For full normalization it also opens unapplied lambdas with a rigid variable and requires every argument of a rigid head. The [reduction](../nf_reduce.py) preserves the question. A repeated subgoal needs one proof. A single divergent demand suffices for divergence. All demands must halt for a positive answer.
3. [Quick search](../sweep_prove.py) tries the through-44 index, the pair model, a closure counter, application tables and small-context flow. It increases the call-table budget from 450 to 3,000 and head-counter work from 600 to 12,000. Open full goals use one enclosing binder for closed lookup.
4. [Deeper search](../sweep_finish.py) uses a [C++ flow search](../sweep_flow.cc) over context lengths 0–5 and two policies. Every positive proposal has to replay in the Python analyzer before acceptance. The remaining selection includes weight, fixed iterates, branch words, delayed arguments, stack bounds, right applications, stack grades, hoisting, grammars, strict and optional returns. The script gives the order, limits and eligibility checks. Some expensive historical methods are omitted.
5. [Reconciliation](../sweep_archive.py) checks explicit older records and reruns the paired filter on their inputs and on all independent misses. Only two implications transfer an answer between modes. Weak-head divergence implies full divergence, and full normalization implies weak-head termination. At 48 bits these settled another 1,011 full and 217 head questions respectively.

### Which ideas helped at 48?

The first successful rule on a **distinct reduced goal** gets credit. This depends on order and budget. It cannot establish subsumption. In particular the newer methods below ran after the cheaper ones failed.

| Rule or group | Head wins | Full wins |
|---|---:|---:|
| Deeper flow, all contexts | 9,632 | 43,455 |
| Weight | 2,760 | 3,797 |
| [Optional returns](127-optional.md) | 2,365 | 3,995 |
| Stack grade | 508 | 1,403 |
| Strict returns | — | 1,754 |
| Wrapper grammars | — | 812 |
| Hoisting | — | 441 |
| Right applications | — | 365 |

The optional-return prover was developed on [six 46-bit examples](127-optional.md). Here it succeeds on thousands of goals at a size beyond its development set. At the other end, the final 12,111 open full inputs at 48 contain 11,927 distinct demands. Simple deduplication alone has little left to offer there. These counts include every demand of an unresolved conjunction, even a sibling already proved.

## Timing the original programs

We counted ordinary call-by-name β-contractions on the original input. Timing the simplified goal instead could erase almost all of the work. [Pass one](../sweep_times.py) uses 12,000 closure-machine iterations on independent head halts left by the filter, keeping the ten largest measured times and checking a substitution DAG when available. [Pass two](../sweep_extra_times.py) tries affine maps on every remaining known head halt in those residuals, including answers transferred from full normalization. It checks decimal intervals and final digits against exact integer arithmetic. Empty timing results leave the halting proofs intact.

| Bits | Closure measurements / attempts | Largest digits there | Additional timings / attempts | Largest digits overall |
|---:|---:|---:|---:|---:|
| 45 | [1,517 / 1,517](../results/sweep/times45.json) | 114 | [3 / 10](../results/sweep/extra45.json) | 114 |
| 46 | [3,943 / 4,026](../results/sweep/times46.json) | 78 | [16 / 137](../results/sweep/extra46.json) | 155 |
| 47 | [6,615 / 6,693](../results/sweep/times47.json) | 249 | [46 / 158](../results/sweep/extra47.json) | 607 |
| 48 | [13,388 / 13,503](../results/sweep/times48.json) | 259 | [205 / 332](../results/sweep/extra48.json) | 19,730 |

The largest time found in this sample belongs to

```text
010001101000010101100001100000011100111010100010
```

Write $C=\lambda f x.f(f x)$, $A=\lambda y.y C$, $I=\lambda z.z$ and $F=\lambda x.x A x I$. The program is $(\lambda x.x x) F$. Its step count begins `15910629317655730137` and ends `59984836644273975613`. [Affine timing](../affine.py) uses 91 maps. [Full normalization](../call_table.py) takes a table of 94 distinct calls. **Neither timing pass proves maximality.** We skipped the easy filter successes, could not time every known halt, and have open programs. This is weak-head time, separate from normal-form size in BBλ.

## Data and replay

The [archive](../results/sweep/) uses one set of files per exact size. `openN.csv` contains the union, with zero-padded inputs and a space-separated list of demands for each unresolved mode. `headN.hex.gz` and `fullN.hex.gz` store every source surviving that mode's filter, in numerical order, with the **independent** verdict before reconciliation. Pad hexadecimal inputs back to $N$ binary digits. `*.goals.gz` gives the binary demand, verdict and first successful rule, or `-`. `summaryN.json` contains counts and SHA-256 digests of the decompressed streams. These files are a separate experiment alongside the through-44 lookup database.

From the repository root with Python 3.11+ and a C++17 compiler with OpenMP, check the published files without enumerating billions of inputs.

```sh
python3 -m unittest test_sweep test_reverse_iterates test_identity_layers test_survey test_lookup
python3 sweep_check.py 45 46 47 48
python3 sweep_times.py 45 46 47 48
python3 sweep_extra_times.py 45 46 47 48
```

The [audit](../sweep_check.py) checks every ledger digest and population, replays a sample per successful rule (every 500th, beginning with the first), regenerates the demands of every independent miss and every 500th residual, and reconstructs each final CSV byte for byte. Use `--stride 1` to replay all residuals and solved goals. The default audit was run on all four sizes. The [32-bit test](../test_sweep.py) compares the actual sets from partitioned and unpartitioned enumeration and both filters, then does a complete residual replay. These are computational checks of research code, with no independent proof-assistant verification.

To regenerate a size from scratch, dedicate a fresh scratch directory to this checkout. For example, try two chunks, then resume the entire size. The 48-bit working directory occupied about 1.4 GiB here.

```sh
python3 chunk_scan.py 48 build/sweep/scan48 --only 0 1 -j 2
JOBS=5 ./replay_sweep.sh 48 build/sweep
diff build/sweep/archive/open48.csv results/sweep/open48.csv
```

Repeat with 45, 46 or 47 in the script. The [driver](../replay_sweep.sh) reuses completed chunks, per-chunk reductions and quick-search batches. Rerun it with unchanged source and data after interruption. Start afresh after changing dependencies. The deeper pass restarts per invocation.
