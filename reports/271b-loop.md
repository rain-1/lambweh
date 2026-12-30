# Seven copies, two spines and one demanded loop

*Lambweh note 271b · [Automatic test](../loop271.py) · [The crossover](271-crossing.md) · [The period-four table](264-binary.md)*

**The first failure of full normalization is at seven copies, both down the left spine and down the right.** This holds with *any positive even Church numeral* as the seed. Different parentheses already produce a weak-head diverger at four copies. The balanced tree tests divisibility by three.

Write $D=\bar c=\lambda f z.f^{[c]}z$ for even $c\ge2$, where brackets in superscripts denote iteration. Let $X=\lambda x y.x\,D\,y\,x$. The two spines are

$$
 S_1=X,\quad S_{j+1}=S_j X,\qquad
 Y_0=X,\quad Y_{i+1}=X Y_i.
$$

Thus $Y_{j-1}$ has j copies. The source $(\lambda u.T[u])X$ uses one copy of X and a tree of variables. This costs $26+5c+4j$ bits for j variable leaves. We use ordinary call by name to the first lambda and full β-normalization without η. A normal form means one exists, with no assertion about every strategy.

| Copies | Left spine | Right spine |
|---:|---|---|
| 1 through 6 | Full normal form | Full normal form |
| 7 | Reaches λ, no full form | Reaches λ, no full form |
| 8 onward | No weak head | Reaches λ, no full form |

Here are all five shapes at four leaves, in BLC with $c=2$. At that seed they each cost 52 bits. The verdict column covers all positive even c.

| Shape | BLC at two | Verdict |
|---|---|---|
| $((X X)X)X$ | `0100010101101010100000010101110000001110011101010110` | Full normal form |
| $(X(X X))X$ | `0100010110011010100000010101110000001110011101010110` | No weak head |
| $(X X)(X X)$ | `0100010110100110100000010101110000001110011101010110` | Reaches λ, full form iff $3\mid c$ |
| $X((X X)X)$ | `0100011001011010100000010101110000001110011101010110` | Full normal form |
| $X(X(X X))$ | `0100011001100110100000010101110000001110011101010110` | Full normal form |

## The table retains a square

Keep the seed D fixed throughout. Allow a second variable base by setting $z_i(a)=X^{[i]}\bar a$ for any positive even a. Use $x_i=z_i(c)$, $A=x_1$, $U=Y_1=X X$, $V=Y_2=X U$, and define

$$
 k=c^c,\qquad q=c^{c^k}.
$$

In fact $A y=y^{[k]}D$, $U y=(A y)X$, $U D=[X]_q$ and $V y=(X^{[q]}y)U$. Here $[f]_b=\lambda t.f^{[b]}t$ for $b>1$, using f itself at one copy.

At index zero use positive even numerals, with the index of the numeral as its length parameter. At index $j>0$ use blocks of $z_j(a)$ of length one or even length at least four. These lengths count iterations, not bits. Applying $z_i(a)$ for $i\ge1$ to such a value of index j and length b gives an output of the following index. All congruences in the table are modulo four.

| Row i | Output index |
|---|---|
| 1 | $j-1$ if $j\equiv3$, otherwise 0 |
| $i>1$, $i\equiv1$ | 0 |
| $i\equiv2$ | $i-1$ at $j=0$, zero at $j\equiv1$, otherwise $j-1$ |
| $i\equiv3$ | $i-1$ |
| $i\equiv0$ | $i-1$ at even j, otherwise zero |

The output length is at least $\max(4,b^2,2b)$ and is **the square of an even integer**.

