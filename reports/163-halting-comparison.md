# Which halting algorithms earn their place?

*Lambweh note 163 · [Independent trials](../halting_bench.py) · [Coverage analysis](../halting_cover.py) · [Equal total budgets](../halting_portfolio.py) · [Results](../results/halting/) · [Open-case test](164-lazy-halt.md)*

**Start with lazy evaluation that forgets the shape of completed neutral terms. Pair it with simple typing after reduction. Add symbolic iteration.** These three ideas recover 1,656 of the 1,962 distinct known full normalizers in this comparison. The ten intersection-related methods together recover 1,351. They are especially valuable for explaining *why* something terminates and for certifying the stronger result that every reduction sequence terminates.

All questions here concern existence of a full β-normal form under lambdas for closed BLC terms. A weak-head halt alone is insufficient. We compare positive answers. Divergence proofs are a separate competition. The [width induction](162-width.md) and the [unbounded rank rule](160-triangular-rank.md) have no way to win a positive trial.

## The comparison I would trust most

Select methods on three existing collections with 1,284 distinct positives altogether. Evaluate those choices on 678 different sources from the original sweep. Give each portfolio **40 ms total per input**, split evenly with no borrowing. Pick the best training subset separately for each size. The selection algorithm sees only the training scores and breaks ties by declaration order. The table uses the recorded CPU times to simulate these smaller limits.

| Slots | Selected methods | Training / 1,284 | Other sources / 678 |
|---:|---|---:|---:|
| 1 | Return bounds | 482 | 63 |
| 2 | Return bounds, symbolic powers | 784 | 152 |
| 3 | Those two and simple typing after β passes | 980 | 214 |
| 4 | Those three and lazy closures | **1,089** | **656** |
| 5 | Those four and abstract iteration | 1,083 | **677** |
| 6 | Those five and plain traversal | 1,081 | 677 |

The five-way choice spends up to 8 ms per method. Its last addition loses six training wins and gains 21 test wins. Optimizing on historical discoveries alone strongly favors the methods that discovered them. The poor transfer of the first three choices is a warning against treating a single leaderboard as generality. I would keep the four- or five-way portfolios for screening. The full proof search still matters on the remainder.

With only intersection techniques available, the best training triple consists of parallel proof lifting, shared inference with erasure, and rank transfer. It gets **668 training and 620 test**. On the other sources that beats the selected unrestricted triple by 406. The unrestricted optimizer could have chosen these methods but preferred a different training optimum. The [portfolio file](../results/halting/portfolio.csv) gives every size from one through six. This is a retrospective split. The test sources are distinct strings, can have related reductions, and some were seen while developing the algorithms. There is no claim of a blind external validation.

## A different question. What can each technique reach?

Now give **each** configuration up to 40 ms of thread CPU time per source. Run all columns even after another has succeeded. These are bounded searches with their own structural limits too. Each column gets the original syntax. None gets a reference answer, a previously found proof, or a head start from another method. Union scores can spend more CPU than individual columns.

| Known full halts | Sources | Intersection union | Other union | Both families together | Intersection only |
|---|---:|---:|---:|---:|---:|
| [Discovery](147-coverage.md) | 355 | 305 | 346 | 346 | 0 |
| [Swarm](143-swarm.md) | 527 | 138 | 466 | 466 | 0 |
| Later type discoveries | 402 | 272 | 331 | 337 | 6 |
| Sample of earlier sweep | 720 | 659 | 716 | 716 | 0 |
| **Distinct pooled** | **1,962** | **1,351** | **1,820** | **1,826** | **6** |
| Excluding all 402 type discoveries | 1,560 | 1,079 | 1,489 | 1,489 | 0 |

The 402 comprise 195, 10, 167 and 30 from the successive type searches. Some original searches ran longer, searched several ranks or used other parameters. The sample draws 120 known full halts at each size 45–50 from questions originally open after the sweep, with shuffle seed 163. Forty-two overlap a historical collection. A further 15 known full divergers per size give **90 negative controls**, none accepted. The [panels](../results/halting/panels.csv) preserve overlaps, the [attempts](../results/halting/attempts.csv) contain one row per distinct source. This selection favors difficult programs. It cannot estimate success on uniform BLC.

The intersection columns and the other columns overlap on 1,345 sources. The other methods alone get 475, leaving 136 missed by everyone. At 5 ms per method the intersection union gets 1,192, the others 1,719, the union 1,723. A tighter limit changes both the ordering and which proofs look unique.

## All 26 columns

A win counts a source once per column. Exclusive means every other column missed. The [score table](../results/halting/scores.csv) also gives median successful times, aggregate CPU costs and empirical inclusions.

