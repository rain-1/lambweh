# A 47-bit winner recovered from a 49-bit census

*Lambweh note 204 · [Extraction and replay](../archive47.py) · [47-bit candidates](../results/archive47/47.csv) · [48-bit candidates](../results/archive47/48.csv) · [Cross-project decisions](../results/archive47/transfers.csv)*

The [Busy Beaver Wiki’s 47-bit candidate](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions), credited to 50_ft_lock, was **missing from our list of normalizers**. It was still marked unknown at both weak head and full normalization in [the archived panel](../results/rankings/remaining47.csv). Combining earlier calculations gives a stronger result.

**Theorem, computer-assisted.** Among all **6,070,339 closed programs of exactly 47 bits** containing a literal Church numeral $C_j$ for some $j\ge2$, the unique source with largest normal form is

    01000101101010000001011001101100000011100111010
    (λp.p p p) (λg y.y (y g) (λf z.f (f z)))

A literal is a complete subtree, even if never executed. Programs that build numerals at runtime can evade this restriction. This theorem does not settle the unrestricted maximum. We work throughout with full β-normalization without η and count bits of the unshared BLC syntax tree.

## Padding as a way to transfer an exhaustive comparison

For closed $t$, prefixing `00` creates $P(t)=\lambda w.t$ with $w$ unused. All reductions of the new term are inside its body. Thus $P(t)$ normalizes exactly when $t$ does, and then $N(P(t))=N(t)+2$. Every old index is unchanged. This map preserves scores up to the same additive constant and is injective. Its inverse must check that the body is **closed by itself**. Also no new $C_j$ with $j\ge2$ arises at the root, since the first binder of such a numeral is used. We can therefore select the exact 47-bit class inside the [Church Growth 49-bit census](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/403-boundary.md).

There is one trap. The conclusion that all these padded terms lose to Melo at 49 bits would not distinguish any two of them. We need the **intermediate bounds** in that proof. These let us separate one source from all its 47-bit competitors.

To count the class independently, let $a(n,d)$ count terms of size $n$ at depth $d$ avoiding a fixed set of literal numerals, with lengths $L$. It vanishes for $n<2$. Otherwise

$$
a(n,d)=[n\le d+1]+a(n-2,d+1)
 +\sum_{i=2}^{n-4}a(i,d)a(n-2-i,d)-[n\in L].
$$

The first three terms count variables, lambdas and applications. A forbidden numeral is closed, is the unique forbidden term of its length and has no forbidden proper subtree. This gives the last subtraction. Subtract the avoiding count from the unrestricted count at $(47,0)$ for $L=\{16\}$, $L=\{21,26,31,36,41,46\}$ and their union. The counts are 5,787,602 for two, 282,899 for three or larger, with 162 counted twice.

## A common ceiling for the losing terms

Use $C_n=\lambda f z.f^{[n]}z$ with brackets for iteration. Define, for $x\ge2$,

$$
G_0(x)=B_0(x)=x^2,\quad
G_{i+1}(x)=G_i^{[x]}(2),\quad B_{i+1}(x)=B_i^{[x^2]}(2),\quad
A(x)=2^{B_{x^2}^{[5]}(2)}.
$$

These rows are increasing in argument and index and $B_i\ge G_i$. Induct using that each row at least squares its argument, so the first $x-1$ iterations from two pass $x$ and leave a further application at the next row.

The 47-bit program gives $C_{A(A(2))}$ by [Church Growth 388](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/388-spines.md). Here is a way to see the two nested calls of $A$. Put $D=C_2$, $R=\lambda g y.y(y g)D$, $Y_i=R^{[i]}D$, $U=R R$. Then $R f C_x$ reduces to $f^{[x^2]}D$, hence $Y_i C_x$ gives $C_{B_i(x)}$. Also $U C_x$ gives $Y_{x^2}$, a function. For $i\ge1$, $Y_i R$ reduces to $Y_{i+1}D$ by expanding $R Y_{i-1} R$. Consequently $U Y_i$ gives $Y_i(Y_{i+1}D)D$. Since $B_{i+1}(2)=B_i^{[4]}(2)$, this is a numeral with index $2^{B_i^{[5]}(2)}$. Thus two U calls on $C_x$ give $C_{A(x)}$. The initial triple $R R R$ reduces to $(R U) D$, which performs four U calls on $D$.

In particular the unpadded score $5A(A(2))+6$ exceeds $G_{4010}(2)$. Indeed $G_2(2)=2^{65536}$ already, $A(2)>4010$, and $A(A(2))>G_{A(2)^2}(2)$. Now check that every *other* normalizer even after padding has size below $G_{4010}(2)$.

