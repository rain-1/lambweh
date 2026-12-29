# When doubling both arguments still terminates

*Lambweh note 262 · [Checker](../panel262.py) · [Ledger](../results/archive50/panel.csv) · [Archive comparison](261-bounds.md)*

**74 more 50-bit sources normalize below the triple square. One further source has no full normal form.** The most interesting new bound uses the word machine from [case 232](251-reverse.md) in the opposite direction. A single scan can raise the nesting depth from two to 24. A restriction on where a letter occurs forces the depth back down.

Use full β reduction without η. Size means bits of the unshared BLC output. Rows refer to the unfiltered [50-bit source list](../results/rankings/remaining50.csv), counting data rows from one.

## 4756. The doubled composition rule

    01000110100001100110000000011100111001111001111010
    (λx.x x) V      V x = x (x T)      T a b c = b (b (a (a c)))

Here T is local. Set $X=T T$ and $Y=T X$. Since $V T=Y$, the program reduces to $V(V T)$ and then to $Y(Y T)$. Write a singleton word for its letter and a longer word $[a\,b\,\ldots\,c]$ for $\lambda t.a(b(\cdots(c\,t)))$. Composition powers in this section denote repetitions within a word.

Write $U(v)=T v$. This is a lambda after one contraction. The equations for passing a word $w$ through a letter are

$$
 T w \to U(w), \qquad U(v) w \to^* [w\,w\,v\,v].
$$

The first rule means to store the new lambda with its payload. The second follows by contracting under a fresh binder, which also flattens any composite words. In particular $X w=[w\,w\,T\,T]$, $Y w=[w\,w\,X\,X]$. Thus $Y T=[T\,T\,X\,X]$, and $Y(Y T)$ opens on a fresh variable $z$ with body

$$
 T^2 X^2 T^2 X^4 z .
$$

Read these powers right to left as composition. With $N$ denoting a neutral variable head and $x(w)=[w\,w\,T\,T]$, the initial word for the body is

$$
 U^2(x(x(v))), \qquad v=U^2(x^{[4]}([N])).
$$

### Why scans suffice

A word consisting solely of one N is a leaf. Every other word represents a lambda. Open it on a fresh variable and scan from right to left starting with register $[N]$. Apply T and U as above. At each N, emit the register as a child and reset it to $[N]$. Finally emit the register once more.

