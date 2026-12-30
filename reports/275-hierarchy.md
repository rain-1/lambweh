# 275. When an answer buys the next hierarchy

**32 bits** under the running Church-index convention. **37 bits** if every answer must be a Church numeral. The first number comes from a reversal. The second comes from a single operator that can play two different roles. Both are answers to a particular, testable version of the question.

~~~text
32   J = λm.m (λa.a (λb c.c b) m) m
     00010110000101100000011011011010

33   (λv.v (v v)) (λt a.a t a a)
     010001100110100000010101101101010

37   (λv.v (v v)) (λt a.a t (a a) a)
     0100011001101000000101011011001101010
~~~

J normalizes everywhere and posts enormous numerical answers at every positive multiple of six. Some other answers have the wrong shape. The 33-bit program gives the identity at zero and a numeral on every positive input. The 37-bit one is numerical even at zero.

[32-bit proof and census](274-tiny.md) · [Lean 32-bit witness](../formal/period/Reversal.lean) · [Sharp reversal bounds](276-reversal.md) · [Application paths and ordinal notation](274-minimal.md) · [Swapped arguments and composition blocks](274-permutations.md) · [Comparator](../hierarchy275.py) · [Lean reduction](../formal/period/Diagonal.lean) · [Lean growth proof](../formal/period/Depth.lean)

## What is the smallest meaningful question?

A closed program with one finite normal form has a score. A growth rate requires a parameter. Allowing an arbitrary input can give away the hierarchy for free, as the [eight-bit duplicator example](274-permutations.md) illustrates. We charge for the closed program, give it only $C_n=\lambda f x.f^{[n]}x$, and normalize by full normal-order β without η. A literal $C_z$ has unshared BLC size $5z+6$. Count its index z. Take the largest such z on inputs through N, initially $-1$. Other outcomes leave this record unchanged.

Here is a test that cannot be passed by choosing a spectacularly large primitive recursive repetition count in advance. Use brackets for iteration and set

$$
G_0(x)=x^2,\quad G_{i+1}(x)=G_i^{[x]}(2),\quad
\Delta(x)=G_x(x).
$$

For $x\ge2$ and $z\ge x$ define the **diagonal depth** to be the greatest r with $\Delta^{[r]}(x)\le z$. The test asks whether the depth of the record at N tends to infinity. Equivalently, for **every fixed r** the record eventually exceeds $\Delta^{[r]}(N)$.

Every fixed sequence of primitive recursive operations and calls to $\Delta$ is bounded by a fixed iterate of $\Delta$. Indeed every primitive recursive operation on arguments at most x is bounded on a tail by a fixed finite row. For one proof use $F_0(x)=x+1$, $F_{i+1}(x)=F_i^{[x]}(x)$. Composition costs two calls after taking a common row. Primitive recursion costs at most $x+1$ calls including initialization, covered by two calls to the next row. Use a sufficiently large running maximum to handle all small arguments. Finally $F_i(x)\le G_{5i}(x)$ for $x\ge2$ by [the loop bound](../formal/period/Bounds.lean) applied inductively with count and seed equal to x. The stronger induction bounds $F_i(y)$ for $y\le x$, starting with $y+1\le x^2$. Thus each instruction can be paid by one further diagonal on a sufficiently large running bound. In particular evaluating $G_{p(N)}(q(N))$ with primitive recursive p and q costs at most two.

Conversely, the conventional Ackermann diagonal $A(x)=F_x(x)$ and this one give the same pass/fail test. We have $G_i(x)\le F_{i+2}(x)$ by induction from $F_2(x)=x2^x$ on $x\ge2$. Hence $\Delta(x)\le A^{[2]}(x)$ and $A(x)\le\Delta^{[2]}(x)$ eventually. Exact depths below refer specifically to $\Delta$.

| Question about the record | Any output shape allowed, only numerals score | Numeral required on every input |
|---|---:|---:|
| Eventually exceeds every primitive recursive function | 29 bits | 33 bits |
| Eventually exceeds every fixed iterate of the diagonal | **32 bits** | **37 bits** |

The first row uses the Church Growth [28-bit ceiling][28], [29-bit diagonal][29], [strict ceiling through 32][32] and [33-bit construction][33]. For the lower left cell the [new comparison](274-tiny.md) tightens the old bounds on 63 residual proofs at 30 and 31 bits. For the lower right cell [the strict census][37] puts every shorter numerical program below $D_{p(n)}(n)$ for some primitive recursive p, with $D_0(x)=x^2$ and $D_{i+1}(x)=D_i^{[x]}(x)$. The same loop estimate gives $D_i(x)\le G_{5i}(x)$ for $x\ge2$. The Lean theorems [witness](../formal/period/Reversal.lean), [strict37](../formal/period/Diagonal.lean) and [depth](../formal/period/Depth.lean) supply the matching constructions.

