# Two argument orders can make a divergent program with three leaves

*Lambweh note 271 (mixed) · [Decision table and automatic divergence test](../mixed271.py) · [Four-copy comparison](271-crossing.md) · [Pure X loop](271b-loop.md)*

Let $D=\lambda f z.f(f z)$ be Church two and put

~~~text
X = λx y.x D y x           H = λx y.y D x y
W = X H
~~~

**$X(X H)$ reaches a lambda but has no full normal form. $(X H)(X H)$ never reaches a lambda.** These have the smallest possible leaf counts for the respective behaviors in application trees over X and H. There is a reason for the difference. One more input can expose the diverging calculation under the binder.

[Lean also checks these two examples](../formal/period/Loop.lean) by a direct 82-step return with a free parameter. [The counting argument](273-density.md) shows that the fraction of normalizers decays exponentially with the number of leaves.

Here is the complete small classification. Take every bracketing and label each leaf independently. Use call by name to the first lambda for weak head, full β-reduction without η for normalization. The columns count disjoint outcomes.

| Leaves | Normal form | Lambda but no normal form | No weak head |
|---:|---:|---:|---:|
| 1 | 2 | 0 | 0 |
| 2 | 4 | 0 | 0 |
| 3 | 13 | 3 | 0 |
| 4 | 52 | 14 | 14 |

These are tree sizes, not shortest BLC encodings. In particular we make no claim of minimality among arbitrary closed lambda terms. Full normalization for trees of H alone follows from the [Church Growth mixed-numeral theorem](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/468-mixed.md).

## One step spends a copy and buys 65,536

Application associates left. Write $F^{[m]}u$ for m iterations, $[F]_m$ for the corresponding composition block, and $\bar n$ for a Church numeral. Use a single F itself for a length-one block when F exposes a lambda. These are β-conversions under binders. No η is needed.

Put $q=65536$. By numeral exponentiation $D\,D\,D\,D=\bar q$. Hence

$$
 W\,D = H\,D\,D\,H = D\,D\,D\,D\,H = [H]_q .
$$

Consider $(H^{[m]}z)\,W$ with $m\ge1$ and **any** z. Two forced head steps and finite β reductions give

$$
 (H^{[m]}z)\,W
 \longrightarrow^* W\,D\,(H^{[m-1]}z)\,W
 \longrightarrow^* (H^{[m-1+q]}z)\,W .
$$

This proves divergence even with arbitrarily many trailing operands. Indeed if any such call had finite head cost, the first two steps would strictly decrease it and the subsequent compatible contractions cannot increase it by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). This contradicts the least finite cost. All arguments work in an open context by treating free variables as rigid. We do not infer divergence just from the existence of an infinite choice of β reductions.

Now $X W$ reduces to $\lambda z.W\,D\,z\,W$, with exactly this obstruction at its root under the binder. And $W W\to^* W\,D\,D\,W\,H$ has the obstruction at the head. Confluence and head standardization exclude a full normal form in the first case. In the second case the residual lemma excludes weak head itself.

In fact $X^{[m]}H$ for **every** $m\ge2$ exposes a lambda and diverges when applied to any argument. The base is $X W$. Each additional X demands that its input act on D before returning.

## Automatic detection by testing two variables

For a fixed W, search for transitions between closed terms K by freshening the context and reducing

$$
 W\,K\,a\,b \longrightarrow^* b\,K'\,t\,b\,\vec s ,
$$

where a and b are distinct fresh variables, $K'$ is closed, and t and the extra arguments may depend on both variables. A nonempty reachable cycle of such transitions proves that $W\,K\,u\,W$ cannot reach weak head for any u, even with a trailing stack. Substitute $u,W$ for $a,b$. The head becomes the next call with a new payload and possibly a larger stack. At least one head contraction is forced on each transition because the fresh b must become the head. For a shortcut ending at a power, include the two head steps of the outer H after expanding the power. The test stops as soon as the fresh b becomes the head, so substituting for it cannot invalidate the forced prefix. The least-cost argument above applies. The implementation uses lifted de Bruijn syntax and capture-avoiding substitution. If the search had to open any leading lambdas before finding the call, it reports only failure of full normalization.