To check the extension of [the original proof](264-binary.md#404-four-rules-plus-one-exception), use its induction on the maximum index, proving the new row on older inputs before the new column in increasing row order. All assertions quantify over the bases independently. The changed first row is

$$
 z_1(a)y=y^{[c^a]}\bar a.
$$

Here $c^a$ is even and at least four, exactly what the orbit calculation needs. On numerical input $\bar b$ the answer has length $a^{b^{c^a}}$. Every later row still begins with $z_{i-1}(a)D$ acting on y, then appends $z_{i-1}(a)$. No index rule depends on equality of bases.

For the square assertion the first numerical result is an even base raised to an even exponent. In any other numerical lead of length m acting on a numeral $\bar b$, the resulting block has length $b^m$, also an even square. All other results either end in an earlier indexed call or turn an earlier numerical output into a block of the same length. This proves the invariant by the same induction. Every such length is therefore a multiple of four and is **zero or one modulo three**.

All these positive-index operators normalize and send variable-headed normal arguments to variable-headed normal forms by the [neutral argument proof](264-binary.md#the-whole-family-of-even-seeds). Equivalently, a numerical lead iterates the neutral on a lower normalized term, and a block lead iterates a lower operator on the neutral then appends a lower normalized term.

## Letting X be the argument

For a row $i\equiv2$, let h be the numeral index of $z_{i-1}(a)D$. Thus $z_i(a)y=y^{[h]}z_{i-1}(a)$. On any positive block $[X]_b$, the answer is $z_{i-1+bh}(a)$, at an index congruent to one. The second call of row i gives a numeral. Further calls alternate between index $i-1$ and zero. Hence an even number of at least two calls gives a numeral.

We need two more rules on X itself.

1. For $i\equiv0$, $z_i(a) X=(z_{i-2}(a)^{[m]}X)z_{i-1}(a)$ for an even square $m\ge4$ obtained from the lead $z_{i-1}(a)D$. The preceding calculation makes the parenthesized term numerical. The result is a block of index $i-1\equiv3$.
2. For $i\equiv3$, $z_i(a) X$ gives a block of index $i-1$. For $i>1$ congruent to one it gives a numeral. Prove these two claims together in increasing row order. At three, $z_1(a) X=z_{c^a}(a)$, and the next call of row one gives a numeral since $c^a\equiv0$. The remaining calls stay numerical before the final application to $z_2(a)$. At higher rows congruent to three the repeated row $i-2$ already gives a numeral on X, then stays numerical. At rows congruent to one above one, the repeated row $i-2$ returns a block of index $i-3$. Its even length is at least four. Applied to index $i-1$, which is even, this runs row $i-3\equiv2$ to index zero by the [even orbit rule](264-binary.md#404-four-rules-plus-one-exception).

The lengths of the blocks returned in both rules are squares of even integers, since the numerical calls producing their lengths are table calls.

## A three-cycle for U

A call of $U y=(A y)X$ moves through these three classes in order and repeats.

| Input | Output | Reason |
|---|---|---|
| Even numeral | X-block | A gives a numeral |
| X-block $[X]_b$ | Block of index $kb-1\equiv3$ | $A[X]_b=x_{kb}$, then apply rule 1 above |
| Block of index $j\equiv3$ | Even numeral | A runs row j on D a multiple of four times, giving a block of index $j-1\equiv2$ whose even number of calls on X returns a numeral |

An input of index congruent to one also goes directly to an X-block, since row one or a higher such row iterated on D returns a numeral.

**Numerical closure of V.** For every even $a\ge2$, $V\bar a$ gives an even numeral of index at least four. To see the role of the square invariant, write

$$
 V\bar a=z_q(a)U=(Z^{[m]}U)z_{q-1}(a),\qquad
 Z=z_{q-2}(a),\qquad
 Z y=y^{[h]} z_{q-3}(a).
$$

Here m and h are the lengths from $z_{q-1}(a)D$ and $z_{q-3}(a)D$, both even squares. The first Z call iterates U exactly h times from index $q-3\equiv1$.

* If h is zero modulo three, that first result is numerical. Each remaining Z call alternates between index $q-3$ and zero. After m calls we are at $q-3$.
* If h is one modulo three, the first result is an X-block. The second call yields an index congruent to one. The third gives a numeral. Since m is even and at least four, the final result is again at $q-3$.

There is no third possibility. The block of row $q-3$ now acts on $z_{q-1}(a)$. This row is congruent to one and larger than one, so even the first call is numerical and every remaining call stays numerical.

## The demanded loop

Set $V D=\bar a$ by numerical closure and put $b=c^a$. Then

$$
 Y_3 y=y^{[a]}V,\qquad
 Y_3 D=[V]_b,\qquad
 Y_4 D=(V^{[b]}D)Y_3=[Y_3]_h
$$

for some $h\ge4$. In the third equation the numeral index h exists by iterating the closure lemma. Consequently

$$
 Y_5 D=Y_3^{[h]}D\,Y_4,\qquad
 Y_3^{[2]}D=[V]_b^{[a]}V=V^{[ab]}V.
$$

Every $Y_3 t$ reduces to an application headed by t. So does $V t=(X^{[q]}t)U$, by repeatedly expanding $(X s)w=s D w s$. We can therefore bring $V V$ to the head of $Y_5 D$ with further arguments pending. Strip all but two of the h outer $Y_3$ calls and all but one of the $ab$ calls of V.

For $i\ge6$ and **every** term t, $Y_i t$ brings $Y_5 D$ to the head, by repeating $Y_i t=(Y_{i-1}D)tY_{i-1}$. In particular

$$
 V V\to^* Y_{q+2}U\to^*(Y_5 D)\,\cdots\to^*(V V)\,\cdots .
$$

This proves divergence in weak head. If any stack allowed $V V$ to return, take a shortest successful call-by-name computation over all stacks. The first contraction exposing the body of $V=X U$ is forced. After that, compatible β steps cannot increase a finite weak-head cost by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). The displayed reductions would give another successful call to $V V$ with a strictly smaller cost, a contradiction. For the direction of reduction, keep an atom bare when it occurs once. A positive numeral on another numeral reduces forward to the exponential by contracting beneath both binders. On a block of length d it gives a lambda with n nested block calls. Contract these inside the lambda to obtain $dn$ copies. In the loop the numerical multipliers are at least two, so this never requires replacing a one-copy expansion by an atom. When a block is used immediately, simply expand it on its pending operand. These choices give forward contractions throughout, including inside the already formed arguments. This argument also rules out weak head for $Y_5 D$ and for all $Y_i t$ with $i\ge6$, with any further stack. In particular $V X\to^*Y_q U$ has no weak head.

## The two spine thresholds

Every right spine exposes a lambda. $Y_0$ is normal and $U y=(A y)X$ sends a variable-headed normal y to a neutral normal form. So does $V y=(X^{[q]}y)U$, since for fresh w the successive forms $T_0=y$, $T_{j+1}=\lambda w.(T_j D)w T_j$ satisfy $T_j D$ neutral by induction. Opening $Y_3$, $Y_4$ and $Y_5$ on a fresh variable yields, respectively,

$$
 y^{[a]}V,\qquad (V^{[b]}y)Y_3,\qquad (Y_3^{[h]}y)Y_4 .
$$

Each normalizes by the same neutral argument reasoning. For $i\ge6$, the opened body $Y_i y$ has no weak head even with y fresh, so the lambda has no full normal form.

For the left spine, $S_1$ and $S_2$ are X and U. The next steps are

$$
 S_3=x_k X=[x_{k-1}]_n,\qquad
 S_4=x_{k-1}^{[n]}X=[x_{k-2}]_m,\qquad
 S_5=x_{k-2}^{[m]}X=\bar\ell,\qquad
 S_6=[X]_\ell.
$$

Here n and m are even and at least four. The first two results follow from the rules on X for rows congruent to zero and three, and row $k-1$ keeps giving index $k-2$ thereafter. The fifth uses the even return of row $k-2\equiv2$ on X. Its second call already has length at least four, and each subsequent call at least squares the length, so $\ell\ge 6$. All four results normalize by the neutral arguments above. Finally $S_7=Y_\ell$ reaches a lambda but lacks a normal form. Applying it once more cannot reach weak head. For this last conclusion the reductions into $Y_\ell$ can again be performed under the pending arguments, so the residual lemma applies.

## A test for divisibility by three

The balanced four-copy tree reduces to

$$
 U U=(U^{[k]}D) X.
$$

If three divides c then three divides $k=c^c$, so the three-cycle returns a numeral on D. Applying it to X gives a normalizing X-block. Otherwise $c^c\equiv1$ modulo three because c is even. Now the cycle gives $[X]_s$ on D. The final U acts on an even numeral of index $a\ge2$, so $s=c^{a^k}\ge 2^{2^4}>6$. The result $Y_s$ exposes a lambda and has no full normal form.

The only remaining four-leaf shape is $X S_3$. Opening it on a fresh y yields $(S_3 D)y S_3$. The table normalizes $S_3 D$ to a numeral or an indexed block, which gives a normal form by neutral readout. This completes the table of five shapes.

## Reproduction and limits

Run `python3 -B loop271.py`. The automatic test recognizes compact left and right spines of arbitrary length and the five four-leaf trees at positive even Church seeds. It checks their encodings and small symbolic reductions and tests the finite state calculations underlying both cycles. The unbounded inductions are handwritten. The [companion enumeration](271c-trees.md) covers every shape through six leaves at seed two. Neither argument covers odd seeds.
