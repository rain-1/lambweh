# The triple square leads the 50-bit archive

*Lambweh note 263 · [Reproduce](../replay263.sh) · [125 new decisions](../results/archive50/hits.csv) · [48-bit open list](../results/archive50/remaining48.csv) · [50-bit open list](../results/archive50/remaining50.csv)*

**One 50-bit program beats every other classified normalizer of its exact length.** The triple square was already in the archive with a termination proof. The new result is its place in the ranking.

    D = λf z.f (f z)       L = λx.x D x       S = λx.x L x
    P = (λu.u u) S
    T = (λu.u u u) S
    01000101101010000101100001011000000111001110101010

For closed t let $N(t)$ count bits of the full unshared β-normal form in BLC, without η. Only terms with a normal form score. Write W for 50_ft_lock's 47-bit term and M for Gustavo Melo's 49-bit term. Combining the [exact calculation](258-scoreboard.md#exact-score) and [growth comparison](206-benchmark49.md) gives

$$
 2^{N(P)+4}<N(T)<N(W)<N(M).
$$

In particular, the extra occurrence of u in T beats exponentiating the entire score of the 46-bit nested square with two unused binders. At an **at most 50 bits** budget, Melo remains the largest of the classified witnesses. At **exactly 50 bits**, neither 47 nor 49 can reach 50 by adding unused lambdas. The archive comparison below covers all classified sources at that exact length, including other ways of encoding shorter computations.

## From 67 billion outputs to one

| Count at 50 bits | Full normal form | No full normal form | Unresolved |
|---|---:|---:|---:|
| [Through note 257](259-archive.md) | 67,618,482,994 | 309,600,931 | 4,013 |
| This round | +75 | +41 | −116 |
| Current | **67,618,483,069** | **309,600,972** | **3,897** |

The last row partitions all **67,928,087,938** sources at this length. The argument is a computer-assisted comparison conditional on the archived census and earlier proofs. The 3,897 unresolved terms could include larger normalizers. This leaves the exact value of BBλ(50) open.

1. [Reconstruct the normalizing sources](259-archive.md) from the sweep and later decisions. Size bounds exclude all but [1,483](../results/archive50/50.csv) of the old positives, retaining distinct sources even when they share a goal.
2. [Rank the shortlist](261-bounds.md). The [comparison ledger](../results/archive50/bounds.csv) singles out row 1015 and bounds the other 1,482 strictly below it. A [uniform estimate for three nested iterations](260-search.md#depth-three) contributes 29 of those comparisons. The six appended scores in the ledger belong to the initial accounting.
3. [Recheck the open panel](262-words.md). The 74 further normalizers in the [panel ledger](../results/archive50/panel.csv) all score lower. The 75th is [a one-bit variation of Melo's program](260-search.md#4793-moving-one-reference-to-the-outer-binder). Swapping the innermost reference to the next outer variable leaves a finite sequence of fifteen numerical updates. Its exact score is $5a+32$ in that note's notation.

The same scan found 50 full negatives across two widths. [Stack multiplication](260-search.md#multiplying-the-stack) accounts for 46 of them, including all nine at 48 bits. Three [return laws](260-search.md#three-returns-to-the-same-trap) and [the third copy of F](262-words.md#2055-a-constant-that-releases-the-third-copy) account for the rest. Of the 41 negatives at 50 bits, 27 never reach a lambda. The other fourteen reach a lambda but have no full normal form. At 48 the corresponding split is three and six.

## The new frontier

The head columns partition the **remaining full questions** under call by name. A weak-head answer says nothing on its own about the size of the full normal form. For earlier widths see the [previous scoreboard](258-scoreboard.md).

| Exact bits | Full open | Reaches λ | Head open | Padded from two bits lower | Largest classified output comes from |
|---:|---:|---:|---:|---:|---|
| 43 | 0 | 0 | 0 | 0 | [mxdys](score43.md) |
| 44 | 1 | 1 | 0 | 0 | [Four copies of L](192-score44.md) |
| 45 | 1 | 1 | 0 | 0 | [43-bit winner under λ](197-audit.md) |
| 46 | 5 | 4 | 1 | 1 | [Nested square P](202-nested-square.md) |
| 47 | 3 | 2 | 1 | 1 | [50_ft_lock W](206-benchmark49.md) |
| 48 | 898 | 491 | 407 | 5 | [P under λ](207-archive.md) |
| 49 | 489 | 280 | 209 | 3 | [Gustavo Melo M](211-runtime49.md) |
| 50 | 3,897 | 2,391 | 1,506 | 898 | [Triple square T](258-scoreboard.md#exact-score) |

There are 5,294 full questions, or 4,386 after removing 908 direct unused-binder copies. In particular every remaining 48-bit problem has a 50-bit copy. A solution at 48 settles two full questions. The 47-bit cases are unchanged.

**A smaller target.** The number of open programs containing a literal Church numeral $C_j$ with $j\ge2$ fell from 114 to 29 at 50 bits and from 19 to ten at 48. The ten all have 50-bit copies. This leaves nineteen new 50-bit sources in this class after stripping those copies. Here are all 29 by one-based row of the [unfiltered 50-bit rankings](../results/rankings/remaining50.csv).

    263   344   400   459   604   768   848   962  1046  1330
    1851 2100  2152  2182  2568  2700  2732  3203  3309  3515
    3609 3657  3742  3879  3900  4136  4179  4306  4717

The filter is syntactic. A program with no literal numeral can still construct an iterator at runtime. There is no upper bound here on the scores of the unresolved terms.

## Replay

Use Python 3.11 or later with [Church Growth at commit 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1). Run from the Lambweh repository root. Supply the Church Growth path as the first argument.

~~~sh
./replay263.sh ../church-growth
# Also regenerate the shortlist from the saved sweep streams with two workers
REBUILD=1 ./replay263.sh ../church-growth
~~~

Both modes check the population joins, regenerate the bound and panel ledgers and compare them byte for byte. [The final join](../round263.py) checks for overlaps between the new methods and verifies the updated full lists and padding links. The original enumeration is reused. The scripts check the finite parts of the proofs, with mathematical arguments in the notes. This comparison has no new Lean formalization.
