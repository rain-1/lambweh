# Three nested loops, a changed binder and a self-reproducing stack

*Lambweh note 260 · [checker](../search260.py) · [triple square](258-scoreboard.md)*

The 50-bit triple square T is so large that **every successful proof with at most three nested loops** in the bounded replay model below gives an output strictly smaller than T. Changing one precision parameter drops two deep proofs into this regime. Another normalizer uses Melo's program with one changed reference. Meanwhile a family of programs using Church numerals to manufacture stacks of pending calls diverges before the first lambda.

Throughout use ordinary call by name for weak head, full β without η for normalization and unshared BLC bit lengths for scores. Rows are one-based data rows of the [50-bit rankings snapshot](../results/rankings/remaining50.csv), before filtering. The [48-bit rows](../results/rankings/remaining48.csv) have the analogous numbering.

## Depth three

Use $C_n=\lambda f z.f^{[n]}z$ for positive Church numerals. Bracketed exponents count iterations. Adopt the functions of [note 258](258-scoreboard.md)

$$
 f(x)=x^{2^x},\quad R(x)=f^{[x]}(x),\quad g(x)=x f^{[x]}(2),
 \quad h(x)=xR^{[x]}(2),
$$
$$
 k=g^{[15]}(16),\quad e=h^{[k]}(1),\quad
 p(j)=g^{[g^{[j-1]}(16)]}(j),\quad d(a)=h^{[p^{[a-1]}(k)]}(a).
$$

Then $d(1)=e$ and T scores $32\cdot 2^{d^{[e]}(1)}-28$ bits.