* For literal two, [Church Growth 393](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/393-literal.md) already gives this ceiling for the abstract action proofs. Each of at most 2,000 abstract operations adds at most two rows to a bound on the actual values. A hidden iteration count at most $x$ can spend $x$ calls of the previous bound, which two further rows cover. The same note gives direct readout bounds of at most 124,934 bits. The other cases before its residual ledger are divergences.
* For larger numerals, [397](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/397-runtime.md) bounds all ordinary completions by 9,722 bits. Exactly 1,858 entries of [the cutoff ledger](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/results/runtime49_enum.tsv) have a removable outer binder. Of these, 1,241 use the same action bound, 67 are direct completions within 221,055 bits, 547 fail by flow and three by the strict application lemma.
* Exactly rows **1–47** of [the 119-row literal-two ledger](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/results/residual49.tsv) have a removable outer binder. The table below accounts for every one. Row numbers start at one after the header. Each quoted bound includes the extra binder.

| Padded rows | What remains after the earlier tests |
|---|---|
| 14 | The displayed 47-bit source with its prefix |
| 1, 4, 5, 33, 46, 47 | [396](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/396-residual.md) gives a bounded branching tree for row 1, affine iterations of length 65,536 on four rows and a finite table of 1,435 operations at row 33. All scores are below a tower of ten twos. |
| 8 | The constant loop in 396 has no normal form. |
| Remaining rows through 24 | [398](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/398-lower.md) bounds 9–12 and 24 below $G_5(2)$. The rest diverge, including 22 by equivalence to 20. |
| Remaining rows from 25 through 45 | [399](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/399-middle.md) finds only one normalizer, row 44 with $5\cdot2^{2048}+8$ bits. |

This proves strict separation. The [ledger of final judgments](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/results/finish49.tsv) supplies case identities and cross-references. The handwritten arguments in those notes, including the classification of divergers, remain dependencies. The conclusion uses no 47-bit Lambweh verdict as an assumption.

## Returning the decisions to Lambweh

We intersected the projected domains with the still-open full questions from [47 bits](../results/rankings/remaining47.csv). All **34** literal cases closed. For an input outside a residual ledger we run the abstract action or strict application test directly on the padded term. Absence from the ledger alone cannot supply its verdict. This gives **15 normalizers and 19 full divergences**. No weak-head divergence is inferred from a failed full normalization under a binder.

We also replayed [Church Growth 432](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/432-semantic.md) using the saved derivations and the independent recursive type checker. Five full proofs at 47 bits overlap this snapshot, two already covered above. Sixteen at 48 bits also replay. Thus the [transfer file](../results/archive47/transfers.csv) contains **37 distinct 47-bit decisions and 16 distinct 48-bit decisions**. The full questions drop from 484 to 447 and from 1,050 to 1,034 respectively at this stage. These are additions to the historical snapshot, so subsequent searches should deduplicate by source. An evidence tag such as `CG398/row10` uses the literal ledger above, `CG397` uses the larger-numeral ledger, and `CG432` numbers data rows in the named semantic type benchmark.

## A recursive type with two negative edges

There is a quantitative surprise among the transferred **nonliteral** 47-bit terms. Data row 5 of [transfers.csv](../results/archive47/transfers.csv) is semantic benchmark row 1211.

    01000101011010101000000001100111001111001111010
    (λp.p p p p) X       X = λa b c.c (b (a (a c)))

The saved type graph has a cycle consisting of two arrow-domain edges. Their signs balance, proving normalization. How large could the answer be? We show that its BLC score is smaller than a tower of ten twos. The key is a **weighted stack** in which a single call can add two new frames.

All the equations below are pure β-reductions or literal syntax identities. Let $u,v$ stand for neutral normal forms, with a variable at the head. Allow a fresh such variable when opening a binder. Put $Y_i(u)=X^{[i]}u$. Define a stack inductively by

