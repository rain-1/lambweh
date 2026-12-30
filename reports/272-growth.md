# Two hierarchy levels in four rows, and a Lean bound on the triple square

*Lambweh note 272b · [Row induction](../formal/period/Growth.lean) · [Growth bounds](../formal/period/Bounds.lean) · [Triple square](../formal/period/Triple.lean)*

The 48-bit program $R$ in [row 404](264-binary.md) already beats the former 50-bit leader $T$ before padding. How much room is there? Start with the entire output length of $T$, and replace it by two raised to that power. Repeat for as many steps as the original length. **Even this answer lies below a lower bound for $R$.**

```text
D = λf z.f (f z)       X = λx y.x D y x
L = λx.x D x           S = λx.x L x

R = (λu.u u u) X       010001011010100000010101110000001110011101010110
T = (λu.u u u) S       01000101101010000101100001011000000111001110101010
```

Write $N$ for the bit count of the full unshared β-normal form in BLC. We allow reduction under binders and no η rule. Application associates to the left. With $f^{[k]}$ denoting $k$ iterations, define

$$
G_0(t)=t^2,\qquad G_{i+1}(t)=G_i^{[t]}(2),\qquad E(t)=2^t,\qquad J(t)=E^{[t]}(t).
$$

The formal argument gives

$$
J(N(T))\le G_{44}(2)<G_{32768}(2)\le N(R).
$$

The middle gap is so wide that a coarse, mechanically composable upper bound suffices. We also obtain a bound of $G_{33}(2)$ on the 46-bit nested square with one unused binder, and thus on the old five-copy 48-bit witness by [the earlier comparison](../formal/square/Comparison.lean). These are inequalities between particular closed programs.

## How to get the second iteration

Let $x_0=D$, $x_{j+1}=X\,x_j$. Group these operators as $A_i,B_i,K_i,L_i$ at indices $4i+1$ through $4i+4$. Here $K_i$ is the third row called $C_i$ in [note 264b](264b-melo.md). Write $C_t$ for Church $t$, and $[U]_b=C_b\,U$ for a block of $b$ copies of $U$.