These minima use the archived mathematical arguments and executable classifications. The census exclusions have **not** been formalized in Lean. The property is extensional. A program passing this test need not contain a particular instruction, or even present an obvious intermediate numeral. For these witnesses we can identify the intermediate value explicitly.

## Two ways to spend the result

For J, fix $M=C_n$, $R b c=c b$ and $L a=a R M$. Then

$$
C_p \xrightarrow{L} R^{[p]}M
\xrightarrow{L} (R^{[p-1]}M)^{[n]}
\xrightarrow{L} C_{T(p)}
\qquad (6\mid n,\ 6\mid p,\ p\ge n\ge6).
$$

The middle value on the right is a composition block. Every triple starts again with its own result as the new reversal depth. [Note 276](276-reversal.md) proves that for these n the depth of the answer is **exactly $n/3-1$**, and that the depth of the running record divided by N tends to $1/3$ over all cutoffs.

For the other programs put $V t a=a\,t\,Q(a)\,a$, where Q is any nonempty application tree of a's. Let $H_0=V V$ and $H_{k+1}=V H_k$, sharing V in the source as above. Write q for the index of $Q(C_x)$ as a function of x, obtained by replacing application of u to v by $v^u$ on positive indices. The arithmetic update performed by V on a numerical map f is

$$
(\Phi f)(x)=x^{f^{[x]}(q(x))}.
$$

Apply V to itself and give it $C_n$. The expression $C_n V Q(C_n) C_n$ uses V to **make maps**. The first map is $y\mapsto y^{q(n)}$ and the n updates are $\Phi$. Evaluate the final map at n. This gives $H_0(n)$. Then $H_1(n)$ uses V to **run that whole diagonal** n times starting at $q(n)$. The result of each round determines exactly how many maps the next one constructs. Both uses obey the same β equation.

[Church Growth 277][29] bounded each level between one and two calls to a corresponding fast-growing function. We can now count complete calls to the **preceding** level exactly. Put

$$
S_0=\Delta,\qquad S_{k+1}(x)=S_k^{[x]}(x).
$$

**Lean theorem.** Give a leaf cost zero and an application cost four plus the greater of its children's costs. For every seed tree Q, every $k\ge0$ and every $n\ge16+\mathrm{cost}(Q)$, the full normal form of $H_{k+1} C_n$ is $C_z$, where

$$
\boxed{S_k^{[n]}(n)<z<S_k^{[n+1]}(n).}
$$

The cutoff is independent of k. Thus for the 33-bit source from 16 onward and the 37-bit source from 20 onward the diagonal depth is **exactly n**. The theorem covers infinitely many other programs. A tree with m leaves at level k costs $25+4m+4k$ bits.

[Diagonal.lean](../formal/period/Diagonal.lean) proves the source costs, three literal encodings, the Boolean calculation at zero and the exact directed β-reductions on every positive input. [Depth.lean](../formal/period/Depth.lean) proves the displayed inequalities together with the reduction, normality and output size. The proof uses a single change of scale $g(x)=G_{\mathrm{cost}(Q)+5}(x)$. At level zero the finite row index is at most $\mathrm{cost}(Q)+4+9x$. This gives
$$
S_0(x)\le H_0(x),\qquad g(H_0(x))\le S_0(g(x)).
$$
The second inequality composes without paying for a new change of scale on every iteration. One extra call at the start covers $g(q(n))$ and the factor g at the end covers the final power. This proves the box. In turn, the box implies the same two simulation inequalities at the next level. The [Lean proof](../formal/period/Depth.lean) names these steps `first`, `band` and `advance`.

## Beyond the seed trees

The same argument handles a larger language and gives a comparison algorithm. This extension is a hand proof.

Let $V t a=E(t,a)$ for an arbitrary application tree containing t **once**. Follow t to the root, writing R when the current subtree is the right child and L when it is the left child. Take the positive branch of [the path theorem](274-minimal.md), namely a word starting with R and containing at least two Ls. Use the same programs $H_0=V V$, $H_{k+1}=V H_k$. Each sibling along the path is purely a tree on a. Define

* $c(x)$ as the product of the sibling indices on the initial run of Rs at $a=C_x$.
* $b(x)$ as the sibling index at the first L.
* $u(x,z)$ as the effect on index z of the suffix after that L. With sibling index s, an L sends z to $s^z$ and an R sends it to $z^s$.

These functions are primitive recursive, $c(x),b(x)\ge x$ for $x\ge2$, and $u(x,z)>z$ for $x,z\ge2$. The new update is exactly
$$
H_{k+1}(x)=u\left(x,H_k^{[c(x)]}(b(x))\right).
$$

**General theorem.** On a single tail depending on E and valid simultaneously for all k,

$$
\boxed{S_k^{[c(x)]}(x)<H_{k+1}(x)<S_k^{[c(x)+1]}(x).}
$$

Thus a short path in the source gives the **exact number of complete calls** to the preceding comparison function that fit under the output. The suffix can change the output enormously without changing that number.