| Method | Wins | Exclusive | What was attempted |
|---|---:|---:|---|
| cut | 918 | 0 | Lazy closure evaluation with simple-type shortcuts on rigid inputs |
| lazy | 917 | 0 | [Lazy closure evaluation](164-lazy-halt.md) without shortcuts |
| eta_lazy | 915 | 0 | One η pass before lazy evaluation |
| shared | 873 | 0 | Syntax DAG, improvement policy 208, 24,000 nodes |
| stack | 817 | 0 | Memoized normalization and exact size, 200,000 entries |
| trees | 777 | 0 | Interned syntax normalization, 150,000 nodes |
| plain | 769 | 11 | Unshared full traversal, 200,000 β steps |
| transfer | 738 | 0 | Rank bounds in one pass with erasure, 200,000 transitions |
| erasing | 693 | 0 | Compressed rank 24 permitting erasure |
| eta_simple | 642 | 1 | η pass then simple inference after β passes |
| simple5k | 641 | 0 | Simple inference on up to 15 successive terms, 5,000 nodes |
| parallel | 617 | 0 | Same simple target, reconstruct an intersection proof through the passes |
| spine | 610 | 0 | Head reduction and proof expansion with erasure |
| simple | 595 | 0 | Simple inference with 1,000-node intermediate contraction limit |
| iter | 547 | 28 | Abstract evaluation of positive iterates, 3,000 judgments per policy |
| bounds | 545 | 8 | Factored application tables and return bounds, cap 3,500 and depth three |
| eager | 520 | 1 | Eager closure evaluation, 20,000 nodes |
| islands | 498 | 0 | Leave simply typable subterms in place during proof lifting |
| split | 473 | 3 | Keep simply typable redexes intact during proof lifting |
| power | 462 | **214** | [Symbolic Church arithmetic and safe iteration](23-iteration.md) |
| strong | 435 | 0 | Spine inference requiring a proof for discarded operands |
| neutral | 306 | 0 | Linear expressions for neutral slots, 4,000 shapes |
| compressed | 215 | 0 | Shared top-free rank 24 |
| rank | 206 | 0 | Unshared top-free rank 24 |
| tower | 11 | 5 | Induction over families of application stacks |
| symbolic | 2 | 2 | [Rank recurrence for a repeated neutral layer](158-rank-iterator.md) |

The intersection family is parallel, strong, islands, spine, split, rank, compressed, erasing, transfer and symbolic. Plain simple types and simple shortcuts go in the other family. Rank 24 is a single fixed attempt, without the original ladder. A larger rank can be slower because it postpones simple inference. Compressed attempts have 18,000 states and a volume limit of 600,000. Some methods construct explicit proofs as part of search. Others decide first and replay later. η preprocessing uses the positive full-normalization argument of note 23. Nothing here changes the β-normal-form question.

### What gets subsumed?

On these inputs every success of compressed top-free inference is also a success of compressed erasing inference. All 693 erasing wins are found by lazy evaluation, and all 738 transfer wins by plain traversal. All 617 parallel wins are found by simple5k. Proof lifting adds a stronger artifact and incurs time and space costs. The smallest complete portfolio has eleven columns. See [every pairwise difference](../results/halting/differences.csv) and [the exact search](../results/halting/summary.json). The entry in row $A$, column $B$ counts wins of $A$ missed by $B$. Zero is empirical containment under these limits only.

The most productive individual methods are separated by just three wins. The pilot even changed their order. The distinction between lazy evaluation and arithmetic is much larger. Arithmetic has 214 exclusive successes. Picking the three largest individual columns would buy near-duplicates. Exhaustive search over triples instead selects lazy, eta_simple and power. Among the intersection methods the best triple gets **1,342 of 1,351** by combining parallel, erasing and transfer.

### What intersection types buy us

* [The six exclusive wins](../results/halting/only_types.csv) are three split proofs, two symbolic rank proofs and a program solved by both spine strategies. Five have strong proofs. The two symbolic wins are the same iterator under different wrappers.
* [A larger-budget check](../results/halting/scale.csv) tried unshared traversal, exact stack normalization, shared reduction and interned trees with up to two wall seconds each. Traversal recovered the two symbolic cases. Four still resisted all four evaluators. The [49-bit example](149-return.md) among those four cannot have a simply typable β reduct at any budget.
* [Untimed replay](../results/halting/verified.csv) recovered all 14,742 positive method–source pairs. For **757 distinct sources** the type methods give the stronger conclusion that every β reduction terminates. We count top-free proofs, top-free rank checks, symbolic strong inductions and transfer successes without skipped operands. We conservatively give no strong credit for the erasing rank column alone. A finite path to a normal form would leave this stronger question open.

For a concrete goal of deciding as many full questions as possible, I would prioritize sharing, simple typing after reduction and arithmetic. For proof difficulty, keep the rank and width experiments. Even if another method answers the same yes/no question faster, it seldom supplies a minimum rank, a domain-width obstruction or an explanation of what must be duplicated.

## Reproduction

    python3 halting_cover.py
    python3 halting_portfolio.py
    python3 halting_verify.py -j 4
    python3 -m unittest test_halting_bench

The first two use the frozen trials. Verification reruns every positive, including tape checks for the compressed ranks. For a fresh timed run, build the optional through-50 index and use a separate output directory.

    python3 halting_bench.py --out /tmp/halting -j 5
    python3 halting_cover.py --out /tmp/halting --write

Each signed attempt is elapsed thread CPU microseconds rounded up, positive on success within 40,000 µs, negative otherwise. A timer interrupts long work with a small grace period and elapsed CPU determines scoring. Costs can exceed the cutoff on failure. The 5 ms and split-budget scores filter the same trials. The initial pilot used a coarse process clock. All published columns were rerun with the finer thread clock. Timing and implementation details affect close contests. The portfolio search and [larger-budget follow-up](../halting_scale.py) refer to the repository snapshot. These are experiments and executable checks without formal verification.