We prove [`Period.growth`](../formal/period/Growth.lean#L231-L235). For every $i$ and every even $t\ge2$,

$$
A_i\,C_t =_\beta C_n \quad\text{for an even }n\ge G_{2i}(t).
$$

The base case follows from the [table theorem](../formal/period/Action.lean), whose length estimate already includes squaring. For the step, assume that one $A_i$ call on a numeral dominates $G_\ell$.

1. **One level from two B calls.** $B_i\,C_t$ gives an $A_i$ block of length $b\ge 2t$. Since $A_i D=C_m$ for even $m\ge4$, the next $B_i$ applies this block $m$ times to $A_i$. This makes $bm$ calls to $A_i$, the first of which gives a numeral. At least $t$ further calls remain. Their result dominates $G_{\ell+1}(t)$.
2. **Another level from a B block.** For $Y=[B_i]_b$ one has $A_0 Y=Y^{[4]}D=B_i^{[4b]}D$. Starting from two there are $2b$ pairs, so this gives a numeral at least $G_{\ell+2}(b)$.
3. **Transport the result with the argument unchanged.** If $A_j Y$ gives a numeral of index at least $u$, then $K_j Y=(A_j^{[r]}Y)B_j$ gives a $B_j$ block of length at least $u$, for some even $r\ge4$. Each further $K_j$ preserves that block class and increases its length. Now $A_{j+1}Y=(K_j^{[s]}Y)L_j$ for some even $s\ge4$. Applying the resulting $B_j$ block of length $v\ge u$ to $L_j$ gives a numeral by the even orbit rule. Its index is at least $2^v\ge u$. Thus the bound at $A_0 Y$ is inherited by $A_i Y$.
4. **Use that argument.** In $A_{i+1} C_t$ the first $K_i$ call makes exactly the required kind of $Y$, with $b\ge t$. The remaining $s-1$ calls start from this $Y$ and the argument of step 3 applies again. This proves the claimed gain of two levels.

[The launch](../formal/period/Launch.lean) reaches $x_{65537}=A_{16384}$. Its first call on $x_1$ produces an even numeral. The next one gives at least $G_{32768}(2)$. The later steps preserve the bound, and [the readout](../formal/period/Readout.lean) counts the resulting normal tree.

## A reusable upper bound on iterated arithmetic

Given a unary expression $f$, write $f\preceq i$ when $f(n)\le G_i(t)$ for all $t\ge2$ and $0\le n\le t$. Even functions with a special case at zero or one fit this convention. The following [Lean lemmas](../formal/period/Bounds.lean#L63-L131) assign sufficiently large rows to expressions.

| Expression | An upper row if $u\preceq i,v\preceq j,w\preceq k$ |
|---|---|
| Input, or predecessor | $0$ |
| Any constant through 32 | $2$ |
| $u(n)v(n)$ | $\max(i,j)+2$ |
| $u(n)^{v(n)}$ | $\max(i,j)+4$ |
| $u^{[v(n)]}(w(n))$ | $\max(i+3,j,k)+2$ |

To check these rules, each $G_i$ is increasing, and on inputs $t\ge2$ it strictly exceeds $t$. From two, $t-1$ iterations therefore reach at least $t+1$. The last step in $G_{i+1}(t)$ shows that the rows strictly increase with $i$. They all dominate squaring. Applying the same observation one row higher gives

$$
G_{i+2}(t)\ge G_{i+1}(t+1)=G_i(G_{i+1}(t))\ge G_i(G_i(t)).
$$

This pays for a product of two quantities bounded by $G_i(t)$. To handle a power use $a^b\le 2^{ab}$ and $2^x\le G_1(x)$, the latter by repeated squaring.

For a loop whose seed and iteration count are both at most $y\ge2$, first allow $y$ calls of $G_i$ starting at two to cover the seed. Then at most another $y$ calls suffice for the loop. Because $G_{i+1}(y)\ge y^2\ge 2y$, those calls cost at most $G_{i+1}(G_{i+1}(y))\le G_{i+3}(y)$. Take $y=G_{\max(i+3,j,k)}(t)$ and apply the two-row composition rule once more.

## Applying the bound to the 50-bit witness

The [46-bit square](202-nested-square.md) uses the updates

$$
f(t)=t^{2^t},\qquad g(t)=t f^{[t]}(2),\qquad F(t)=f^{[t]}(t),\qquad h(t)=t F^{[t]}(2).
$$

Put $k=g^{[15]}(16)$ and $e=h^{[k]}(1)$. The earlier Lean proof shows $S\,S=_\beta [S]_e$. Adding another $S$ turns $e$ into a loop count. On blocks of $L$, one $S$ call replaces $j$ by $p(j)$, and on blocks of $S$ it replaces $a$ by $d(a)$, where

$$
p(j)=g^{[g^{[j-1]}(16)]}(j),\qquad
d(a)=h^{[p^{[a-1]}(k)]}(a).
$$

Indeed $S[L]_j=[L]_j L[L]_j$, and $[L]_j L$ reduces up to conversion to an $L$ block of length $g^{[j-1]}(16)$. Likewise $S[S]_a=[S]_a L[S]_a$. The first $S$ on $L$ gives $[L]_k$ and each of the remaining $a-1$ calls uses $p$. This proves both formulas for positive inputs. Thus $T=_\beta [S]_{d^{[e]}(1)}$. [`Triple.scores`](../formal/period/Triple.lean#L70-L86) gives existence and the exact bit count

$$
N(T)=32\cdot 2^{d^{[e]}(1)}-28.
$$

Using the rules above yields the following certificate. Constant expressions are treated as functions ignoring their input.

| Expression | $f$ | $g$ | $F$ | $h$ | $k$ | $e$ | $p$ | $d$ | $d^{[e]}(1)$ | $N(T)$ | $J(N(T))$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Row | 10 | 17 | 15 | 22 | 22 | 27 | 24 | 31 | 36 | 42 | 44 |

The [checked certificate](../formal/period/Triple.lean#L88-L125) composes the lemmas without evaluating these expressions. It trades tightness for simplicity. For example, [the earlier handwritten comparison](258-scoreboard.md#why-the-47-bit-leader-still-wins) obtains much smaller upper rows. Nothing here proves the sharp growth rate, or maximality over all programs.

## The same comparison for the swapped operator

The operators $X$ and $H$ differ solely in the roles of the two arguments.

```text
H = λx y.y D x y
(λu.u u u) H           01000101101010000001010110000001110011101011010
```

The [three-copy reduction](../formal/period/Swap.lean) gives $H H H$ and then $D D D D H H$. The first four numerals give Church 65,536. Here that number has a different role than in the computation of $R$. It counts exactly how many times to apply $H$ to the seed $H$. Each new layer wraps a closed normal term $v$ as $\lambda y.y\,D\,v\,y$ and adds 28 bits. Thus $H$'s three-copy source has score $33+28\cdot65536=1{,}835{,}041$.

Even $J(1{,}835{,}041)$ fits under $G_{11}(2)$. Use $1{,}835{,}041\le 2^{21}$, a row-six bound by the rules above, and one loop for the tower. [`Period.Swap.wins`](../formal/period/Swap.lean#L83-L97) proves that $R$ beats this tower. The two inputs have different lengths and this Lean comparison only covers three copies. See [the four-copy comparison](271-crossing.md) for what happens next.

## Three further X spines

[`Period.Spines.spines`](../formal/period/Spines.lean) proves full normalization and exact scores for the four-, five- and six-copy programs from [note 271](271-crossing.md). Write $s_j$ for these unshared output lengths. Using $q=65536$ and $d_B(w)=q(w+2)+34$, the certificate gives even $m,\ell\ge4$ with

$$
s_4=2+d_B^{[m]}(2),\qquad s_5=5\ell+6,\qquad
s_6=(\ell+51)2^{\ell-1}-18>s_5.
$$

Here $m$ is the length of the block of $x_2$ produced by the fourth spine and $\ell$ is the numeral obtained by the fifth. The sixth spine therefore returns a block of $X$. To count the variable shifts, the proof tracks the costs of both $X^{[j]}z$ and $(X^{[j]}z)D$ at every initial de Bruijn index of the free variable $z$. The second term stays neutral even when the first becomes an abstraction. The theorem does not compare the four-copy scores of $H$ and $X$. That reversal uses the separate mathematical estimates in note 271.

## Replay

Run `bash formal/period/replay.sh` from the repository root. In particular inspect `Period.growth`, `Period.Bounds.witnesses`, `Period.Triple.scores`, `Period.Triple.witness`, `Period.Swap.wins` and `Period.Spines.spines`. [Record.lean](../formal/period/Record.lean) joins the lower bound to the exact terms. The proofs use the ordinary Lean axioms `propext`, `Classical.choice` and `Quot.sound`. No enumeration or numerical approximation of a champion output is needed.
