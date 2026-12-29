# Scoring the classified normalizers at 44, 45 and 46 bits

*Lambweh note 197 · [Audit code](../score_frontier.py) · [Finalists](../results/reconcile46/candidates.csv) · [Case checks](../score_leaders.py)*

At each **exact** input length there is one winner among the programs classified as having a full β-normal form. The 46-bit answer surprised us. It had a short normalization proof in the archive and beats even the previously listed 48-bit spine. [Note 202](202-nested-square.md) derives that score independently of the census.

| Bits | Classified normalizers | Classified without a normal form | Open | Largest classified score |
|---:|---:|---:|---:|---|
| 44 | 1,567,074,167 | 6,257,584 | [1](../VERIFICATION.md#44-bits) | $22\cdot 2^{k_4}-18$ |
| 45 | 2,921,437,280 | 11,659,920 | [1](../VERIFICATION.md#45-bits) | $(m+56)2^{m-1}-22$ |
| 46 | 5,473,058,886 | 22,870,191 | [19](196-frontier46.md) | $32\cdot 2^e-28$ |

    44  01000101011010101000010110000001110011101010
    45  000100011010000110000101100000011100111010110
    46  0100011010000101100001011000000111001110101010

Write $D=C_2=\lambda f z.f(fz)$, $L=\lambda x.x D x$, $S=\lambda x.x L x$, $F=\lambda x.x(\lambda y.y D x)$ and $M=\lambda x.x x$. The three sources in order are

$$
 (\lambda u.u\,u\,u\,u)L,\qquad
 \lambda v.M F,\qquad M S .
$$

Application associates left. The middle source adds two bits to [mxdys's 43-bit champion](score43.md) by an unused outer binder. The [44-bit audit](192-score44.md) handles the first line. Count every unshared bit of the full β-normal form, without η. A binder and an application cost two bits each, and zero-based de Bruijn index $i$ costs $i+2$. A weak-head halt alone has no score here. An unclassified input might still beat a winner.

## The scales in the table

Superscript $[a]$ means functional iteration, including the identity at zero. Put

$$
\begin{aligned}
 H_0&=1,\quad H_{i+1}=2^{H_i},\quad
 f(n)=n^{2^n},\quad g(n)=n f^{[n]}(2),\quad G_i=g^{[i]}(16),\\
 k_2&=16,\qquad k_{j+1}=G_{k_j-1},\\
 B_n(x)&=n^{2^x},\quad T(n)=B_n^{[5n-1]}(n),\quad
 A(t)=T^{[t/2]}(2),\quad m=A(A(H_8)),\\
 R(n)&=f^{[n]}(n),\quad h(a)=aR^{[a]}(2),\qquad e=h^{[k_3]}(1).
\end{aligned}
$$

The inputs to $A$ are positive even integers. [Church Growth 461](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md) proves $16 k_4\le m$. We will bound most competitors by the much smaller $k_4$. This leaves a lot of room to simplify proofs.

## Did we count every positive source?

Start with the exact-width [sweep](130-sweep.md) and its archived source streams. The two bounded enumeration passes count small completed trees directly. The largest completed first-pass outputs had 8,192 and 8,598 bits and the second pass maxima were 4,096 at 45 and 3,468 at 46. Then keep **every source**, even when many sources share one reduced goal.

| Positive sources | 45 | 46 |
|---|---:|---:|
| First two passes | 2,921,419,815 | 5,473,016,067 |
| Residual full search | 17,220 | 42,152 |
| Prior positive evidence incorporated by the sweep | 9 | 44 |
| Further positives on the open panel | 236 | 623 |
| Sources needing a goal comparison | 17,465 | 42,819 |

The script verifies the decompressed source digests and independent counts against [summary45](../results/sweep/summary45.json) and [summary46](../results/sweep/summary46.json). It imports the earlier positive records by source, checks that their contribution matches the full total and reconstructs the later decisions. This includes the proofs shared across lengths by [the second search](137-thin.md), the [swarm](143-swarm.md), later halting and divergence ledgers, the [intermediate rows](../results/reconcile46/intermediate.csv), [45-A](189-reachable.md), [45-B](184-infinite-prefix.md) and [46-bit replay](196-frontier46.md). The 804 open full questions at 45 split into 236 positive, 567 negative and one open. The 2,062 at 46 split into 623 positive, 1,420 negative and 19 open. The code checks the pending sets at intermediate stages, rejects conflicts, and compares the final exact keys. The census and earlier negative classifications are dependencies. This is a new size audit of the classified positives, without a new proof of all the negatives.

## From 60,284 residual sources to 81 finalists

Apply the [goal reduction](../nf_reduce.py) again to the classified positives. Only non-growing β contractions are used before opening a binder or selecting a required child under a rigid head. Open names can all use one rigid marker. For scores restore each name and the surrounding context. This changes no redex positions and adds at most 46 bits per occurrence. Each omitted piece comes from the original budget of 46 bits after shrinking. Even a factor of $10000$ on one plus the largest goal size covers all children, binder distances and surrounding syntax.

| First applicable bound, distinct goals | 45 | 46 |
|---|---:|---:|
| Shorter closed problem | 2,988 | 5,985 |
| Finite application table | 6,934 | 15,433 |
| Hoisted application table | 73 | 96 |
| Direct weighted count | 109 | 413 |
| Church powers | 90 | 185 |
| Simply typed reduct | 55 | 99 |
| Earlier winning goal | 1 | 1 |
| Other exceptional goals | 16 | 61 |
| Total | 10,266 | 22,273 |

**Shorter problems.** Close the goal if necessary and add unused lambdas to exactly 43 or 44 bits. Neither winning goal begins with a lambda. Those two are kept separately, and the 44-bit open problem is excluded. The estimates in [note 192](192-score44.md) leave a whole iteration of $g$ to spare for the losing 44-bit scores. For 43 bits the [earlier audit](score43.md) gives at most $H_{200}$ or $5\cdot 2^Y+6$ where $Y$ comes from $H_5/2$ iterations of $x\mapsto H_{4x+4}$ starting at two. This map is bounded above by $g(g(x))$ since $g(x)\ge16x$ and $g(x)\ge H_{x+1}$ for $x\ge 2$. Thus $Y\le G_{H_5}$ and $H_5+10<k_3$. Even after restoring the source, every such score stays below $k_4$.

**Tables.** [Call tables](100-call-table.md) use at most 90,000 work items. Reify a rigid marker as an already normalized neutral spine. When a neutral receives an operand, quote the operand before recording the resulting neutral. Replay each cached call using its earlier derivation, admissible for every realization of the marker. At most doubling the expanded trace for each work item suffices, since any hit copies a subtrace already completed. Each uncached operation needs at most one β step. Quotation of a binder just opens its body. Thus there is a reduction of at most $2^{90000}$ contractions.

The [hoisting compiler](121-returns.md) first names lambdas and passes maximal independent subexpressions as captures. Expanding this program and contracting the capture redexes recovers the source. It is also legitimate to evaluate the expanded program directly, by confluence. To see the scale, the input with the extra binder has at most 24 vertices. Treat constant names as single nodes. Each lambda compilation replaces disjoint captures by variables, then places each distinct capture in an application once. Even summing over stored bodies and charging a fresh binder for every capture, $10(s+1)$ bounds the new size from size $s$. Thus there are fewer than $2^{100}$ nodes before expanding names and fewer than 25 levels of expansion. The expanded syntax has fewer than $2^{3000}$ nodes.

The exact table uses at most 12,000 call keys. For a saturated call, supplying the last operand contracts at most the arity in β-steps if earlier partial calls were left intact. The body then requests at most one call per application node. A quotation key invokes at most two other keys, opening a body on a variable as above. In completion order each entry therefore costs at most $2^{101}$ times one plus the previous maximum. Allowing the root too, fewer than $2^{2000000}$ steps suffice. A β step at most squares the current vertex count. Encoding the final tree costs at most quadratically many bits. Both table bounds are far below $H_{2000}$.

**Other automatic checks.** [Weighted evaluation](188-weighted.md) returns an exact count with at most 100,000 binary digits here. [Church powers](14-score.md) give numeral indices of tower height at most 1,000 starting at two. The simply typed reduct bound in [note 192](192-score44.md) uses at most 1,000 parallel stages. All fit below $H_{2000}$ with the lifting allowance.

## The 81 remaining sources

Numbers below are **data rows in [candidates.csv](../results/reconcile46/candidates.csv)**. Rows 1–17 are 45 bits. Rows 18–81 are 46 bits. There is one goal per source here. The [case checker](../score_leaders.py) checks all source-to-goal relations, including two distinct sources at 55 and 74 with the same goal. For the rows below, equations give β-conversions. We use $I=\lambda x.x$, $K=\lambda x y.x$, $M=\lambda x.x x$, $D=C_2$.

* **1, 18** are the 43- and 44-bit winners, each under a fresh lambda. Row 1 wins at 45. Row 18 was the listed 46-bit candidate.
* **34, 64** both exceed row 18. [Note 202](202-nested-square.md) proves the strict comparison between them. Row 64 wins.
* **14, 15** fit below $H_{15000}$ by [charging the hidden barriers in a cut proof](199-score-cuts.md).
* **24, 26, 29, 30, 37–39, 44–50, 69, 70** fit below $H_{10}$ by [proof replay, a grammar and a direct count](200-bounds.md).
* **22, 31, 42, 52, 53, 58–60, 65, 67, 68, 71–73** fit below $k_4$ by [appender arithmetic](201-appenders.md).
* **10** reaches four copies of $U=\lambda x y.y(y(x y))$ followed by $\lambda x.x U$ after 14 lifted steps. [Note 113](113-right-application.md) gives the normal form with 65,534 outer copies of the variable. The checker verifies the entry, repetition parameter and starting index.

Here are bounds for every other row, all below $k_4$. Subscripts on $C$ denote numerals. Write $O_a^J=\lambda z.J^{[a]} z$ and $P_a=O_a^L$.

It suffices to keep indices below $X=G_{k_3-3}$. For the final iterates here the generator on a neutral has a normal body headed by the parameter, with at most 50 nodes after the indicated simplifications. Thus at most $50^{X+1}$ nodes suffice. Neither a rigid operand nor an unused wrapper spoils the bound. Even with quadratic encoding cost this fits below $g(X)$. For numerical estimates use $X>G_{100H_5}>H_{15000}$. With a current maximum $q\ge16$, one operation on two numerals costs at most one application of $f$. A map built from up to five such operations, iterated at most $q$ times starting at an index at most $q$, costs at most $g(g(q))$ since $f^{[5q]}(q)\le f^{[6q]}(2)$ and $g(q)\ge16q$.

### Products and diagonal calls

**2, 3, 7, 16, 19, 20, 27, 36, 40, 55, 74, 77, 79.** Write $l=L L L=P_{k_3}$ and $r=L(L L)=P_{G_1}$. Rows 2, 3 wrap $l,r$ in one binder each. Rows 19, 20 apply $l,r$ to the newly bound variable. Rows 27, 77 and 36, 79 apply them to $I$, which is fixed by $L$ since $D I=I$. Rows 7, 16 give $P_{16} K$, with $L K=D$, followed by 15 numerical steps. Row 40 gives $P_{16}(\lambda y z.L)$, hence $L^{[15]}L=P_{G_{14}}$. Rows 55 and 74 give $P_{16} P_{16}=P_{G_{16}}$.

**9, 12, 63, 66.** Replace $D$ in $L$ by $C_c$ for $c=3,4$ to get $L_c$. Row 66 uses $M D=C_4$. The square gives $O_b^{L_c}$ with $b=c^{c^c}\le H_5$. As in note 192, $L_c$ sends index $n$ to $f_c(n)=n^{c^n}$ and its action on an iterate updates the exponent by $j\mapsto j f_c^{[j]}(c)$. The update is bounded by $g(g(q))$ for $j\le q$ by the same five-operation estimate, including the final multiplication. The two triples at $c=3$ apply the update $b-1$ times or once, starting at $b$, and the squares at $c=4$ need no updates. All indices fit below $G_{2H_5+2}$.

**32, 41, 57, 80.** The shared calculation is $L^{[16]} M$, or just $L^{[2]} M$ for 57. We have $L M=D D M=O_4^M$. Since $M C_n=C_{n^n}$, the exponent update is $j\mapsto j p^{[j]}(2)$ for $p(n)=n^n$. This is bounded by $g(j)$, so $G_{15}$ suffices.

**4–6, 33, 35, 54.** Row 4 gives $C_{27} M C_3$. For $J_c x=C_c(x x)$, rows 5 and 6 give $J_2^{[4]}D$ and row 35 gives $J_3^{[3]} C_3$. Each action uses two numeral applications. For $U x=x M x$, rows 33 and 54 give $U(U D)$ with $U C_n=M^{[n]} C_n$. These are all covered by at most 60 iterations of $g$ from 16, by grouping a whole run of $M$ into one operation.

### Variants of numerical iteration

**8, 11, 13, 17, 21, 28, 43, 78, 81.** Set $R_c x=x(x C_c)$ and $W_c x=x(x C_c)x$. Both act numerically, using at most three operations. Thus $R_c R_c=R_c(R_c C_c)=C_b$ and $W_c W_c=W_c(W_c C_c)W_c=O_d^{W_c}$ for numerical $b,d$.
 Rows 8, 17 give $C_b K$ at $c=2$, with $b$ ignored binders. Row 11 gives $O_b^{R_3}$. Rows 28, 78 apply $O_b^{R_2}$ to $I$, with $R_2 I=D$, leaving a numerical iteration. Row 13 gives the $W_3$ square, 21 applies the $W_2$ square to a rigid variable and 43, 81 apply it to $I$, fixed by $W_2$. At most 20 iterations of $g$ suffice.

**23, 25, 75, 76.** Four $D$ letters in either displayed bracketing in the checker give a numeral by three exponentiations. Applied to $\lambda a b c.a$, the resulting numeral adds two ignored binders per iteration under the final lambda.

**51, 61, 62.** Let $V x=M(x D)$, $Z x=V x x$ and $P x=x(x I)x D$. Simplifying the literal $M$ in the first two bodies gives normal templates. Row 51 is $V V V$ with $V V=M(V D)$ numerical. Row 61 is $Z Z=M(Z D) Z$, again a numeral on its generator. Both indices require fewer than ten numeral applications. For 62, $P I=D$ and $P C_n=C_{2^n}$ since $C_n I=I$. Thus $P P=P D P D=C_4 P D$.

**56.** Put $A x=x D$ and $T x=x x x$. Then $T A=C_4 A=B$ appends four copies of $D$. Thus $T(T A)=B B B$. The first two copies give a spine of nine copies of $D$, so the result is $C_{H_9} B$, which appends $4H_9$ copies. Its size is $4+72H_9$.

This exhausts the checked rows. In particular the 45-bit exceptions other than row 1 have sizes below $k_4$. The 46-bit exceptions other than rows 18, 34 and 64 also have sizes below $k_4$.

## Reproduction and limits

Use Python 3.11 or later at the repository root. See [note 196](196-frontier46.md) for the verifier. These checks ran on kbld.uk.

    python3 -BO score44.py
    python3 -BO reconcile46.py /path/to/limb_verify
    python3 -BO score_frontier.py > finalists.csv
    cmp finalists.csv results/reconcile46/candidates.csv
    python3 -BO score_leaders.py

The third command reconstructs the positive source sets. The fourth catches changes in membership, spelling, or order. The last checks the 81 case premises, including the two cut graphs, exact templates and the short numerical tests. The larger inequalities are proofs on paper. This audit relies on the earlier sweep and decider verdicts, including earlier computer-assisted rankings, and does not upgrade the [Lean coverage](../VERIFICATION.md) to a formal maximum. In particular these are lower bounds on unrestricted BBλ until the missing inputs are decided or bounded.
