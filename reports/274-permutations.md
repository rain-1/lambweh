# Two 43-bit controllers exchange the lead, then separate for good

*Note 274 · [Checker and normalization classifier](../permutations274.py) · [Earlier X/H comparison](271-crossing.md) · [Church Growth ladder](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md)*

Here is a test of what counts as feedback. Give a controller the **program for a row**, let it compute how far to advance using that row, then give it back the row it constructs. The same 43 bits suffice for two quite different algorithms.

~~~text
D = λf z.f (f z)       H = λf y.y D f y
P = λz.z H z           0001011000000101011000000111001110101101010
Q = (λv.v v) H         0100011010000001010110000001110011101011010
~~~

Use full β-normalization without η and ordinary left association. The programs are closed. Their **inputs** in this comparison are row operators $Y_0=D$, $Y_{j+1}=H Y_j$. A returned row $Y_k$ has unshared normal-form length $16+28k$ in BLC. The row input is separate from the controller cost.

| Input | Rows advanced by P | Rows advanced by Q |
|---|---:|---:|
| $Y_0$ | 2 | 4 |
| $Y_1$ | 65,536 | 65,536 |
| $Y_j$, $j\ge2$ | strictly more than $f_j(f_{j-1}(2)-1)$ | $f_j(2)$ |

Here $Y_j C_x$ returns the Church numeral of index $f_j(x)$. Q reads the row at two. **P puts the entire row constructor in the slot where Q puts a number.** Its answer eventually beats even Q with that two replaced by any fixed positive numeral, keeping the input rows unchanged. This is a pointwise comparison starting at equal rows. Iterating from unequal rows is a separate question.

## The feedback calculation

