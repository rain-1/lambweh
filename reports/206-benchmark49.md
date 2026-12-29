# Putting the nested square between two clocks

*Lambweh note 206 · [Size checks and archive replay](../benchmark49.py) · [The 46-bit Lean result](203-square-lean.md)*

Start with the entire normal-form length of the new square. Build a tower of twos that many layers high, with that length on top. The listed 47-bit program is still bigger. Repeat the experiment starting at the 47-bit answer. Melo still wins at 49.

There is also a negative result for the search. **All 35,980,634,652 programs classified as fully normalizing in a specified 49-bit archive fall below Melo.** The panel consists of the [original sweep](135-through50.md) plus 7,564 later full positives through [the rankings snapshot](../results/rankings/remaining49.csv). The archive still listed Melo’s program as unknown. This uses earlier computer-assisted results and handwritten arguments. It leaves out the unresolved programs and separate later discoveries.

Use full β-normalization without η and count bits of the unshared BLC encoding. The comparisons concern these particular inputs. The two longer ones are the [wiki programs](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions) credited to 50_ft_lock and Gustavo Melo.

~~~text
46  0100011010000101100001011000000111001110101010
47  01000101101010000001011001101100000011100111010
49  0100011010000110011000000101101100000011100111010
~~~

## A common ruler

Write $E(x)=2^x$, $H_i=E^{[i]}(1)$ and $J(x)=E^{[x]}(x)$, with bracketed superscripts indicating iteration. For $r=1,2$ define rows

$$
F_{r,0}(x)=x^2,\qquad F_{r,i+1}(x)=F_{r,i}^{[x^r]}(2).
$$

Write $G_i=F_{1,i}$ and $B_i=F_{2,i}$. On integers at least two the rows strictly increase in their input and in their index, dominate squaring and satisfy $B_i\ge G_i$. Induct on the row, using that the first $x-1$ iterations from two already pass $x$.

Here are the exact lengths $n,m,p$ of the three outputs in order.

$$
\begin{aligned}
 f(x)&=x^{2^x}, & R(x)&=f^{[x]}(x),\\
 g(x)&=x f^{[x]}(2), & h(x)&=x R^{[x]}(2),\\
 k&=g^{[15]}(16), & n&=32\cdot 2^{h^{[k]}(1)}-28,\\
 A(x)&=E(G_x(2)), & C(x)&=E(B_{x^2}^{[5]}(2)),\\
 m&=5C(C(2))+6, & p&=5A^{[A(2)/2]}(2)+6.
\end{aligned}
$$

The first line of reasoning is [verified in Lambweh](203-square-lean.md), the other two in [Church Growth 385](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/385-melo.md). To see the pairing, put $M=\overline 2$ for Church two, $T=\lambda g y.(y^{[r]}g)M$, $U=T T$ and $Y_j=T^{[j]}M$. Then $Y_j\overline x$ gives the numeral for $F_{r,j}(x)$ by induction, since $T$ calls its first argument $x^r$ times starting at $M$. Also $U\overline x$ gives $Y_{x^r}$. On the second application use $Y_i T=_\beta Y_{i+r-1} M$ for $i>0$ inside $U Y_i=(Y_i^{[r]}T)M$ up to β. For $r=1$ the pair gives $A(x)$, for $r=2$ it gives $C(x)$ since $B_{i+1}(2)$ uses four calls to $B_i$ and one more is waiting.

At $r=2$ the 47-bit source gives $T T T=_\beta(T U) M$, four calls to $U$. At $r=1$ the 49-bit source gives $(T U)((T U) M)$, first two calls to $U$ then $A(2)$ more. Each pair returns an even numeral. Each output numeral of index $v$ costs $5v+6$ bits.

### The two tower gaps

**First, $J(n)<B_4^{[2]}(2)<m$.** We have $f(x)\le B_1(x)=2^{2^{x^2}}$ for $x\ge2$ by $x2^x\le 2^{x^2}$. Then $g(x),R(x)\le B_2(x)$. For $g$, one extra call after $x$ pays for multiplication by $x$ through squaring. For $R$, first take $x$ calls to reach $x$ from two. In both cases $x^2$ calls suffice. Similarly $h(x)\le B_3(x)$, with $h(1)\le B_3(2)$.

