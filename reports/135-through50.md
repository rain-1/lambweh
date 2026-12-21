# Closed programs at 49 and 50 bits

*Lambweh note 135 · The [48-bit census](130-sweep.md) extended by 104,068,210,552 programs*

We enumerated every closed program of these two exact sizes. After the [closure-family follow-up](133-graph-sweep.md), we have both verdicts for **104,068,125,381** programs. **85,171** still lack at least one answer under these budgets. The combined enumerations through 50 bits now cover **145,448,015,544** programs.

## Where to start

Download the compressed CSVs below for the remaining inputs after both passes. Each row gives the source with leading zeros preserved, both verdicts, and the reduced goals for each open question. The weak-head question asks whether call-by-name evaluation ever exposes a lambda. Full normalization asks whether a β-normal form exists, reducing under lambdas too. No η steps. Exhausting a budget leaves the question open.

| Size and remaining inputs | Population | Head open | Full open | Both open | Either open |
|---|---:|---:|---:|---:|---:|
| [49 bits](../results/sweep/remaining49.csv.gz) | 36,140,122,614 | 6,853 | 25,821 | 5,589 | 27,085 |
| [50 bits](../results/sweep/remaining50.csv.gz) | 67,928,087,938 | 14,701 | 56,029 | 12,644 | 58,086 |

| Bits | Head halts | Head diverges | Fully normalizes | Full diverges |
|---:|---:|---:|---:|---:|
| 49 | 36,098,329,169 | 41,786,592 | 35,980,627,088 | 159,469,705 |
| 50 | 67,848,451,292 | 79,621,945 | 67,618,466,135 | 309,565,774 |

At 50 bits, 43,385 programs return a lambda but have an open full question. Another 2,057 are known to diverge in full normalization while weak head remains open. These are useful separate targets for proving divergence under binders and studying head behavior.

## Comparing the proof searches

The [partition proof and budgets](130-sweep.md) carry over unchanged. We checked all 128 chunks per size against their grammar counts before pooling the residuals. The paired filter now accepts sizes through 50. For continuity the ledger files record the original search first. We ran the graph algorithm separately on the resulting open programs. Ordinary lookup through 44 bits remains a separate database.

| Bits and baseline summary | First pass misses | Head after filter | Distinct head goals | Full after filter | Distinct full goals |
|---|---:|---:|---:|---:|---:|
| [49](../results/sweep/summary49.json) | 160,397,676 | 706,939 | 257,486 | 4,705,507 | 1,388,449 |
| [50](../results/sweep/summary50.json) | 311,535,668 | 1,390,760 | 494,617 | 9,396,865 | 2,638,767 |

Deeper flow closed 18,571 head and 92,109 full goals at 49, then 36,690 head and 186,209 full goals at 50. [Optional returns](127-optional.md) closed 4,487 head and 8,360 full goals at 49, then 9,284 head and 18,731 full goals at 50. These are first successes on distinct goals in a fixed order. They do not measure independent coverage.

| Bits and baseline inputs | Open before graph | New head decisions | New full decisions | Distinct programs settled |
|---|---:|---:|---:|---:|
| [49](../results/sweep/open49.csv) | 27,335 | 59 | 242 | [250](../results/sweep/graph49.json) |
| [50](../results/sweep/open50.csv) | 58,610 | 124 | 504 | [524](../results/sweep/graph50.json) |

The two mode columns overlap. The new proofs at 50 consist of 467 recurring families, 47 inductions and ten loops. Each certifies divergence on an original source. All certificates replayed, including the additional check that a claimed weak-head proof never opens an unapplied lambda.

## Weak-head timing

The [two 49-bit programs](134-fixed-clock.md) with the longest measured wait both return the same six-bit constant. Their step counts have **2,295,533,577,842 digits**. A separate recurrence on two coefficients predicts their common cost. These programs were easy enough for the full application table and defeated the initial head counter.

At exactly 50 bits, another pair ties at **166,109 digits**. Put $B=\lambda x y.x(\lambda z.z^4 y)$ and $I=\lambda z.z$. The sources $(\lambda b.b\,b\,b)\,B\,I$ and $(\lambda b.b\,b\,b\,I)\,B$ both take one step to $B\,B\,B\,I$. Their exact integer costs agree. Each has a full normalization proof with 94 distinct calls.

| Bits | Closure timings / attempts | Further affine timings / attempts | Known residual halters still untimed |
|---:|---:|---:|---:|
| 49 | [33,950 / 34,167](../results/sweep/times49.json) | [222 / 481](../results/sweep/extra49.json) | 259 |
| 50 | [71,697 / 72,990](../results/sweep/times50.json) | [462 / 1,818](../results/sweep/extra50.json) | 1,356 |

We timed original sources left by the head filter. The second pass includes answers transferred from full normalization. [Timing replay](../sweep_extra_times.py) checks each affine interval against exact integer arithmetic except for the two 49-bit giants, where directed Decimal arithmetic and a wider window agree. These are sample maxima for exact sizes. The 49-bit pair remains the longest wait we measured across the two sizes. Unresolved programs, untimed halters and programs settled by the initial filters prevent claims of maximality. Weak-head steps are separate from BBλ normal-form size.

## Reproduction

Run from the repository root with Python 3.11+ and a C++17 compiler with OpenMP. To audit the published results, run

```sh
python3 -m unittest test_sweep test_sweep_graph test_fixed_clock
python3 sweep_check.py 49 50
python3 sweep_graph.py 49 50 --export build/after-graph
for n in 49 50; do
  gzip -dc results/sweep/remaining$n.csv.gz | cmp - build/after-graph/remaining$n.csv
done
python3 sweep_times.py 49 50
python3 sweep_extra_times.py 49 50
```

The baseline audit checks every stream digest, rederives every independent miss and samples the successes by rule. It replayed 3,260 successful goals at 49 and 6,151 at 50. It reconstructed the baseline open CSVs byte for byte. Set `--stride 1` on `sweep_check.py` for a complete residual replay. The full census itself requires regenerating the chunks. We have no proof-assistant verification of the census.

```sh
JOBS=6 ./replay_sweep.sh 49 build/through50
JOBS=6 ./replay_sweep.sh 50 build/through50
```

Use a fresh scratch directory per checkout. Interrupted runs can reuse completed census chunks and quick-search batches. For these results, goal extraction followed completed chunks while the census was running. The sequential driver uses the same algorithms and budgets.