A shortcut permits the symbolic test to avoid expanding a huge power. A left-associated chain of positive numerals is a numeral. Its index is at least two if the **last** numeral has index at least two. If the test reaches $[H_E]_m\,t\,b$ with $H_E=\lambda f y.y\,E\,f\,y$ and $m>0$, expansion gives $b\,E\,(H_E^{[m-1]}t)\,b$. The checker also recognizes an initial $[X_F]_m\,u$ with $X_F=\lambda f y.f\,F\,y\,f$ and $m\ge2$. Set $W=X_F u$. Applying this power to any argument demands $W\,F\,z\,W$ for some z, so a cycle starting at F suffices. Without a trailing argument this proves only failure of full normalization.

For example, take any positive Church numerals E, F and G, let $W=X_G H_E$, and consider $X_F W$. For any positive numeral K,

$$
 W\,K=H_E\,G\,K\,H_E=K\,E\,G\,K\,H_E .
$$

Thus every key leads to E, including E itself. **All these mixed terms fail to normalize.** The proof needs only a positive repetition count. The count can even equal one.

## The sixteen triples

Use the following abbreviations for pairs, ordered this way throughout.

~~~text
U = X X          W = X H          J = H X          M = H H
~~~

All pairs normalize. For $H t$ the normal body on a variable z is $z\,D\,t\,z$ with t normalized. For $X t$ use $(t D)z\,t$. At $t=X,H$, both $X D$ and $H D$ send variable-headed normal arguments to variable-headed normal forms. Such terms will be called neutral.

Write $x_i=X^{[i]}D$, $Y_i=H^{[i]}D$, $Z_i=H^{[i]}H$. Let $A=x_1,B=x_2,C=x_3$. The [period-four theorem](264-binary.md) supplies $A t=t^{[4]}D$, $B t=t^{[q]}A$, and $C t=(A^{[r]}t)B$ with $r=2^q$. All positive $x_i$ preserve neutrality. Positive $Y_i,Z_i$ do too, by the H equation. The [H ladder](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md) gives closure of the Z terms on one another, Z acting on Y gives Y, and Y applied to a numeral gives a numeral. For $i>0$, $Y_i X=A\,Y_{i-1}\,X$ is an X-block since $Y_{i-1}^{[4]}D$ is numerical.

For right-associated triples, $H t$ therefore normalizes for every pair t. To analyze $X t$ use

$$
 U D=[X]_q,\qquad W D=[H]_q,\qquad J D=x_4,\qquad M D=Y_4.
$$

Only $X W$ fails. For $X U$ the body on z is $(X^{[q]}z)U$. For any $m\ge1$, $(X^{[m]}z)t$ normalizes to a neutral term on normalizable t. Induct on m, using $(X^{[m-1]}z)D$ as the next head and the same induction under a fresh binder for the copied argument. The J and M cases use neutrality directly.

For left-associated triples it suffices to check $X a b$, since $H b a$ reaches the same two-step reduct.