Put $b=B_4(2)=B_3^{[4]}(2)$. We have $k\le B_2^{[16]}(2)$ since $B_2(2)>16$. Already $B_3^{[2]}(2)$ uses more than 18 calls of $B_2$ in its last step. So $b>k+2$. Starting at two, $k$ calls of $B_3$ bound the index of the square and one more covers its length since $B_3(x)>32\cdot2^x$ for $x\ge2$. One further call covers $J$ as $B_3(x)$ runs $B_2$ at least $2x$ times from two. Thus $J(n)<B_3^{[k+2]}(2)<B_4(b)$, still within the first five calls in $C(2)$.

**Next, $J(m)<A^{[6]}(2)<p$.** We can sharpen [the general row comparison](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/388-spines.md) at $r=2$ to $B_i(x)\le G_{2i}(x)$. Indeed $G_{2i+2}(x)$ repeats $G_{2i}$ exactly $G_{2i+1}^{[x-1]}(2)$ times. This count is at least $x^2$, starting at four or more for $x=2$ and at least squaring on each increment. This proves the induction. Two extra rows at input two similarly cover five calls, so

$$
 C(x)\le A(2x^2+2)< A(A(x)).
$$

Here $G_x(2)\ge(x+2)^2$ by repeated squaring from $G_1(2)=16$. Hence $A(x)>2x^2+2$ and $A(x)>5x+6$. Consequently $m<A^{[5]}(2)$. Also $G_x(2)\ge J(x)$ for $x\ge2$. Start at $G_2(2)=2^{65536}$ and use $G_{x+1}(2)\ge E^{[2]}(G_x(2))$ and $x+1\le E(x)$. This proves the stated gap, since $A(2)/2>6$.

**A reusable cutoff.** If $X\le G_j(s)$ for $2\le s\le t=C(2)$ and $j+2\le t$, then $J(X)<m$. Indeed $G_{t-1}(2)\ge t$, and $G_t(2)$ makes a second call at that argument. Hence $X\le G_t(2)\le B_{t^2}(2)$. The next call of $B_{t^2}$ covers $J$ by the same argument as for $B_3$. In particular this covers $G_{4002}(400)$ and ample extra rows for encoding overhead in [the orbit method](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/393-literal.md).

## Turning intersection proofs into size bounds

For a closed term with a [strict intersection derivation](148-intersections.md) of **clean result** let $d$ bound its arrow depths. Depth counts one plus the maximum of the domain components and result, with atom at zero. A clean type has no empty domain anywhere. Internal empty domains are allowed.

**Claim.** At most $d$ complete parallel β-developments suffice for a normal form. Thus for an input through 50 bits its length is below $H_{d+8}$.

Develop children first and contract at the parent exactly when the original parent was a redex. Use the same development in every premise for a repeated operand, and develop even untyped syntax. Call a redex demanded if the derivation visits its application, grading that visit by the operator's arrow depth. Rebuild the typing from the developed premises. At each contraction substitute the developed operand derivation of the type selected by each bound-variable occurrence. The empty domain is safe since there are no such demanded occurrences. This is the ordinary substitution proof with all component choices retained.

An application surviving as a demanded redex was either already produced inside a child development, or became a redex because its operator changed to an abstraction. The latter happens when substituting at a variable of a domain component type, or exposing the result of a contracted application. In either case its operator type is strictly shallower than the corresponding contracted arrow. Copying an operand copies only already-developed premises. Thus the maximum demanded grade falls each round, counting zero for no demanded redex. A redex buried only in a skipped argument cannot suddenly gain a derivation by substitution.

At zero there is no redex at all. With clean result and clean variable assumptions, entering a lambda preserves cleanliness. Otherwise the typed operator spine must have variable head, since an abstraction there would be a demanded redex. The head's clean type forces every argument to have at least one clean premise. Recurse on those premises. This last step is why an arbitrary unclean result would be insufficient. One parallel round on $v$ syntax nodes gives at most $2^v$ nodes by structural induction, using the product of child sizes at a substitution. Restoring a closed encoding costs at most $v(v+2)$ bits.