Set $K=2^{100000}$. Use the bounded model of [note 205](205-archive48.md) for positive-iteration proofs and [note 207](207-archive.md#bounding-iterations-when-the-exact-count-is-gone) for action proofs. After expanding the acyclic proof with its loops **left symbolic**, there are fewer than K static instructions, including all alternatives. Concrete numerical indices, lengths and quoted tree sizes initially fit in K. Each elementary instruction can update a common bound x on these quantities to at most $f(x)$. A loop executes at most x times, measured at its entry. Depth counts nested uses of the loop rule, including the depth of any reused premise.

The model covers `archive48.depth` with at most 3,000 judgments and 512 children per judgment in note 205, and `archive_bounds.classify` with 3,000 charged visits in note 207. As there, a proof of a periodic transition needs to be uniform in the represented terms. Each iteration replays a checked transition on the actual values.

* A loop at depth one from $x\ge K$ spends at most $Kx$ elementary updates. Two calls of R cover them because $R(x)\ge x^2\ge Kx$. A depth-one sequence fits in $2K$ calls of R.
* A depth-two loop spends at most $2Kx$ calls of R. Since $h(x)>2Kx+x$, the $h(x)$ calls of R from two inside $h(h(x))$ suffice. A depth-two sequence fits in $2K$ calls of h.
* A depth-three loop spends at most $2Kx$ calls of h. Now $k>3K$ already from $f(16)=2^{262144}$, and $p(j)\ge 2j$ for $j\ge16$. Thus $p^{[x-1]}(k)\ge k2^{x-1}>2Kx$. One call of d covers this entire loop. A depth-three sequence fits in $K$ calls of d.

Each sequence estimate also pays for instructions between loops, since a single lower-level instruction costs no more than a loop of its enclosing bound. In particular every quoted tree has at most $q=d^{[K]}(K)$ nodes. The triple square has a spare margin of at least two more d applications, since $d(1)=e>3K$.

**Restoring the score.** Confluence handles preliminary β reductions. Replacing identified rigid variables by their original names preserves the shape and hence the node count. When a single normalized goal with v nodes sits in the surrounding syntax left by non-growing contraction and decomposition, at most 50 additional nodes suffice. Thus the closed BLC score is at most $(v+50)(v+52)$. More generally even up to K insertions of trees of at most q nodes, another K nodes of fixed syntax and a factor $4^K$ for bounded restoration would give at most $b=4^K(Kq+K)$ nodes. A closed tree then costs at most $b(b+2)$ BLC bits. This is less than $2^q$ since $q\ge K^2$ and $\log_2(b+2)\le 2K+2+\log_2 K+\log_2 q$. Thus the score is below $d(q)$ and below T. The argument requires a separate restoration guarantee when applying it to other reductions.

## Seeing exactly four

The [ordinary action prover](../archive_bounds.py) retains exact counts 1, 2 and 3. Starting at four it stores the least integer at least four having the right residue modulo four. This can spend a full induction level to perform just four calls.

`Orbit8` instead keeps 1 through 7 exact. At eight or above store the least representative at least eight with the same residue. Products and positive powers still respect the abstraction. With an unknown large input a product cannot be small, and a power can be small only when its base is one. Powers of an odd base depend only on parity modulo four, and an even base raised to at least two is zero modulo four. Thus periods one, two and four and the minimum-count check work unchanged. Exact iterations are unrolled, charging each call against the 3,000-visit limit.

| Row | Initial depth | New depth | Charged visits |
|---:|---:|---:|---:|
| 4326 | 5 | 3 | 2,267 |
| 4332 | 4 | 3 | 419 |

Both normalize below T by the depth-three estimate. This is a change in the cost of the proof, with the original lambda terms unchanged.

## 4793. Moving one reference to the outer binder

    01000110100001100110000001011011100000011100111010
    (λx.x x) F                 D = C₂
    F x = x (x (λy z.z x D))

In [Melo's program](206-benchmark49.md) the innermost application uses y instead of x. The extra bit changes the mechanism completely. Write $V_t z=z\,t\,D$ and $U_t=\lambda y.V_t$. Then

$$
 F U_t\to^* V_t,\qquad F V_t\to^* V_t^{[3]}D.
$$

Indeed $V_t U_{V_t}$ gives $V_{V_t}D=D V_t D$ by reduction. Now $F F$ gives $F V_F$, hence $V_F^{[3]}D$. Also $F D$ gives $U_D$, so

$$
 V_F D\to^* V_D,\quad V_F V_D\to^* C_{16},
 \quad V_F C_{16}\to^* F^{[16]}D.
$$

For the second identity use $V_D F D=F D D D$ up to β and then $V_D D=D D D$.

For any positive n the iterate $C_n U_{C_n}$ is β-convertible to $U_{C_n}$, since this is a constant function. Thus $F C_n=_\beta U_{C_n}$. Each three applications of F to a numeral therefore yield $V_{C_n}^{[3]}D$. The arithmetic of one such V application is

$$
 V_{C_n} C_m=_\beta C_{2^{n^m}}.
$$

Put $r_n(m)=2^{n^m}$, $w(n)=r_n^{[3]}(2)$ and $a=w^{[5]}(2)$. The sixteen applications finish at $U_{C_a}$ with exact score **$5a+32$ bits**. All numerical steps are finite, and the displayed term is normal. Each of the fifteen arithmetic updates fits within two f updates on a bound at least K, since $n^m\le f(x)$ when $2\le n,m\le x$. The depth-zero estimate suffices.

## Multiplying the stack

Use separate notation. Fix a positive Church numeral D and one of three seeds

    K = λz.D        L = λz.z D        V = λz.z (z D).

For nonnegative s and positive r,a, form

$$
 X x = x^{[s]}((x^{[r]} B)\;\underbrace{x\ \ldots\ x}_{a}).
$$

**Theorem.** $X X$ never reaches a lambda under any of these hypotheses.

* $s\ge1$ and B any of K,L,V.
* $s=0$, $a\ge2$ and either B = K with a odd or B = L,V with a even.
* $s=0$, $a=3$, $r=1$, B = L.

For example, row 4726 uses K, Church two and $(s,r,a)=(1,3,1)$. The theorem also applies to an arbitrary number of further operands.

**Block rules.** A block of j copies of a lambda Y is $P_j(Y)=\lambda z.Y^{[j]}z$, using literal Y at one. Then $C_i P_j(Y)$ reduces to $P_{ij}(Y)$ by expanding compositions under the binder, and $P_j(Y)t$ gives $Y^{[j]}t$. At product one, contract the fresh application of Y under the binder. This uses β alone. A numeral applied to a numeral gives a numeral. Here and below all indices are positive.

Each X sends numerals to numerals. For B = K, $C_m^{[r]}B$ reduces to K, then the first argument yields D. For L and V the same power yields a B block. Applying this block to $C_m$ gives a numeral because B sends numerals to numerals. All remaining applications and the s outer calls are numerical.

**First two cases.** We also have that X B gives a numeral. For K this follows from alternation between K and D after feeding K more copies of itself, with a final outer K when s is positive. For L and V, B B is a numeral. Indeed L L gives D D and V V gives V(V D). Thus $B^{[r]}B$ gives a numeral. Appending B operands alternates between a B block and a numeral. Applying B to a B block gives a numeral too, since for L one supplies D to the block, and for V one then applies the block again. This proves the claim.

Set $P_j=P_j(X)$. Then $P_j^{[r]} B$ yields a numeral $C_m$ by the preceding claims. Hence

$$
 X P_j\to^* X^{[sj]}(P_{mj}\;\underbrace{P_j\ \ldots\ P_j}_{a-1}).
$$

If $a\ge2$, the inner expression already exposes $X^{[mj]}P_j$ with possible further arguments. If $a=1$, at least one of the $sj$ enclosing X calls is present.

**Last case.** Write $W_i=P_i(L)$. Now X L produces an L block because three appended L operands follow L L. Also X maps L blocks to L blocks. In fact

$$
 X W_i\to^* (W_i L) W_i W_i W_i.
$$

Here $W_i L$ gives a numeral, applying that to $W_i$ gives an L block, applying the latter to $W_i$ gives a numeral since $L W_i$ does, and the final argument gives an L block. Consequently $P_j L$ yields some $W_i$. In $X P_j$ the next argument gives $W_i P_j$, a numeral since $L P_j$ gives $P_j D$ and X preserves numerals. The remaining two arguments give $P_{mj} P_j$ for some m, again yielding $X^{[mj]} P_j$.

**Descent.** In all cases X applied to any y demands y with further operands, since r is positive even when s vanishes. Thus each instance $X P_j$ reduces to a new such instance in demanded operator position, with possible trailing operands. Start with $j=1$. The first β step at X is forced. By the [head-cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) subsequent compatible contractions cannot increase finite head cost, nor can discarding trailing operands. If a cost were finite a minimal such cost would decrease, impossible.

`loop` tests membership by parsing the three counts and the seed. It also follows a demanded operand when it can prove that operand diverges at weak head. Merely diverging in full normalization is insufficient for this shortcut. Opening an initial binder or following an operand of a rigid head gives only a full negative. An erasing control is included in the replay.

## Three returns to the same trap

Here D is Church two again. Use the local names

    L x = x D x       J x = x (x D) x
    A x = x L         B x = x J         C x = x (x L).

For either $Y=L,J$, Y sends a numeral to a numeral, $Y Y$ produces a Y block, and Y preserves Y blocks. Indeed $Y D$ gives a numeral. Thus $L L=L D L$ gives an L block and $J J=J(J D) J$ gives a J block. On a block P, $P D$ is a numeral and so is $P(P D)$. The final P operand in the L or J equation therefore yields a Y block.

| Row | Source after first step | Reduction | Return rule |
|---:|---|---|---|
| 1959 | $A(A A) A$ | $(L L L) A$ | $L A\to^* L(L A)$ |
| 2474 | $B B B$ | $(J J) B$ | $J B\to^* J(J J) B$ |
| 2554 | $C C C$ | $C(C L) C$ | $L C\to^* L^{[4]}C$ |

Each reduction gives a nonempty Y block applied to the displayed final operand. For the third, $C L$ produces $L(L L)$ and C maps L blocks to L blocks by $C P=P(P L)$. Here $P L$ is an L block. Both Y operators demand their first operand. The return rules therefore reproduce the same demanded call beneath any enclosing powers of Y. Each starts with a forced contraction. The same descent proves weak-head divergence for all three.

## Replay

Run `python3 -B search260.py`. The checker verifies the two orbit depth changes, source identities, finite reductions for the modified Melo program and three return rules, and controls on the family matcher. The estimates, inductions and head-cost arguments are mathematical. The recognizer does not decide the unrestricted 50-bit ranking or certify all programs with a literal Church numeral. A missed pattern or exhausted budget gives no conclusion.
