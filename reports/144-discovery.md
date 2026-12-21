# How difficult is a tiny program?

*Lambweh note 144 · 2,094 questions and nine independent searches*

[Download the offline explorer](https://github.com/rain-1/lambweh/raw/master/results/discovery/explorer.html) and open it locally. Try switching off lazy flow, then search for `pairs`. The first experiment removes a method with broad coverage. The second isolates a small group of proofs that nobody else in the panel can reproduce within budget.

**One program takes 1,837,807,598 ordinary β steps to produce 70 bits.** The closure counter finishes it with just 228 memo entries. To find it in the explorer, search for `35fc4fedb806de6a`.

    01000110100001100001100110011001011000100110001110

A useful benchmark has to separate the cost of executing a term, the size of its output, and how hard it was for a particular algorithm to settle the question. We report all available measurements without converting one unit into another.

## Try a new prover

1. Give it only [tasks.csv](../results/discovery/tasks.csv). Each row contains an ID, an exact closed BLC input including leading zeros and a mode. `head` asks for a lambda by call-by-name evaluation. `full` asks if there exists a β-normal form. Neither uses η.
2. Return a CSV with columns `id,answer`. Use `halt`, `diverge` or `unknown`. Missing answers count as abstentions. Duplicate or foreign IDs are errors.
3. Run `python3 discovery_bench.py --score answers.csv`. The grader separates agreements, conflicts, proposed solutions to previously open questions and unanswered rows. A proposed answer needs its own evidence.

Do not use the census reader as a competing prover. [The frozen references](../results/discovery/reference.csv) and reason for selection are separate. The IDs are the first 16 hex characters of SHA-256 on the ASCII concatenation of mode and input, with uniqueness checked. The public panel is for regression and comparisons. For learning experiments keep related programs together across splits, including overlapping neighbourhoods and equivalent reduced goals.

| Panel | Questions | Selection |
|---|---:|---|
| Local edits | 638 | A central term and nearby programs in both modes |
| Proof ledger | 1,111 | Up to 32 closed goals per method, mode and answer from [the earlier passes](137-thin.md) |
| Applications | 60 | Five named functions on Church inputs zero through five, both modes |
| Open | 285 | Up to 24 previously unanswered source questions per mode per size at 45–50 bits |

Selection uses increasing SHA-256 of the bits within each group. Identical mode and input pairs enter only once. The open panel uses the [note 140 snapshot](../results/thin/). The 44-bit mystery contributes one additional unknown reference on the local panel. Later proofs leave these labels frozen to measure progress.

The application labels come from the published domain results for [the odd-input failure](https://github.com/rain-1/church-growth/blob/main/reports/139-odd.md), [the exceptional zero](https://github.com/rain-1/church-growth/blob/main/reports/126-zero.md), [the feedback program](https://github.com/rain-1/church-growth/blob/main/reports/159-fast-growers.md), [iteration of transformers](https://github.com/rain-1/church-growth/blob/main/reports/162-transformers.md) and [the first shape failure at 122](https://github.com/rain-1/church-growth/blob/main/reports/92-122.md). These are ordinary closed applications. A failure to produce a literal numeral alone would not prove divergence.

## What changes in two bits?

The [atlas](../results/discovery/atlas.csv) includes every valid two-flip neighbour of 37 seeds. Six are the mystery and those five functions. The other 31 are [the archived Church Growth frontier](../results/discovery/church41.csv) from [before round 19](https://github.com/rain-1/church-growth/blob/23ef4a71b8329b1c4c01e2efe300999fe1eeaa48/results/41/frontier.csv). Altogether there are 1,981 rows and 1,974 distinct terms including the seeds. A term can be close to two seeds. The benchmark includes all the mystery's neighbours and samples at most two per combination of head, full and strict numericality answers for each other seed.

Of the **1,481 distinct neighbours** of the 31 frontier programs, 212 always produce numerals. One of those 212 has no β-normal form by itself, yet [acts as the identity on every numeral](145-numeral-identity.md). The atlas uses the Church companion after [round 19](https://github.com/rain-1/church-growth/blob/main/reports/166-through50.md), so eleven former frontier seeds now have counterexamples.

## Reading the measurements

[Attempts](../results/discovery/attempts.csv) contain one row for every method and task. The [matrix](../results/discovery/matrix.csv) counts how many methods could answer each. Search never stops at the first win. All 1,314 answered reference questions agreed with the archive. There were 494 misses on known questions and five proposals on unknowns. [Portfolio analysis](147-coverage.md) checks all method combinations and tests a tempting simplification on a second corpus.

| Method | Budget or policy | Units on success | Auxiliary column |
|---|---|---|---|
| Direct | 3,000 closure transitions for head or 3,000 memo tasks and nodes for full | Completed entries | Weak-head cost for full |
| Shared | Policy 208, 1,100 nodes | Interned nodes | Cycle length, zero for success |
| Iteration | 180 per policy | Judgments | Invariants |
| Probe order | Quick shortlist | Probes | |
| Control flow | Depth 2, forwarding, budget 2,000 | States or sites | |
| Bounded environments | Stack 1, depth 4, forwarding, 1,250 facts | States | Environments |
| Indexed | [Symbolic laws](17-indexed.md) | Entry steps | Lemma |
| Doubling pairs | [Three checks](140-doubling-pairs.md) | Sum of entry steps and check lengths | Indices |
| Lazy flow | [First policy list](138-lazy-flow.md), 13,000 events | Active cells | Policy |

`steps` is the original unshared β count and `nf_bits` is unshared BLC size, only where the direct method measured them. `units` measures a different object per algorithm. It is not a minimal certificate size. `cpu_ns` records process CPU time per Python invocation on tiamat. The batched C++ lazy search has no per-case CPU estimate. Its 60-bit parser bound including any wrapper excludes 35 application questions, marked `skip`. Unknowns include resource limits.

## Reproduction

From a checkout with the [Church companion](76-lookup.md) installed, use a separate output directory to avoid changing historical timings.

    python3 discovery.py --out build/discovery
    cmp build/discovery/tasks.csv results/discovery/tasks.csv
    python3 discovery_bench.py --out build/discovery
    cmp build/discovery/matrix.csv results/discovery/matrix.csv
    python3 -m unittest test_discovery test_discovery_cover test_discovery_explorer

The benchmark reads the frozen tasks and references in `results/discovery`. Regenerate the standalone viewer from the published measurements with `python3 discovery_explorer.py`. The analysis is experimental. The panel was deliberately enriched with hard cases and earlier successes of some of these same algorithms.
