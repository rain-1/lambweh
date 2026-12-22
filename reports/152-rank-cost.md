# A cheap high rank and an expensive low rank

*Lambweh note 152 · [The inference algorithm](151-ranks.md) · [Proof composition](../rank_compose.py)*

We found a 178-node proof for a rank-15 term. One rank-four term gave us a 3,732-node proof. Rank measures a particular kind of difficulty, the depth at which independent types must be supplied. It leaves open how many uses we have to accommodate and how effectively we can share them.

## The archive

We started from the 442 distinct strong certificates of [note 148](148-intersections.md) and two more from [note 150](150-paths.md). All 444 old proofs attain the minimum rank in this calculus. We reconstructed 441 by fresh inference. On the other three the algorithm ruled out every smaller rank but ran out of resources at the successful rank itself. The earlier certificates then supplied the matching upper bounds, at ranks 9, 9 and 11. Two of these three are the return map from [note 149](149-return.md) and its wrapped copy.

| Minimum rank | Programs | Median proof nodes | Largest proof | Largest domain |
|---:|---:|---:|---:|---:|
| 0 | 1 | 16 | 16 | 1 |
| 2 | 111 | 31 | 49 | 5 |
| 3 | 107 | 52 | 413 | 40 |
| 4 | 108 | 53 | 3,732 | 358 |
| 5 | 26 | 75 | 3,519 | 376 |
| 6 | 26 | 35.5 | 156 | 16 |
| 7 | 20 | 65.5 | 154 | 10 |
| 8 | 24 | 97.5 | 283 | 34 |
| 9 | 6 | 345 | 4,760 | 39 |
| 10 | 4 | 99 | 126 | 11 |
| 11 | 3 | 155 | 415 | 39 |
| 12 | 3 | 4,808 | 4,811 | 20 |
| 13 | 2 | 156.5 | 166 | 10 |
| 14 | 1 | 93 | 93 | 8 |
| 15 | 2 | 186.5 | 195 | 12 |

Measured on the selected proof per source, Spearman correlation with minimum rank is **0.4490 for node count and 0.3923 for maximum domain width**, using midranks for ties. The counts measure the hash-consed proof graph, with fresh proofs preferred where inference succeeded. Only rank is minimized. These are selected difficult examples, and the highest ranks have very few observations. The new holdouts are outside the table. One of them uses a domain of width 1,440 at rank five.

## Two families pulling apart

Work in pure β reduction with $I=\lambda x.x$ and $D=\lambda x.xx$. Write $T_0=o$ and $T_{i+1}=\{T_i\}\to T_i$. The following are claims about the specific rank calculus and the visit counter of [note 151](151-ranks.md).

**Increasing rank, linear work at the successful rank.** Let $A_n$ be $n$ copies of $I$ associated to the left, followed by $D$ as the last operand. Let $A_0=D$. Its minimum rank is $n+2$. The inference traversal there uses $3n+4$ visits.

The base $D$ requires a nontrivial intersection because a single simple type cannot be both its own argument and a function accepting itself. Rank two suffices. For the lower bound with $n$ identities, the last identity to act on $D$ has a domain containing the type of $D$, hence a type of rank at least three. More generally, if an identity prefix must return an arrow of rank $r\ge2$, tracing through the body of its leftmost applied identity exhibits that result type as a domain member, costing at least one further level.

More explicitly, a left-associated chain of $m$ identities assigned a type of rank $r\ge2$ costs at least $r+m-1$ in the derivation. For $m=1$ this is immediate. For $m>1$ the operator prefix denotes identity. Reducing the prefix to $I$ preserves its type by ordinary typed substitution. An identity of type $S\to B$ needs $B\in S$, so the prefix used as operator has rank at least $r+1$. Apply the induction hypothesis to that prefix. In $A_n$ the operator chain must take a type of $D$ in its domain, giving the desired lower bound. Singleton domains on the identities attain it. Each identity contributes a lambda, a variable and an application, with its operand visited once.