Write $F^{[a]}t$ for iteration and $F^a$ for the composition block $\lambda t.F^{[a]}t$. At exponent one the block reduces to the underlying abstraction up to β. As in the [ladder proof](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md#two-ladders-and-a-multiplication-rule), for $x\ge 1$,

$$
f_0(x)=x^2,\qquad f_{i+1}(x)=f_i^{[2^x]}(x).
$$

Indeed $Y_{i+1} C_x$ opens to $C_x D Y_i C_x$. Consequently $Q Y_j$ opens to $Y_j D H Y_j$ and returns $Y_{j+f_j(2)}$. For P keep two kinds of block lengths, defined for positive integers a.

$$
Y_i(Y_j^a)=_\beta Y_j^{R_{i,j}(a)},\qquad
Y_i(H^a)=_\beta H^{L_i(a)}.
$$

Both initial actions double a. The two successor equations are

$$
R_{i+1,j}(a)=R_{i,j}^{[f_j^{[a]}(2)]}(a),\qquad
L_{i+1}(a)=L_i^{[R_{a,i}(1)]}(a).
$$

The first follows since $Y_j^a D$ is a numeral. The second follows since $H^a D$ is $Y_a$, so its action on $Y_i$ builds the block counted by R. These are finite inductions in the order f, R, L. Thus $P Y_j$ returns $Y_{j+L_j(1)}$. **A length from one calculation literally becomes the row index of the next.** From any positive seed row, iteration visits unbounded indices. The notation $L_i$ specializes the earlier ladder's $L_{i,0}$.

The comparison uses three inequalities.

1. Every R and L at least doubles its input. Moreover $R_{1,j}(a)\ge 2^a$ since $f_j^{[a]}(2)\ge a$, and $R_{i,j}(a)$ never decreases with i. In particular
   $R_{1,j}(1)=2^{f_j(2)}\ge16$.
   At every next row the first two iterations give $R_{a+1,j}(1)\ge 2^{R_{a,j}(1)}\ge R_{a,j}(1)^2$ for $a\ge1$. Hence $R_{a,j}(1)\ge 2^{2^{a+1}}$ for every $a\ge1$.
2. $L_i(a)\ge f_i(a)$ for $i\ge1$. Indeed $L_1(a)=a2^{R_{a,0}(1)}$ dominates $f_1(a)=a^{2^{2^a}}$ because $(2^{2^a})^2\ge a2^{2^a}$. Each further row makes at least $2^a$ iterations, so induction gives the claim using monotonicity of f.
3. Put $s=f_{j-1}(2)$ for $j\ge2$. Then $L_j(1)$ makes at least $2^s$ calls of $L_{j-1}$. In the first $s$ calls alone doubling passes $s-1$. More than $2^{s-1}$ calls remain. By step 2 and strict increase of $f_{j-1}$ this beats $f_j(s-1)$.

Direct substitution gives $L_0(1)=2$ and $L_1(1)=2^{16}=f_1(2)$. The shift at row one happens to agree, although the algorithms use different data. For any fixed positive d the comparison with $\lambda z.z C_d H z$ follows since $f_{j-1}(2)$ increases without bound. None of these comparisons asserts a BBlambda record or a universal minimum.

There is a trap in the minimum question. If the **input** supplies the complete hierarchy, the eight-bit duplicator $\lambda z.z z$ already suffices. Give it $X_j=H^{[j]}H$ in the notation of the ladder proof. Then $X_j X_j$ returns $X_{c_j(j)}$, where $c_j(j)\ge 2j+1$. The duplicator is as short as any closed term with an application, since even two minimal variables, one binder and one application cost eight bits. Giving it $Y_j$ instead yields just a composition power of $Y_j$ by the R equation. A meaningful size comparison needs to fix the inputs or charge for the constructor. The X here denotes a row of the H hierarchy, unrelated to the argument swap below.

## What happens if we delete the probe?

Writing $U=\lambda f y.y f y$, we have $P=_\beta U H$ and $Q=_\beta H H$. Deleting the D inside H as well gives $U U$, encoded in 25 bits as $(\lambda v.v v)U$. It still raises the initial row, but with $Z_0=D$, $Z_{i+1}=U Z_i$ it gets stuck immediately afterwards. For every $i\ge1$, $Z_i U$ opens to $U Z_{i-1} U$, which returns to $Z_i U$. This is the [earlier diagonal obstruction](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/22-returns.md). An empty list of probes can change termination.

There is an exact decision procedure for a related infinite language of permutations. It detects such a return **arbitrarily deep** inside a row, without evaluating even one of the block counts. Here the operators occur with a data argument supplied, a restriction to keep in mind when comparing with the two bare controllers above.

For lists $\alpha,\beta$ of positive Church numerals, possibly empty, define

$$
H_\alpha f y=y\,\alpha\, f\, y,\qquad
X_\beta f y=f\,\beta\, y\, f.
$$

List notation splices all the applications into the left spine. Thus $H_\emptyset=U$ and $H_{(D)}=H$. Build data A from positive numerals and $H_\alpha A$. Take all binary application trees with leaves data or $X_\beta A$. The checker also allows computed data as seeds. The grammar excludes unsupplied X and H operators.

**Theorem.** A deterministic bottom-up calculation with 12 states decides full normalization in this language. All 12 states are necessary for the yes/no question even if only binary application above the leaves is allowed.

### Why it works

Use two sorts of values. Data now also admit arbitrary positive composition blocks at every layer. The other sort consists of blocks $W^b$, $W=X_\beta B$ for data B and $b\ge1$. Each value normalizes. Under a fresh binder, a nonnumerical data atom maps a neutral argument (a variable with normal arguments) to a neutral form by appending its list, stored data and the argument itself. For W, a nonempty list makes $B\,\beta$ a numeral by the data lemma below. Otherwise B itself acts on the neutral argument and then receives B. A numeral $C_n$ applied to a neutral z and then B gives $z^{[n]}B$. These facts also normalize every block by iteration on the fresh variable.

**Data lemma.** Data A applied to data V reduce to a positive power of V. In particular a numerical operand gives a positive numeral. Give numerals depth zero, give $H_\alpha T$ depth one more than T and ignore powers. Induct on the sum of depths. Numeral operators directly form powers. For an atom

$$
(H_\alpha T)V\to^* V\,\alpha\,T\,V,
$$

an empty list makes $V T$ a power of T by the smaller sum. With a nonempty list $V\,\alpha$ is a numeral by smaller sums, so again the prefix through T gives a power of T. Now iterate T on V using smaller sums. Each result preserves the depth of V. This proves the atom case and hence any block. Use $C_n^a\to^* C_{n^a}$ in combining powers. Powers of a given data atom combine by multiplying lengths.

In particular W applied to data V gives a positive power of **B**. When the list is empty use the data lemma twice on $B V B$. Otherwise the numeral $B\,\beta$ iterates V on B. Further W calls still return powers of B.

Give data three tags.

* `1` means every list on its nested chain is nonempty and the seed numeral is one.
* `+` means every list is nonempty and the seed is larger.
* `!` means some list is empty.

Positive powers preserve these tags. Give $W^b$ a two-character state. The first is B's tag, except use `*` for B tagged `!` when $\beta$ is nonempty. The second is `s` for one copy, `m` for more. Let $t(w)$ recover B's tag by replacing `*` with `!`. Add the absorbing failure state `bot`.

1. Data on data inherit the right tag. A W-block on data returns its own underlying tag $t(w)$.
2. Data A on $W^b$ fail exactly when both A and B have tag `!`. Otherwise the result remains a W-block. Its length stays b or increases strictly. Use the tag of A if A is clean, and the tag of B if A is `!`. The length grows exactly for `+`.
3. A block $W^a$ on another block $V^b$, with $V=X_\gamma C$, fails exactly when W's first character is literally `!` and C has tag `!`. Otherwise the answer has data tag $t(v)$ if $a=1$, and $t(w)$ if $a>1$.

To prove rule 2 for clean A, a numeral multiplies b by its index. In the nonempty-list case $W^b\,\alpha$ is data by the W action above. The prefix through T therefore supplies a positive power of T. Iterating T on $W^b$ proves the claim inductively. When A contains an empty list and B is clean, descend through nonempty layers the same way. The first empty layer gives $W^b T W^b$, which reduces to a positive power of B acting on $W^b$. The clean calculation for B now decides growth. Repeating an atom preserves each stated property.

When both A and B have tag `!`, descend to the empty layer by selecting the innermost application in each positive iteration. It produces a subterm $B(W^b)$. Starting with B one can repeat the same descent forever. All powers here can be built by forward β-reduction, retaining the copies as unevaluated subterms. One can take a data atom in its single-binder form $\lambda y.y\,\alpha\,T\,y$ and likewise W as $\lambda y.B\,\beta\,y\,B$. This keeps the innermost redex visible even at exponent one. Every round contracts a redex. The [nonerasing theorem](../formal/census/Nonerase.lean) excludes a full normal form for any enclosing tree admitting this infinite reduction. It also justifies the absorbing state. This argument alone gives no weak-head verdict.

For rule 3 the first call is $B\,\beta\,V^b\,B$. When $\beta$ is empty use rule 2. A nonempty list gives a numeral at the prefix, so no collision is possible there. In either successful case a positive V-block acts on B and returns a power of C. If there are more W calls, the next call returns a power of B and all further calls preserve that tag. This proves closure.

For an example, $A=U C_1$ and $C_1$ agree on **every positive numeral**. Yet with $W=X_\emptyset A$, the expression $A W$ diverges while $C_1 W$ normalizes. Also $W W$ diverges, while $(X_{(C_1)} A)(X_{(C_1)} A)$ normalizes. Looking only at numeral tests loses information essential for feedback.

### Minimality and replay

Run `python3 -B permutations274.py`. The [implementation](../permutations274.py) constructs representatives of all 12 states from four data leaves, eight W leaves and pairwise applications. Start with the two classes success and failure. Refine each class by the previous classes of all left and right applications to the 12 representatives. The numbers of classes are **2, 5, 9, 11, 12**. Inductively each split gives a distinguishing one-hole application context. Thus no smaller deterministic state set suffices. This minimality concerns the classifier, not program bit length.

The checker also verifies the controller encodings and row-zero reductions. On one representative per ordered state pair, direct full reduction returned 102 normal forms, reached its resource limit on seven further predicted successes, and gave no normal form within the limit on the 35 predicted failures. Limits are inconclusive. The for-all proofs above are handwritten. Passing a closed BLC string as an argument runs just the classifier. `outside` is no verdict.
