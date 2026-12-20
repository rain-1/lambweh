# Four nested returns share one 22-parameter pattern

*Lambweh note 101 · Symbolic families inside the last 44-bit holdout*

    01000110100001100110000111000000111100111010

Consider full β-normalization N, under lambdas, without η. The program reaches weak head in 16 steps. **Full normalization remains open.** [Note 41](41-head-projection.md) gives its first variable head and [note 55](55-sibling-obligations.md) identifies 80 further heads with identical first fourteen arguments down the last-child path. Here we replace that concrete calculation by four families with arbitrary arguments. The longest family needs just **75 closure records and 31 holes** to specify its input.

## The finite theorem

The exact four patterns P₂, P₈, P₂₆, P₈₀ are the `pattern` arrays in the [saved data](../results/graph-profile.json), under the last checkpoint's `returns.rules`. In each array the last record gives the root. Positive references count records from one, zero is a rigid variable and negative references are holes. A record is a code and a list of children. Null code is application. Otherwise the code is a de Bruijn lambda, with singleton lists for lambdas, pairs for applications and index zero innermost. The children fill its free indices in increasing order.

Plug arbitrary closures into holes, consistently at repeated occurrences. Closures may use external rigid variables. They cannot capture future binders. We identify opened rigid names as in [note 99](99-graph-bank.md), which preserves every β position and syntax size. Equality below is in this representation.

Expose a variable head, record all arguments, and continue at the last one. For each width w, every instance of P_w admits w such descents. At each head there are fifteen arguments. **The same fourteen expressions B₁, …, B₁₄ occur first at every descent.** Even across widths, this tuple is identical up to renaming its 22 holes. Every one of those holes occurs again in the final suspended child E_w. The remaining holes occur in E_w alone when comparing these two outputs.

| w | Input records | Free holes | Shared | Only in E_w | β cost b | Opened lambdas l |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 50 | 27 | 22 | 5 | 132 | 11 |
| 8 | 58 | 28 | 22 | 6 | 550 | 44 |
| 26 | 68 | 30 | 22 | 8 | 1,856 | 145 |
| 80 | 75 | 31 | 22 | 9 | 5,796 | 448 |

Moreover each larger pattern **symbolically** contains three copies of the previous rule, with one separating head between consecutive copies. For example, inside P₈₀ the inputs to descents 0, 27 and 54 are instances of P₂₆. Every copy has the same B tuple. The substitution for each of the 22 shared parameters is therefore fixed once the outer tuple is known, by reading any occurrence of that parameter. The substitutions for the remaining eight parameters need not be fixed. The same test succeeds for every smaller width w inside every larger width at all multiples of w + 1 in range.

For any filling we have the exact criterion

    N(P_w)  iff  N(E_w) and N(B₁) and … and N(B₁₄).

When these hold, write c for ordinary normal-order steps and s for syntax vertices of a full normal form. Then

    c(P_w) = b + w · Σ c(Bᵢ) + c(E_w)
    s(P_w) = l + 16w + w · Σ s(Bᵢ) + s(E_w).

Indeed each exposed head is rigid, so its children normalize independently and are all necessary by confluence. Each contributes its own cost at every occurrence. The head variable and fifteen applications contribute sixteen vertices in addition to the opened lambdas. Applying this argument w times proves the formulas. The last child has no general verdict. For the concrete input, note 55 gives a further reduction using its particular exit.

## How the families were learned and checked

[The learner](../graph_returns.py) starts with one opaque hole for the first sample. When evaluation blocks at that hole, reveal one constructor and give its children fresh holes. Distinct paths into the sample can be generalized independently even if they happen to end at one shared node. Copies made by evaluation keep the same hole. A second run must traverse the requested number of heads without ever demanding the contents of a remaining hole. This makes the replay valid under every substitution, by induction over its transitions.

At widths 2, 8, 26 and 80 this leaves 49, 94, 140 and 185 holes. There are still 2, 4, 6 and 8 distinct symbolic sibling tuples. Equate corresponding sibling positions throughout each block by first-order unification with an occurs check. Apply the substitution to the **input** and repeat symbolic evaluation from scratch. This gives the table. The checker uses structural equality of interned nodes and first-occurrence renaming of holes to compare tuples. It matches shorter inputs against still-symbolic longer runs, substitutes the matches into the shorter outputs and compares every suspended argument and both costs at every head.

To connect this theorem to the bits, name the original fifteenth argument U₀ and its successive last children U₁, U₂, … . Scan the divisors k of 81 for agreement of β and binder counts through the first k − 1 heads of each k-block. Learn the patterns at U₀ only. On the concrete starts U₀ through U₈₀, the four patterns matched precisely 27, 9, 3 and 1 times at multiples of 3, 9, 27 and 81 respectively. Every match replayed the entire output. The widths were selected on this trace and the blocks overlap. These checks establish finite identities. The matches are statistically dependent. U₈₀ exposes **eight** arguments. Extrapolating to width 242 or to an infinite descent would require another proof.

## Why graphs help here

[The profiler](../graph_profile.py) follows individual head contractions from the original bits. The live count includes the rigid marker and reachable records. Pending arguments and the binder count are maintained separately. The unfolded size includes the pending applications and all lambdas. To compute it exactly, count each lambda's local constructors and add the size of each capture times its syntactic multiplicity. For depth, take a maximum using the deepest occurrence of each capture. Both recursions run in topological order.

| Head β steps | Live records | Floor of log₂ unfolded size | Unfolded depth |
|---:|---:|---:|---:|
| 16 | 21 | 9 | 35 |
| 100 | 88 | 17 | 110 |
| 1,000 | 776 | 92 | 854 |
| 10,000 | 7,517 | 841 | 8,132 |
| 100,000 | 74,844 | 8,289 | 80,718 |
| 1,000,000 | 748,055 | 82,784 | 806,583 |
| 1,002,616 | 750,030 | 83,003 | 808,723 |

These are intermediate terms. They do not predict the final normal form or an asymptotic law. At the first variable head there are 129,098 binders. Propagating a bit per argument through the graph shows **277,602 records common to all fifteen children** and only **85 records belonging to just one child**. The last child alone reaches 750,022 records. This is a reason to share work across siblings. Shared syntax alone does not entail shared normalization obligations.

As a second compression experiment, order live records by allocation, encode links relative to the current position except for the first sixteen anchor IDs, and intern adjacent pairs recursively. This gives 20,839 distinct terminal records and 115,038 rules including terminals. Expanding the grammar checks every pointer. Rule counts do not measure bytes or demonstrate a faster evaluator.

## Reproduction

The first command checks the four universal finite statements without running the holdout. The next two regenerate the patterns, test their connection to the original bits and reproduce the measurements.

    python3 graph_returns.py results/graph-profile.json
    python3 graph_profile.py > /tmp/graph-profile.json
    cmp /tmp/graph-profile.json results/graph-profile.json

These are computer-assisted checks using the same Python transition code. The key remaining question is what happens to the tail-only parameters across the two separating heads and the exit. A closed recurrence there would be stronger than agreement of costs alone.
