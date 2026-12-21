# Ask the closed census about any program through 50 bits

*Lambweh note 142 · An optional extension to [the two-project reader](76-lookup.md)*

The 45–50 bit censuses have **142,055,154,636** inputs. All but a small fraction have answers that are cheaper to recompute than to store. The new reader runs the two bounded native tests on just the requested input and looks up the harder questions in **51,045,599 bytes** of compressed data.

## Try it

In the repository root on Linux with Python 3.11+ and g++ with OpenMP support, run

    python3 build_lookup50.py
    python3 lookup.py --through50 0100011010000001011100001111001011110001101010
    python3 lookup.py --through50 --stdin < programs.txt

The input file takes one closed BLC term per line. Keep leading zeros. Each result is one JSON object. The first example is [the 46-bit wrapper](139-eta.md). It returns a lambda in two steps, then fails full normalization. The default CLI may also make elementary deductions such as removing an unused binder.

For repeated lookups, keep the same handle open.

```python
from lookup import Index

with Index(through50=True) as db:
    answer = db.lookup("0100011010000001011100001111001011110001101010")
    print(answer["head"], answer["full"], answer.get("head_steps"))
```

* `head` asks if call-by-name evaluation ever exposes a lambda. `full` asks if a β-normal form exists, including under lambdas, without η. Each answer is `halt`, `diverge` or `unknown`.
* `head_steps` and `normal_order_steps` measure unshared β contractions from the original source. `nf_bits` measures the unshared BLC output. These fields appear when the fast passes obtain them directly. A missing measurement is different from zero. The [guided examples](146-curiosities.md) include huge terminating computations.
* `head_clock` gives a saved measurement from the [timing panels](135-through50.md) when available. `decimal` is an exact string. For intervals, multiply both `lower` and `upper` by $10^{\mathrm{exp}}$. The record includes the number of decimal digits and the last twenty digits.
* `sweep` identifies the two stages that supplied the independent sweep entries. `follow-up` denotes a question from the original open files, including questions that remain open. `evidence` also tracks merged results, such as a full success implying a weak-head success.
* The optional Church Growth companion still supplies its own columns within its own [coverage](76-lookup.md). The closed extension does not extend the Church computation. For example, `always` may be `unknown` even for a term with a known normal form.

The library keeps `Index()` independent of these latest results, so historical proof searches can run without reading their own output. `Index(through50=True)` also loads `results/swarm/decisions.csv` when present. Its rows must include `input,mode,verdict,method`. A conflicting verdict raises an exception at lookup. Pass `swarm=None` to freeze the results after [note 140](140-doubling-pairs.md), before these additional decisions. SQLite overlays remain separate and opt-in. The build directory contains a local native library and index. Rebuild when changing machine or updating source ledgers, then reopen the handle.

## How can the data be this small?

1. Parse the entire source as a closed term. For lengths through 44 use the existing exact file. For lengths 45 through 50 [the helper](../lookup50.cc) reconstructs the native syntax tree using the original parser. Every binder and application contributes one node, with shared entries for variables. This matches the allocation budget during enumeration.
2. Run [the original census](../census.cc) on that tree, with 128 contractions and 4,096 units of work. Success settles both modes and gives the output size and normal-order length. An extra head pass measures the cost to the first lambda.
3. On a miss, run [the original filter](../filter.cc) in both modes. It has a budget of 200 contractions and 10,000 work units per attempt with a possible retry after simplification. A simplified success retains the output size, but we withhold the step count because the computation changed. Divergence codes identify a productive prefix, a pump or a recurring demand.
4. Only filter code 1 needs a stored answer. The key is $((2+m)2^n)+x$ where $m=0$ for head or $1$ for full, $n$ is the exact length and $x$ is the numeric source. This distinguishes both modes and every leading zero. The [reader](../lookup50.py) binary searches a directory, decompresses one 16 KiB page on a cache miss, and binary searches its sorted 64-bit records. The low three bits encode the verdict and a follow-up flag. A missing expected key is an error. A stored unknown is a valid result.
5. Merge the earlier specialist results and apply the two implications from [the sweep](130-sweep.md). Results added since the snapshot must be consistent. The facts that a term reaches weak head and that a term has no full normal form can both hold.

The [builder](../build_lookup50.py) checks the source-stream digests and counts for all **21,140,795** residual entries. It reconstructs the earlier open rows from graph proofs, reduced-goal verdicts, η transfers and doubling pairs, requiring the six final CSVs to agree. Assembling this lookup does not independently establish each decider's soundness. For proof replays see [the sweep audit](135-through50.md) and [the follow-up replay](137-thin.md).

## Checks and timings

    python3 -m unittest test_lookup50 test_lookup test_thin
    python3 audit_lookup50.py
    python3 audit_lookup50.py --swarm

On tiamat the build took 34 seconds using the checked-in evidence. [The audit](../audit_lookup50.py) queried all 108,023 original open programs, verified earlier known fields and recovered exactly the 14,306 open programs from note 140 with their respective verdicts. The tests also compare measured costs and sizes with substitution-based evaluation on a seeded sample. The second audit includes [the later 4,349 answers](143-swarm.md) and reproduces all six updated lists with 11,016 open programs. No new census enumeration was required.

[Measurements](../results/lookup50-bench.json) are mean process CPU microseconds per `db.lookup` call including parsing, excluding construction of the index and input generation. Each random panel has 5,000 uniformly sampled grammar ranks with replacement. The harder panel uses every source of that length in the original open CSV. Both exclude the Church companion and later contributions.

| Bits | Random | Earlier open programs |
|---:|---:|---:|
| 45 | 12.28 | 136.45 |
| 46 | 12.27 | 136.03 |
| 47 | 12.32 | 133.69 |
| 48 | 12.54 | 131.78 |
| 49 | 12.76 | 130.23 |
| 50 | 13.05 | 131.35 |
