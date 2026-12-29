# Putting a size on the two rigid-cut proofs

*Lambweh note 199 · An upper bound for 45-bit composition rows 11 and 12*

With $H_0=1$ and $H_{i+1}=2^{H_i}$, both of these programs have full β-normal forms of **fewer than $H_{15000}$ BLC bits**. We use no η-rule and count all copies.

    11  010001101000011000011100000011100111001111010
    12  010001101000011000011100000011110011100111010

[Note 125](125-rigid-cuts.md) showed normalization by collapsing whole blocks to single markers. An arbitrarily large block can hide behind a marker. The missing ingredient for an upper bound is to charge the marker for **how much it can multiply its eventual operand**.

## A quantitative cut

Use the notation of note 125. Composition words act from right to left. The initial result is an abstraction whose body applies the word $\pi(Q,c(Q))$ to its bound variable. A round acts on a fresh variable. Each exposed letter replaces the running operand by a composition of three pieces, with $\pi(u,v)=vvu$ or $uvv$. Stored operands may themselves contain markers.

Let $S(t)$ be one plus the number of syntax nodes of $t$. A marker costs $h\ge1$ if for each normal operand $A$ it produces a neutral normal form of size $S\le 2^h S(A)$. A rigid variable costs one. A word obligation with coefficient $B$ promises

$$
S(\operatorname{nf}(W z))\le 2^{h B}
$$

for fresh $z$, uniformly when **all** markers, including buried ones, cost at most $h$. On any neutral normal argument $R$, the corresponding bound is $2^{hB}S(R)$. Indeed substituting $R$ for $z$ in a normal form creates no redex, and substitution multiplies size by at most $S(R)$.

Thus a cut of $N_1 M N_2$ with both markers costing at most $h$ and middle coefficient $B$ creates a new marker costing at most $h(B+2)$. Normalize the right marker's answer, substitute it in the middle, then use the left marker. Every other operation on stored words just copies or rearranges markers. No uniformity across copies beyond the cost bound is required.

## Measuring the graph

Run `python3 score_cuts.py` from the repository root. The [helper](../score_cuts.py) reconstructs the source and reruns the [cut prover](../composition_proofs.py). The following bounds were checked on kbld.uk.

| Row | Root rank | Joins per round, at most | Payload depth | Bits needed to write the bound on segment nodes |
|---|---:|---:|---:|---:|
| 11 | 9,400 | 10,064 | 1,769 | 2,990 |
| 12 | 303 | 209 | 54 | 94 |

Each goal letter uses three joins and there are two final joins with delimiters. Each join performs at most one cut. Payload references point to earlier entries. We count a box as one node plus the sum of its children's counts, retaining multiplicities. A marker or $Q$ is one node. Each terminal middle has at most 5,000 top-level letters by the join width check. Multiplying the largest expanded letter size by 5,000 bounds the entire segment, counting hidden marker blocks as atoms whose costs are handled separately.

## The terminal obligations

A terminal middle consists of $b$ boxes with stored words containing only $b$ and markers. Its top level is marker-free. The empty word has coefficient one. We bound all such obligations starting with fewer than $2^{3500}$ expanded nodes and box nesting at most 1,800.

In these pure words we may skip compression altogether. For a nonempty middle of size at most $n$, start with a fresh rigid variable and run the $b$ actions $v\mapsto\pi(u,v)$ from right to left. Each step at most doubles the node count and adds $n$ from the payload $u$. At most $n$ steps give at most $(n+1)2^n\le 2^{2n}$ nodes. Every remaining box came from a payload, so maximum depth dropped by at least one. The result is a composition abstraction. Normalize its body on a new variable by splitting at **all** top-level markers and processing the intervening factors recursively from the right. Every segment after crossing a marker receives a neutral argument.

Since $2^{3500}<H_5$ and $2^{2H_i}\le H_{i+2}$ for $i\ge5$, every raw word in this recursion has at most $N=H_{3605}$ nodes. This counts the structure before substituting the answers of the recursive calls. If the smaller-depth factors have coefficient at most $B$, the parent needs at most

$$
4+(N+1)(B+1).
$$

Indeed each of at most $N+1$ factors contributes a multiplicative $2^{hB}$, each of at most $N$ markers contributes $2^h$, and the fresh variable and final abstraction cost at most another factor four. Starting with $B=N$ for depth zero, the displayed expression is at most $2^B$ at each step. After 1,800 levels every terminal middle has coefficient at most $H_{5405}$.

## Returning to the graph

Take the terminal bound as rank zero. For rank $r+1$, assume all lower ranks have coefficient at most $B\ge H_{5405}$. Traverse the joins in their actual order. Each cut uses a lower-rank or terminal obligation with the **current** bound on marker costs. Thus after at most 11,000 joins the cost of every marker is at most $h(B+2)^{11000}$.

The two final delimiters can be realized by fresh variables. They compress the complete output word between them to one marker. Acting with it on a fresh variable gives an upper bound on the actual body size, since the right delimiter replaces a variable by a larger neutral application and the left adds another application. Allowing for the binder and the test variable, the new coefficient can be taken to be

$$
(B+2)^{11000}+4 < 2^B.
$$

This proves the promised uniform bound by induction on rank. The root needs at most $H_{5405+9400}=H_{14805}$. With unit cost for fresh variables the root body has size at most $H_{14806}$. Restore the initial binder. A closed term with $m$ nodes costs at most $m(m+2)$ BLC bits because every index is bounded by the number of enclosing binders. This proves the claimed bound with room to spare.

This comparison uses the action rules and the finite graph from note 125. The numerical estimates are mathematical arguments, without a proof-assistant certificate. They give no exact score or bound on the shortest normalization sequence.