The [script](../benchmark49.py) rechecks explicit certificates and takes the maximum depth in the arrow table. For a [compressed proof](154-compressed.md), including [erasure](156-erasing.md), let $w$ be the number of visits after expanding memo hits and $a$ the largest local simple graph. Use $d=10(w+1)(w+a+1)$. To see why, unfold the calls and take a fresh copy of the local graph at each visit. Connect each exported parameter by the recorded map. The simple types are acyclic, since a child instantiates its parameters from the parent and adds only private arrows. Their total depth is at most $wa$ by counting vertices. Set all final free parameters to atoms. To restore intersections, a pending stack has at most $w$ frames since only an application visit pushes. A neutral occurrence adds at most one arrow per pending argument, an abstraction one arrow collecting its demands. A cut uses simple arrows. Aliases forward existing demands and add no depth. Gathering repeated demands as siblings never sums their depths. Equivalently, reconstruct the types bottom up on the unfolded visit tree, allowing $w+1$ additional levels per visit beyond the simple bound. This is below the stated estimate. The rank ceiling alone would not have supplied such a bound.

All rechecked depths are below $2^{4096}$, so even these crude bounds lie below the square. For example $H_4=65536$ and $k\ge g(16)>H_7$, while every $h$ step after the first exceeds an exponentiation. The script finds 38 covered 47-bit sources, 50 at 48 and 130 at 49. These are counts of distinct archived sources, including auxiliary panels.

## The 49-bit archive

The [sweep totals](../results/sweep/summary49.json) account for every archived baseline positive. The two early filters explicitly completed their small outputs. The remaining 393,709 sources were certified on reduced goals. We use the sweep's source-to-goal accounting, checking the digest of the [positive and negative goal stream](../results/sweep/full49.goals.gz). There was no transfer of old positive evidence into the full census here. Among the successful distinct goals, 166,108 were finite application tables and 7,433 shorter index queries. The other 1,563 were 919 hoisted cases, 637 words and seven fixed iterates.

The [size audit](197-audit.md) bounds the application tables by unrolling their successful calls. The same proof applies with at most 26 source nodes including the extra binder. For hoisting one may increase the per-call bound to $2^{120}$ and the expanded syntax bound to $2^{4000}$, keeping the total below $H_{2000}$. For the shorter index queries use the classified maxima at 43 and 44 by padding. Restoring rigid names after goal reduction adds at most 49 bits per occurrence. Each omitted piece comes from at most 49 bits after shrinking. Even a factor of $10^4$ on one plus the largest goal length covers this context. This argument bounds full syntax lengths, irrespective of how much WHNF work the input needs.

Reconstruct the additional positives by joining the thin search by full goal and subsequent positive decisions by source through the rankings panel. Of 7,564 distinct sources with original full status unknown, 1,785 contain a literal numeral of index at least two. All those lose by [Church Growth 403](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/403-boundary.md), whose unique winner in that class was absent from our positive panel. A literal here is a **syntax subtree**, not a bit substring.

| Test on the union of 1,563 selected earlier goals and the later goals | Distinct goals |
|---|---:|
| Weighted counts | 5,172 |
| Hoist | 1,569 |
| Church powers | 980 |
| Simply typed reduct | 665 |
| No first-pass bound | 529 |
| Total | 8,915 |

Among the 529, 128 lack literal numerals. A larger weighted budget covers 87, and [eager and lazy proof replay](200-bounds.md) covers another four and two. The latter proof still uses fewer than 1,000 child calls per entry at the new size. All these estimates are below $H_{2000}$. The 35 remaining nonliteral goals are not 35 sources. We check the original sources again to avoid assuming a literal in a goal was already present at launch. Exactly 37 nonliteral later sources need more work. The intersection argument above covers 20 and the last 17 follow below. The eight earlier goals requiring more work all have literal numerals **in the goal**. We handle them directly.

### Eight right-application goals

Use $A_m x=x\,\overline m$, $R_y x=x\,y$ and $I x=x$. Five cases are trees of five copies of $A_3$. Three special contexts use $A=A_2$.

* $(\lambda u.u\,u\,(\lambda v.v\,u)\,u)A$ gives $\overline4 R_A A$, a spine of five copies of $A$.
* For $B x=x\,x\,A$, the term $B(B(\lambda y.B))$ gives $B(B A)$, with $B A=A A A=\overline{16}$ up to β.
* For $F x=x A R_x$, the square $F F$ gives $A A R_A R_F$, then $R_F A A A A$, then $F\,\overline2\, A A A$. Its prefix $F\,\overline2$ gives $R_{\overline2}\,\overline2\,\overline2$.