At a reset the real head is a variable applied to the old register. Keep that argument as a decoration. Subsequent steps can copy the head but cannot examine the argument. If every child normalizes, restore the normalized decorations in the order they were created, including earlier decorations inside later arguments. Substituting neutral terms headed by free variables creates no redex. The resulting body is normal. This proves the sufficient direction of the [tree theorem](251-reverse.md#tree-theorem) for these two new scan rules. The labels N can represent different variables.

### A termination test

Fix a finite $r$. Call a word good if, at **every** level including the insides of U letters, T occurs only immediately after N or T, and no run of T has length greater than $r$. No word may start with T. Let $d$ be the maximum nesting depth of U, counting a bare N or T as depth zero.

**Lemma.** A good word has scan height at most $1+(r+1)(d+1)$.

Split at N. Each segment consists of $k\le r$ letters T followed by zero or more U letters. Its register starts at N. Processing the U letters produces a word $A$ starting with N. Each step doubles the current register and appends two copies of a good payload. No boundary introduces a new run of T, since every appended word begins with N or U. Thus $A$ is good, of depth at most $d-1$ if $d>0$. At depth zero $A=[N]$.

The T prefix now wraps this result into $U^k(A)$. For $k>0$, one further scan gives $[N\,N\,U^{k-1}(A)\,U^{k-1}(A)]$, flattening A when the exponent reaches zero. More generally, scanning any word of N and $U^i(A)$ for $i>0$ emits words made only of N and $U^{i-1}(A)$. Hence after at most k further scans each surviving branch consists of concatenated N and A. These are good again at strictly smaller depth, or contain only N at depth zero. One scan handles a word of N letters. This proves the estimate by induction. The rank decreases over groups of scans, even when individual scans increase it.

The initial word fails this test. The finite prefix in `word_test` keeps **every distinct child** except finished leaves. The children after three scans have the following pairs of top-level length and depth.

| Length | Depth | Good with $r=8$ |
|---:|---:|---|
| 1 | 0 | Yes |
| 10 | 12 | Yes |
| 10 | 24 | Yes |

This gives a bound of $3+1+9\cdot25=229$ scans on every branch.

### Size, even after restoring the arguments

Let $H_0=1$, $H_{i+1}=2^{H_i}$. The initial word contains fewer than 1,000 letters counting U payloads recursively. On a scan of a word of n such letters, a register of size x grows to at most $2x+2n$ per operation. Thus each bare child has at most $2^{10n}$ letters. At most $n+1$ children are emitted. If each bare child normal form has at most Q syntax nodes, restoring one decoration multiplies the current bound by at most $Q+2$ when done by substitution in reverse order of dependencies, inserting each bare argument before expanding its earlier references. Including the opening lambda, $(Q+2)^{n+2}$ nodes suffice.

Starting with $H_4=65536$, two more tower levels per scan cover the child sizes on descent. Starting with that common upper bound on all word sizes and leaf sizes, two more per scan cover the restoration estimate on ascent. Indeed $(b+2)^{b+2}<2^{2^b}$ for $b\ge65536$. The enclosing lambda and quadratic conversion of closed node count to BLC length still give a score below $H_{2000}$, far below the [46-bit square](261-bounds.md#other-bounds).

## 2055. A constant that releases the third copy

    01000101101000110000110000101100000011100111010110
    D = λf z.f (f z)       F x = x (λy.y D x)       K(t) = λu.t

Take u fresh. One step gives $(F F)\,K(F)$. The [43-bit calculation](score43.md#the-exponent) gives $F F\to^*\lambda z.F^{[m]}z$ for an even $m>4$, stopping before developing the body. The argument now gives

$$
 F^{[m]}K(F) \to^* F^{[m-1]}F
$$

because $F K(F)\to^* F$. This is an application tree with m copies of F. [Church Growth 462](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/462-third.md) proves that every such tree with at least three copies has no full normal form. The non-erasing argument there applies **after** removing the constant. Confluence transfers the conclusion back to the original source.
**In fact this source never reaches a lambda under call by name.** Write $P_j=\lambda z.F^{[j]}z$ and $B(t)=\lambda y.y\,D\,t$. For even $j\ge2$ the first two head steps in $F P_j$ give $F^{[j]}B(P_j)$. Use $F B(t)\to^* t[D,t]_4$ from the [43-bit calculation](score43.md#the-exponent), where the brackets append four pairs of arguments. Hence

$$
 F P_j \to^+ F^{[j-1]}(P_j[D,P_j]_4)
        \to^* F^{[j-1]} P_b .
$$

Indeed each pair sends $P_a$ to $C_{G(a)}P_j\to^*P_{jG(a)}$ using the function G of the 43-bit calculation, so b is again even and at least two. Every enclosing F demands the weak head of its operand, since $F t\to t B(t)$. A finite call-by-name cost for $F P_j$ would therefore give a strictly smaller cost for $F P_b$. The first two steps were forced and compatible reductions cannot increase a finite cost by [note 212a](212a-reverse.md#why-this-grammar-proves-divergence). This contradicts minimality among any finite costs. The original source reduces to $F^{[m-2]}P_m$, which demands $F P_m$, proving the claim.

## Where the other bounds come from

The [orbit prover](207-archive.md#bounding-iterations-when-the-exact-count-is-gone) gives 39 positives. The [Church Growth overlap](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/results/semantic-overlap.csv) selects 40 sources. We replay 39 using [bounded order](207-archive.md#allowing-recursive-results-while-bounding-the-order-of-arguments), with maximum order 62, and use the argument above for 4756. Five sources appear in both groups, giving $39+40-5=74$.

Of the orbit proofs, 24 already have depth at most three. Two more, 4326 and 4332, meet this bound with [a higher threshold for exact counts](260-search.md#seeing-exactly-four). For the other thirteen use $J x=x D (\lambda y.y x)$ and the same F as in 2055. Both $J J$ and $F F$ normalize below the square by the [43-bit](score43.md) and [46-bit](202-nested-square.md) comparisons.

| Rows for J and F respectively | Form after exposing the operation O | Reason |
|---|---|---|
| 568, 576 | $\lambda a.(O O)\,a$ | Since $O O$ reduces to a lambda, β under the binder gives the same answer up to renaming. |
| 1291, 1300 | $\lambda a.a\,(O O)$ | Adds six bits to a closed result. |
| 1862, 1868 | $(O\,K(O))\,O$ | $O\,K(O)\to^*O$. |
| 2856, 2864 | $O\,(O\,K(O))$ | The same reduction inside the argument. |
| 2042, J only | $(J J)\,K(J)$ | A positive numeral on a constant reduces to that constant. |

The final four rows 847, 849, 975 and 987 are unused binders on [48-bit rows](../results/rankings/remaining48.csv) 797, 799, 899 and 914. The [48-bit ranking](207-archive.md) allows two further bits for each. All thirteen bounds are below the triple square.

As a check, three shallow successes also admit a direct calculation. Write $G x=x(x D)$, $I=\lambda z.z$. Then $G C_n=C_{2^{n^2}}$, $G G=G(G D)=C_{2^{256}}$ and $G\,K(t)=t$. Rows 1643 and 5041 give $G G G\,K^2(I)$, and 1649 gives $G G G\,K^2(G)$. The first two iterations remove the constants. The third gives D or $G G$, and all subsequent iterations are numerical. These controls are counted once.

## Replay and scope

Run [replay263.sh](../replay263.sh) with the pinned Church Growth checkout described in [note 263](263-ranking.md). The [panel checker](../panel262.py) verifies the source identities, finite prefix, recursive word condition, order and orbit checks. The unbounded inductions and inequalities are handwritten. Failure of the word condition gives no conclusion about termination.