To prove this choose $g=G_j$ for fixed j large enough that on the tail

$$
g(x)\ge c(x)+2,\quad g(b(x))\le\Delta(x),\quad u(x,z)<g(z)\quad(z\ge x).
$$

This is possible by finite-row domination and the primitive recursiveness of each fixed $G_j$. Increase j and the threshold if necessary. At level zero the path theorem gives
$$
D_{c(x)}(x)\le H_0(x)\le D_{c(x)+a}(x)
$$
for some fixed a. Here $G_i(x)\le D_i(x)\le G_{5i}(x)$. Choose g also to dominate $5(c(x)+a)+j+2$. Then $S_0(x)\le H_0(x)$ and $g(H_0(x))\le S_0(g(x))$ by $G_i(G_i(x))\le G_{i+2}(x)$ with $i=\max(j,5(c(x)+a))$.

Suppose $S_k\le H_k$ and $g\circ H_k\le S_k\circ g$. Start at $b(x)\ge x$ and iterate. The lower bound is strict by the suffix. For the upper bound write $z=H_k^{[c(x)]}(b(x))$. Then
$$
u(x,z)<g(z)\le S_k^{[c(x)]}(g(b(x)))\le S_k^{[c(x)+1]}(x).
$$
This gives $S_{k+1}\le H_{k+1}$. One further call of $S_k$ pays for g on the output since $g(y)\le\Delta(y)$ on the tail. As $c(x)+2\le g(x)$ this proves $g\circ H_{k+1}\le S_{k+1}\circ g$ and closes the induction.

### A comparison key and its price

Order these programs first by k, then by the [Cantor forest](274-minimal.md#the-order-type-of-the-levels-is-ε₀) of c. Distinct forests give counts with a difference tending to infinity. At equal positive k the box therefore orders distinct forests. At k zero use the path theorem itself. Every program at level k lies below $S_k^{[2]}(x)$ eventually by the simulation inequality and $g(x)<S_k(x)$, so every program at a higher level wins. Alternatively, the box directly orders adjacent levels. The comparisons carry over to records by taking the input of the smaller program's maximum, which escapes every fixed prefix. Equal keys can conceal different outputs.

For each fixed k the selector classes have order type $\varepsilon_0$. Taken together the keys have order type $\varepsilon_0\cdot\omega$, the ordered sum of one such copy per k. This describes the order of the **keys**. The scale of any one fixed program is far lower. For example $H_1$ with $c(n)=n^n$ still loses to $H_2$ with $c(n)=n$.

If the forest F has s nodes, the shortest length within this positive family is $25+4s+4k$. Requiring a Church numeral at zero adds exactly four bits if the [forest game](274-minimal.md#the-exact-price-of-a-correct-zero) is winning **or k is odd**. Otherwise it adds nothing.

Indeed a shortest path has exactly two trailing Ls with leaf siblings. Put $Z=C_0$ and $I=\lambda x.x$. A winning forest erases the operator during the initial run, so every level gives $I Z Z=I$. A losing forest preserves it. As shown in the path proof $H_0 Z=Z$ then, and $H_{k+1} Z=H_k Z Z$ toggles Z and I. Appending a third L fixes both cases. In the losing case the new base becomes Z by $V Z Z Z=(Z Z Z Z)Z=Z$, and further updates append two Zs to the previous result. Every cost increase is a multiple of four. At one, each R with sibling $C_1$ preserves an abstraction up to β. The first L now uses the preceding answer at one, always $C_1$ by induction. At zero for any positive path the first L likewise either uses the previous answer or starts from I, and the remaining operands stay within $\{Z,I\}$.

## Replay

~~~sh
bash formal/period/replay.sh
python3 minimal274.py
python3 hierarchy275.py
python3 hierarchy275.py 010001100110100000010101101101010 0100011001101000000101011011001101010
python3 permutations274.py
python3 tiny274.py ../church-growth
~~~

The Lean replay uses Lean 4.37.1 and the pinned `lean43` source from the [script](../formal/period/replay.sh). It checks axiom reports and runs `leanchecker`. For the final command use [the pinned Church Growth checkout][cg]. It checks the supplementary comparison against the archived rows. See [the minimum proof](274-tiny.md) for what is reused.

The [comparator](../hierarchy275.py) replay through 49 bits found **5,113** positive paths, **147** distinct keys and **87** keys with a strict representative within budget. For every observed class and every strict subclass it compared the predicted shortest source length with exhaustive enumeration. These are counts in the specified grammar. It declines cases outside that grammar. In particular J needs the separate reversal theorem. The [12-state classifier](274-permutations.md) addresses yet another question, whether a composition of certain supplied operators normalizes at all.

[28]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/276-budget.md
[29]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/277-feedback.md
[32]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/31-leaders.md
[33]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/39-diagonals.md
[37]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/66-feedback.md
[cg]: https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1