These finite expressions only need numerals and appenders $P_j=\lambda x.x\,\overline m\cdots\overline m$ with $j$ operands at a common $m$. A pair of numerals gives exponentiation. A numeral on $P_j$ multiplies the count. An appender on either kind leaves a numeral after at most the sum of both counts plus one numeral operations. For indices and counts at most $q\ge16$ this is bounded by $G_1^{[2q+1]}(q)\le G_3(q)$, since $G_1$ covers exponentiation of bounded inputs and $G_2^{[q-1]}(2)>3q+1$. Fewer than twenty pair operations suffice, so even with encoding and context this is below $G_6(100)$.

### The last seventeen

**Twelve forwarding expansions.** Four sources contract by η to 40 bits, seven to 42, one to 43. Use the [lifting argument](139-eta.md) one η step at a time. After lifting the smaller program's β-normalization we have the smaller normal tree with wrappers $\lambda x.t\,x$ at its nodes. Stacks of wrappers fuse by β, and a wrapper on a lambda drops by β. Along a neutral spine, normalize each child and peel operator wrappers by feeding them the next operand. This leaves at most one wrapper per original node. Thus one expansion costs at most a factor of four in node count. Repeating for up to eight expansions and restoring the quadratic encoding cost still leaves these outputs far below the square by [the 43/44 bounds](197-audit.md). No η rule enters the score.

**One multiset.** The exact example of [the saved multiset proofs](../results/rankings/proofs.csv) has rank eight after three preliminary steps. Here is a general size consequence. Start a segment with at most $q\ge 100$ nodes. Each contraction at most squares the node count. With just one rank there are at most $q$ steps, giving a node bound $q^{2^q}\le G_1(G_1(q))\le G_2(q)$. More generally suppose every interval with only the bottom $d$ ranks changing costs at most $G_j(q)$ nodes including all intermediate states. With one extra changing rank there are at most $q$ contractions at that top rank. The intervening intervals of lower ranks and the individual contractions therefore cost at most $G_j^{[2q+1]}(q)\le G_{j+2}(q)$. This uses the lexicographic descent, including intervals in which still higher coordinates are fixed. Nine ranks give $G_{18}$. The three initial steps stay below $G_2(1000)$ nodes, and one more squaring with slack covers the encoding. Together these fit below $G_{22}(1000)$. The script rechecks the rank inequalities.

**Four right-application returns.** Ignore at most two unused outer binders. Put $D x y=y^{[r]}(x y)$, $A x=x D$, $F x=x A$ and $T_i=D^{[i]}D$. The programs with $r=2$ give $F F F$, $A(A(A A))A$ and $A I A A A$. The fourth with $r=3$ gives $A(A A)A$. As in [note 113](113-right-application.md), $T_i D$ gives $T_{ri+1}$, and $T_i A$ gives $D A$ with $ri$ arguments $D$. The first such argument produces $T_{r+1}$. Each remaining one updates $j$ to $rj+1$.

Indeed $A A=T_1$, $A I A A A$ reduces to $D A A A$ then $A^{[r]}(A A) A$. Also $F F F$ gives $T_1 F$, then $D F$ with $r$ arguments $A$. The first of those gives $A^{[r]}(F A)=A^{[r]}(A A)$ up to β. Thus the three binary cases all reach $T_7 A$, hence $T_{32767}$. The ternary case reaches $T_4 A$ and needs just eleven updates from four. The normal form of $T_j$ is $\lambda x.x^{[rj]}(\lambda y.y^{[r]}(x y))$. All four are small by this standard.

## Replay and limits

From the repository root run

    python3 -BO benchmark49.py
    python3 -BO benchmark49.py --archive

The first replays the type certificates and checks all three source shapes. The second additionally checks the sweep goal classes, runs the size filters, reconstructs the later positives and matches the exceptional terms. The comparisons use paper proofs above and the published computational classifications, including the independent numeral census in Church Growth. This is not a Lean proof of an archive maximum. In particular it says nothing conclusive about the [remaining 49-bit questions](../results/rankings/remaining49.csv) outside the stated classes.