| Term | Result |
|---|---|
| $X X X$ | $[C]_n$ by [row 404](264-binary.md#what-the-program-computes) |
| $X X H$ | $Y_4 X=[X]_k$ where $k$ is the index of $Y_3^{[4]}D$ |
| $X H X$ | $X^{[q]}H$, divergent under its first binder |
| $X H H$ | $Z_q$ |

Here $k\ge 6$ since $Y_1$ on a numeral of index t gives index $t^{2^{2^t}}$ and higher rows iterate the preceding row at least four times from t. Thus the three full negatives are $X(X H)$, $(X H)X$ and $(H X)H$. All three have weak head.

## Preparing for four leaves

The next lemmas keep the arithmetic finite even when we cannot write the intermediate counts. Use side conditions “positive” for every block length and “even, at least two” for every numeral below. The stated applications respect these conditions.

**Results used from the pure-X calculation.** Write $V=X U$. In [the pure-X note](271b-loop.md), the letter $Y_i$ denotes $X^{[i]}X$, a different series from our $Y_i=H^{[i]}D$. Here are the exact facts used.

* $U^{[4]}D$ gives $[X]_s$ with $s\ge q$, and $X^{[i]}X$ for $i\ge6$ exposes a lambda whose body has no weak head. Thus $U U$ reaches a lambda but has no normal form. See the [divisibility test](271b-loop.md#a-test-for-divisibility-by-three).
* $V D$ is [numerical](271b-loop.md#a-three-cycle-for-u), and $V X$ has [no weak head](271b-loop.md#the-demanded-loop).
* The [extended table](271b-loop.md#the-table-retains-a-square) applies to $z_i(a)=X^{[i]}\bar a$ with any even base a. An index $i\equiv3$ modulo four on X gives a block of index $i-1$, by [the X argument rule](271b-loop.md#letting-x-be-the-argument). Subsequent calls of row i keep this index since the row is constant. All the output lengths here are even and at least four.

**Two calls of J on a numeral give a numeral.** Indeed $J\bar a=z_{2^a}(a)$. Put $i=2^a$ and $t=z_i(a)$. Then $J t=(t D) X t$. Since i is divisible by four, $t D$ gives a block of index $i-1$. Acting on X, this gives a block of index $i-2$. Its even number of calls on index i ends at zero by the [even orbit rule](264-binary.md#404-four-rules-plus-one-exception). This proves the claim. In particular $J^{[4]}D$ is numerical.

**C on X, H and J.** We have $C t=(A^{[r]}t)B$, $r=2^q$. On X this gives an even B-block by the [fourth-copy calculation](271-crossing.md#the-fourth-copy). On H the first A gives $Y_4$, then the next A gives a numeral. On J the first A gives a numeral by the preceding paragraph. Subsequent A calls preserve numerals. Thus in all three cases $C^{[m]}t$ gives an even B-block for every $m\ge1$, since $A[B]_b=B^{[4b]}D$ is numerical.

**Even B-blocks on H give numerals.** Write $P_i=H^{[i]} A$. All $P_i$ send numerals to numerals by induction using $(H f)\bar a=f^{[2^a]}\bar a$. They also send A to a numeral, since $A A=A^{[4]}D$ and $P_{i+1} A=P_i^{[q]}A$. Now $B H=P_q$ and $B^{[2]}H=P_q^{[q]}A$ is numerical. Two B calls on a numeral return a numeral.

**Another infinite ascent.** Put $L=X M$. Then $L D=Y_4 D M=[M]_e$ for some $e\ge4$. For each $j\ge1$,

$$
 Y_j L \to^* (L D)\,Y_{j-1}\,L\to^* (M^{[e]}Y_{j-1})\,L .
$$

Since $M Y_i=(Y_i D) H Y_i$ gives $Y_{i+a}$ for a positive numeral index a, this is another $Y_k L$ with $k\ge1$. The first two head steps were forced, so the same least-cost proof as before rules out weak head. In particular $(X L)D=(L D) D L$ yields $Y_k L$ and diverges. Consequently $X^{[m]}M$ for every $m\ge3$ exposes a lambda but has no normal form, since applying it forces $(X L)D$.

## All four-leaf trees

Use **N** for a normal form, **B** for a lambda with divergent body and **H** in table cells for no weak head.

### A pair applied to another pair

| Operator on the left | U | W | J | M |
|---|---|---|---|---|
| U | B | N | N | N |
| W | N | H | N | N |
| J | H | H | N | B |
| M | H | H | N | N |

Here are the sixteen proofs by column. The equations are
$U t=t^{[4]}D\,X$,
$W t=(t D)D\,t\,H$,
$J t=(t D)X\,t$ and
$M t=(t D)H\,t$.

* **U.** The balanced $U U$ is case B by the pure-X calculation. $W U=x_q U H=(V D)H$ gives an H-block. $J U=V X$ fails at weak head. $M U=(X^{[q]}H)U$ also fails there by the three-leaf obstruction.
* **W.** $U W=W^{[4]}D\,X$. The first W gives $[H]_q$. The next gives a pure tree of H, since $[H]_q D=Y_q$ and $Y_q D$ is a numeral. The same argument applies when the input is a $Z_i$ because $Z_i D$ is a Y term. Thus $W^{[4]}D=Z_j$ for some $j>0$, and $Z_j X=Z_{j-1}^{[4]}D\,X=Y_k X$ gives an X-block with $k>0$. Each of $W W,J W,M W$ demands $(H^{[q]}t)W$ for some t.
* **J.** $U J$ is an X-block since $J^{[4]}D$ is numerical. For the other three use $J D=x_4$ and $x_4 t=(B^{[p]}t) C$ with $p$ positive even. Then $W J=(x_4 D)J H$ is numerical since $x_4 D=[C]_p$, C iterated on J gives an even B-block, and it acts on H. Both $J J=x_4 X J$ and $M J=x_4 H J$ give B-blocks, since $B^{[p]}$ gives a numeral on X and H.
* **M.** $U M=M^{[4]}D\,X=Y_k X$ gives an X-block. $W M=(Y_4 D)M H$ gives a pure H tree, as does $M M$. The remaining $J M=Y_4 X M=X^{[k]}M$ with $k\ge6$ is case B by the second ascent.

### The remaining bracketings

* For $(F(a b))c$ with F, a, b and c leaves, swap the arguments and change F from X to H or vice versa. This gives exactly the preceding pair table. The terms agree after two forced contractions, so their weak-head statuses also agree.
* For $((F a)b)c$, use the four left-associated triple results. A C-block produces a B-block on either leaf. An X-block of length at least six gives case B on either leaf by the two divergence proofs for $X^{[m]}X$ and $X^{[m]}H$. The already divergent triple $X^{[q]}H$ fails at weak head on either leaf. Finally $Z_q$ sends H to a pure H tree and X to an X-block.
* For $H t$ on any triple, its body on fresh z is $z\,D\,t\,z$. This gives B for the three divergent triples and N for the others.
* For $X t$ on a divergent triple, $t D$ never returns, so this is case B. For each normalizing triple we need to normalize $(t D)z\,t$. When $t=H a$ for a pair a, $t D=a^{[4]}D$. In pair order these results are an X-block, a $Z_j$ with $j>0$, a numeral, and a $Y_j$ with $j>0$. Each gives a normal answer on z and then t, by the neutral arguments above or by iterating z. When $t=X a$ for a pair other than W, $t D$ is respectively the numeral $V D$, the B-block $(x_4 D)J$, or the M-block $(Y_4 D) M$. M preserves neutrality. Finally, for left-associated triples t, a C-block on D gives a B-block, an X-block on D gives $x_i$ with $i>0$, and $Z_q D$ gives $Y_i$ with $i>0$. This exhausts the two possible shapes of t.

Counting the cases gives the displayed census. In particular the 14 weak-head failures and the 14 other full failures at four leaves are different sets.

## Replay and limits

Run `python3 -B mixed271.py` from the repository root with assertions enabled. The [checker](../mixed271.py) generates the trees, round-trips the BLC, checks the argument-swap reductions, applies the proven classification, and independently tests the symbolic divergence search. The classification records the handwritten cases above. The search knows neither the table nor the leaf counts.

At three leaves the search finds all three negative cases. At four leaves it finds 12 weak-head failures and three further full failures. The tests include all 64 choices of three seed indices from one to four, a genuine two-key cycle, an almost identical cycle with an exit, and an erasing context. On the [5,255 open inputs](../results/paper270/holdouts.csv) the standalone search gives **no new verdict** at its default budget. Search failure never implies normalization. The proofs are mathematical and the checks computational. They do not give a decision procedure for unbounded mixed trees.
