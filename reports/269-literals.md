# Row 404 changes the leaders at 48 and 50 bits

*Lambweh note 269 · [All 39 decisions](../results/archive50/hits269.csv) · [Replay](../round269.py) · [48-bit open list](../results/archive50/remaining48_269.csv) · [50-bit open list](../results/archive50/remaining50_269.csv)*

**All 88,431,315 closed BLC terms through 50 bits with a literal Church numeral of index at least two now have full-normalization verdicts in the archive.** Two of the last ten at 48 bits beat the previous 48-bit leader. One even displaces the 50-bit triple square.

    010001011010100000010101110000001110011101010110
    (λu.u u u) X      X = λx y.x D y x      D = λf z.f (f z)

This is [48-bit row 404](264-binary.md). Its [50-bit copy](../results/archive50/hits269.csv) is row 459, obtained by adding a single unused outer lambda, or two zero bits at the front. We use full β-normalization without η and score the unshared BLC output. The numbers 404 and 459 refer to one-based rows of the older rankings lists, before filtering.

## What makes 404 special?

The three copies of X act on one another. Put $x_i=X^{[i]}D$. The computation reaches a call involving **$x_{65537}$**. The rule for applying $x_i$ to a block of $x_j$ depends on their residues modulo four and two boundary cases. [Note 264](264-binary.md) proves the table, the exact output formula and termination for every positive even Church seed in place of D. [Note 264c](264c-discovery.md) gives a program that infers the period and table from the block equation.

Each group of four successive operators supplies two new levels of iteration. Set $G_0(x)=x^2$ and $G_{i+1}(x)=G_i^{[x]}(2)$, with brackets denoting iteration. The output of 404 is at least **$G_{32768}(2)$ bits**. This is a lower bound, with no assertion that the level is sharp.

Let $N$ denote output bits, $E(x)=2^x$ and $J(x)=E^{[x]}(x)$. Use P for the [46-bit square](202-nested-square.md), T for the [50-bit triple square](258-scoreboard.md), W for 50_ft_lock's 47-bit witness and M for Gustavo Melo's 49-bit witness. The new [three-application cycle](267-cycle.md) and [growth proof](264b-melo.md) give

$$
\begin{aligned}
 2^{N(P)+2} &< N(798) < N(798)+2 < N(T),\\
 J(N(T)) &< G_{32768}(2) \le N(404),\\
 J(N(404)) &< N(W) < N(M).
\end{aligned}
$$

Start with the triple square's entire output length. Exponentiate base two that many times, using the original length at the top. Row 404 still wins. Repeat this experiment starting with 404, and W still wins. The **at most 50 bits** classified leader remains Melo.

## Exactly which questions closed?

| Exact width | New normalizers | Reach λ, no normal form | Never reach λ | Full questions before → after |
|---:|---:|---:|---:|---:|
| 48 | 2 | 2 | 6 | 898 → 888 |
| 50 | 6 | 11 | 12 | 3,897 → 3,868 |

The ten padded copies all reach a lambda. Eight fail to normalize under it. The 39 verdicts thus represent **29 sources after removing these copies**.

| Method | 48-bit rows | Additional 50-bit rows |
|---|---|---|
| [Period four, seven-state model and two block inductions](264-binary.md) | 297, 355, **404**, 891, 948, 1161 | |
| [Addition on indices and strict returns](265-constants.md) | | **1851**, 2100, 2152, 2568, 2700, 2732, **3203**, 3309, 3742 |
| [Four recursive classes below a rigid head](265b-classes.md) | 717 | |
| [Number of operands needed to force a call](266-blocks.md) | 218 | 2182, 3515, **3609**, 3879, 3900, 4179, 4717 |
| [Three applications restore a numeral](267-cycle.md) | **798** | |
| [Multiset order and returns through pushers](268-pushers.md) | 532 | **3657**, 4136, 4306 |

Bold rows normalize. The four additional 50-bit normalizers all score below T by the cited bounds. [Note 207](207-archive.md) ranked the earlier 19,198,738,350 classified normalizers at 48 bits. Intervening decisions at that width through [note 263](263-ranking.md) were negative. The two new positives make **19,198,738,352**. At 50 bits the [previous ranking](263-ranking.md) covered 67,618,483,069 normalizers, giving **67,618,483,075** now. This proves unique leadership among classified sources at each length and, in particular, among all sources with the specified literal at each of those two lengths.

## Coverage and limits

A literal is a complete subtree, even if execution never demands it. Up to 50 bits the eligible Church numerals have sizes $5j+6$ for $2\le j\le8$. [The complement recurrence](204-archive47.md#padding-as-a-way-to-transfer-an-exhaustive-comparison) counts terms avoiding those subtrees. Subtracting from the unrestricted syntax count gives the second column. The third column counts unresolved full questions across **all** terms at that width. The two head columns partition those unresolved questions only.

| Exact bits | Contain literal | Full open | Reaches λ | Head open | Largest classified output comes from |
|---:|---:|---:|---:|---:|---|
| 44 | 972,299 | 1 | 1 | 0 | [Four copies of L](192-score44.md) |
| 45 | 1,712,425 | 1 | 1 | 0 | [Padded 43-bit winner](197-audit.md) |
| 46 | 3,377,773 | 5 | 4 | 1 | [Nested square P](202-nested-square.md) |
| 47 | 6,070,339 | 3 | 2 | 1 | [50_ft_lock W](206-benchmark49.md) |
| 48 | 11,834,798 | 888 | 489 | 399 | [404](264-binary.md) |
| 49 | 21,600,213 | 489 | 280 | 209 | [Gustavo Melo M](211-runtime49.md) |
| 50 | 41,784,125 | 3,868 | 2,378 | 1,490 | [404 under λ](264b-melo.md) |

Through [43 bits](score43.md) the full archive has no open cases. Across all widths there are now 5,255 open source strings. Removing 898 direct copies leaves 4,357. **None contains the specified literal.** A program can still synthesize numerals during evaluation. This restriction does not settle the unrestricted BBλ values.

## Reproduction and trust

Run `python3 -B round269.py` from the repository root with Python 3.11 or later. It runs the finite checks in all eight linked notes, matches by BLC, propagates padding, verifies coverage and compares all three new ledgers byte for byte. Run `python3 -B synthesize264.py` to print the discovered table. The preceding [archive replay](263-ranking.md#replay) is separate.

These are computer-assisted mathematical results using existing census data, handwritten proofs and executable finite checks. No new Lean certification or external priority claim is implied. The proofs of size compare actual terms, even if a future archive finds a still larger normalizer.