**Fixed rank, exponential work for this traversal.** Set $B_0=I$ and $B_{n+1}=D B_n$. For $n>0$ the minimum rank is two. Each $B_n$ can be given $T_i$ for every $i\ge1$. In the induction step give $B_n$ both $T_i$ and $T_{i+1}$, so the two occurrences in $D$ can form an application returning $T_i$. The source contains $D$, excluding rank zero.

At rank two the visit count is $7\cdot 2^n-5$. Each layer contributes the outer application and four syntax nodes of $D$, then visits the operand twice. Pending operands pass along the operator branch until they reach simple identities, where each is visited once. Equivalently, count just the visits charged to $B_n$ excluding its incoming slots. The base costs two and forwards each incoming slot once. The next layer adds five, runs the operator copy with one extra pending argument, and pays for the second copy when that argument is visited. This gives $v_{n+1}=5+2v_n$.

## Reusing a proof instead of repeating a search

**Composition lemma.** Any checked top-free derivation ending at $T_i$ can be instantiated at $T_{i+j}$ by replacing every atom by $T_j$. This substitution preserves the three typing rules and the upper rank bound because the replacement is simple. A binary application of two such terms has type $T_h$ for every $h\ge\max(i_{\rm left}-1,i_{\rm right})$. Instantiate the left at $T_{h+1}$ and the right at $T_h$. A self-application wrapper $D$ applied to a leaf or composite takes two instances as above, costing at most rank two in addition to the prior rank maximum.

Thus **every application tree** of the qualifying programs, with any number of $D$ wrappers on any subtrees, strongly normalizes. For a tree whose leaf proofs are rank-minimal, the maximum of the leaf ranks and two if a wrapper occurs is exact. Each leaf and each $D$ occurs as a subterm, and with no top the proof must visit every subterm.

[The composer](../rank_compose.py) memoizes by subtree and requested height. Among the selected old and new proofs, 34 end at $T_1$, 69 at $T_2$ and 65 at $T_3$. Those 168 are the initial library. The other conclusions may have additional typings. This test makes no claim that we found every eligible leaf. For a chain of $n$ wrappers around a fixed leaf there are only quadratically many subtree-height pairs. For $B_{100}$ the 1,004-bit source gives 5,453 shared proof nodes. The unshared rank-two traversal would take $7\cdot2^{100}-5$ visits.

As a check, we took all 168 leaves in library order, paired neighbours by application, carried an unpaired leaf forward and repeated until one program remained. Its 8,304 bits admit a 15,302-node proof of rank 15. The leaf of rank 15 also gives the lower bound.

## The new 48-bit seed

    010001011010011000000101111010110000001100110110

    R = λx y.y (y x)
    P = (λx.x x (x (λy z.x z y))) R

Both weak head and full normalization were open. Rank zero and ranks two through six fail. Rank seven succeeds in 17,871 visits, with 247 proof nodes and width 26. The conclusion is $T_2$. Even after **100** self-application wrappers the resulting 1,048-bit program has exact rank seven, with a checked 16,533-node proof.

**Exact output.** Put $N=C_2$, $S=R N$ and $E=R S$. The flip $\lambda y z.R z y$ reduces to $N$. Now

$$
P\to^* R R S\to^* S(S R)\to^* S E\to^* E(E N).
$$

For any $u$, $E N u$ reduces to $N(N S)u$, hence $S^4 u$. Consequently $E(E N)$ reduces to $(E N)((E N) S)$ and then to $S^8 S$. Its innermost $S S$ reduces to $S(S N)$, giving $S^9 N$. On a positive numeral $C_t$, $S C_t$ reduces to $C_t(C_t N)$, the numeral for $2^{t^2}$. The final numeral is obtained from two by **nine** iterations of the map that appeared twenty times in the [47-bit program](149-return.md). The type certificate proves strong normalization independently of this arithmetic.

## Checks

    python3 rank_replay.py
    python3 -m unittest test_rank_types test_intersections
    python3 rank_compose.py
    python3 rank_compose.py "$(printf '0100011010%.0s' {1..100})010001011010011000000101111010110000001100110110"

The last command uses Bash. The symbolic check builds the two expressions for the numeral as shared application trees without expanding the result. The composer always sends the resulting proof back through the independent checker.