$
P=u\quad\text{or}\quad P=X\,Y_i(u)\,P',\qquad
w(u)=0,\quad w(P)=3^i+w(P').
$

**Stack lemma.** For any two stacks $P,Q$, the application $P Q$ reduces to a neutral normal form. Any stack can also be normalized by itself. Either operation takes at most $3(3^m-1)$ β contractions, where $m$ is the total input weight.

For a nonempty first stack,

$
P Q\to^3 Q\left(P'\left(Y_i(u)(Y_i(u)Q)\right)\right).
$

If $i>0$ the inner argument is literally a stack formed by prefixing two labels $i-1$ to $Q$. This costs $2\cdot3^{i-1}<3^i$, so the recursive call with first stack $P'$ has lower total weight. If $i=0$ first normalize $Q$, giving a neutral argument $u(u\,\mathrm{nf}(Q))$ for $P'$. After the inner call, apply $Q$ to its neutral result. This too has strictly lower weight than the original call.

For precision about cost, the $i=0$ branch can need **three** smaller calls, to normalize $Q$, apply $P'$ and apply $Q$. For $m=0$ no work is needed. At each positive weight prove first the claim for nonempty first stacks, using $3+3\cdot3(3^{m-1}-1)\le3(3^m-1)$. Next normalize a standalone nonempty stack by two contractions and reducing its body under the remaining binder. This is the same calculation as applying it to a fresh neutral, saving the third contraction. Finally a neutral first stack applied to $Q$ needs only normalization of $Q$. This completes the simultaneous induction including the boundary cases.

**How the program reaches those stacks.** Write $U_i=X^{[i]}X$, $V_i(t)=U_i(U_i t)$ and $W_n(t)=U_1^{[n]}t$. For $n>0$,

$
W_n(u)v\to^3 v\left(W_{n-1}(u)Y_2(v)\right).
$

In general $W_m(u)Y_j(v)$ for $j>0$ reduces to a stack on base $u$ with successive labels $j-1,j+1,\ldots,j+2m-3$. Indeed peeling one $U_1$ gives $Y_j(v)(W_{m-1}(u)Y_{j+2}(v))$. Thus $W_n$ maps a neutral seed and neutral operand to a neutral normal form. Its readback on just the seed uses the same calculation with a fresh variable. Here only $n\le8$ is needed, giving weight at most $3+3^3+\cdots+3^{13}<3^{14}$.

The original program reaches $U_4$ after the outer contraction and one saturated $X$ call. Under its two remaining binders it gives $c(b(V_3(c)))$. For $i\ge1$ expansion gives

$
V_{i+1}(t)z\to^* z\big(V_i(z)\,(t(V_i(V_i(z))))\big).
$

This follows by expanding $U_{i+1}(U_{i+1}t)z$ and the resulting $U_{i+1}t(V_i(z))$. At a fresh $z$, $V_3(c)z$ therefore needs $V_2(z)$ on a neutral argument and the readback of $V_2(V_2(z))$. Since $V_1=W_2$,

$
V_2(t)v\to^* v\big(W_2(v)\,(t(W_4(v)))\big).
$

For the second readback use a fresh $w$. The only new call is

$
V_2(z)(W_4(w))\to^*
 W_4(w)\big(W_6(w)\,(z(W_8(w)))\big).
$

Hence all the required $W$ calls have the proved form. In these expansions an application to a fresh variable describes readback of a known abstraction under its actual binder. No η principle is needed. For example $V_i(t)$ begins with $X$ applied to two arguments for $i\ge1$.

Fewer than 100 contractions outside the $W$ calls suffice (at most four uses of the two-expansion equation, costing six each, plus the launch). There are fewer than 20 calls or readbacks of $W$, each costing at most $24+3\cdot3^{3^{14}}$ contractions by the stack lemma. This totals less than $2^{10^8}$. A β step at most squares the syntax-node count, so even starting with 47 nodes the final count is at most $47^{2^{2^{10^8}}}$. Charging quadratically for the unshared encoding still gives fewer bits than a tower of ten twos. This direct proof applies despite the pair of negative edges. The stack lemma itself covers arbitrarily long stacks with arbitrarily high labels.

## What was in the normalization archives?

Independently of the transfer, [the extraction](../archive47.py) reconstructs the classified positive sources at the rankings snapshot. The [source checks](../score_frontier.py) verify sweep digests and counts, incorporate later verdicts by source and reduced goal, reject conflicts and check the remaining full questions. These are two exact-width searches. We keep the original input even if several sources share one reduced goal.

| Stage | 47 | 48 |
|---|---:|---:|
| First two passes, directly completed | 10,231,896,177 | 19,198,546,185 |
| Sweep residual full proofs | 87,585 | 188,404 |
| Additional full proofs through rankings | 1,717 | 3,734 |
| Total classified positives before transfers | 10,231,985,479 | 19,198,738,323 |
| Residual positive sources to inspect | 89,302 | 192,138 |
| Distinct reduced goals | 45,583 | 89,744 |
| Finite calls | 38,876 | 77,943 |
| Shorter problems | 4,617 | 7,343 |
| Weighted readouts | 1,084 | 2,367 |
| Church powers | 321 | 723 |
| Hoisted calls | 305 | 582 |
| Typed reducts | 211 | 463 |
| Remaining goals, including an earlier leader | 169 | 323 |
| Original sources of these goals | 170 | 329 |

The first two search passes finished only small outputs, at most 8,598 and 8,600 bits respectively. For the residuals, the script reuses the bounded finite and hoisted table verdicts in the digest-checked goal archives, then runs the bounds of [note 197](197-audit.md). Those arguments still apply with 48 bits of source budget. An extra two bits in maximum variable depth fits in the same factor of 10,000 for restoring the original syntax. These are **shortlists**, independent of the additional transfers. The literal comparison above handles its whole class, including the recovered wiki example that was missing from this first list.

## Replay

From the repository root with Python 3.11 or later and [Church Growth at 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1) in the sibling directory, run

    python3 -BO archive47.py 47 > /tmp/47.csv
    python3 -BO archive47.py 48 > /tmp/48.csv
    python3 -BO archive47.py --church ../church-growth 47 48 > /tmp/transfers.csv
    for f in 47 48 transfers; do cmp /tmp/$f.csv results/archive47/$f.csv; done

The last Python command counts the class, checks the projection and case identities, reruns the necessary local action tests, replays all matching semantic type witnesses and checks the finite launch and application identities for row 1211. To regenerate the original enumerations and case ledgers see [403](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/403-boundary.md). These are computer-assisted mathematical results. The broader classification has no Lean certificate.
