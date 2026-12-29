# An induction counter and a hidden 47-bit tree

*Lambweh note 205 · [Checker](../archive48.py) · [47-bit panel](../results/archive47/47.csv) · [48-bit panel](../results/archive47/48.csv)*

The [positive-iteration prover](iterate-classes.md) was designed to forget how many times a function is called. There is still a quantitative fact in its proof. **The nesting of the inductions bounds the output size**, even when earlier results decide later loop counts. Applying that bound reveals a 47-bit program whose output exceeds the [listed 48-bit spine](136-five-copies.md) and falls short of the [46-bit square](203-square-lean.md).

The 47-bit tree is row 139. It wins among the 87 sources compared here at that length. It contains a literal Church two, so [note 204](204-archive47.md) places it below the known 47-bit wiki candidate, which was missing from this panel. At 48 bits the padded square wins among the 212 sources compared here. Row numbers count data rows from one. The argument here is handwritten with computational checks. We use full β-normalization without η and count bits of the unshared BLC syntax tree.

## Depth in a normalization certificate

Use $C_n=\lambda fz.f^{[n]}z$, $D=C_2$, with brackets denoting iteration. Application associates left. The prover recognizes numbers, neutral normal forms, closures and positive powers $P(A)$ represented by $C_i A$, $i\ge1$. Given $A:X\to Y$ and $A:Y\to Y$, an application of such a power to $X$ returns a member of $Y$. The rule may widen a lambda class to its positive powers, since its first power is β-convertible to itself.

Count one unit of depth at each use of this induction rule. Other judgments take the maximum depth of their premises. For a cached judgment use **the depth of the original proof**, including when replaying it on different representatives. The [trace](../iterate_classes.py) records all child keys, including cache hits, in completion order.

| Panel | Depth 0 | 1 | 2 | 3 | 4 | No direct proof |
|---|---:|---:|---:|---:|---:|---:|
| 47 | 0 | 43 | 31 | 6 | 1 | 89 |
| 48 | 4 | 137 | 59 | 5 | 0 | 124 |

If depth exceeds two or the search fails, the checker retries on up to twelve ordinary normal-order steps and six stages of simultaneously contracting old redexes, each sequence starting from the original goal. It stops a sequence if the next expression exceeds 256 bits. These changes preserve the normal form by confluence.

* At 47 bits, ten extra shallow proofs cover rows 23, 43, 52, 53, 56, 57, 112, 116, 117 and 119.
* At 48 bits, eleven extra shallow proofs cover 16, 136, 142, 143, 145, 146, 148, 198, 261, 262 and 271.

This gives 84 and 211 shallow proofs respectively. The other direct proofs are **47-bit rows 50, 138 and 139** and **48-bit row 45**. The last is exactly the nested square with one unused binder. The checker verifies the sources as well as their reduced goals. We compare these 87 and 212 sources below. The other 83 and 117 entries need other techniques.

## A uniform size theorem for shallow proofs

Use the [square arithmetic](203-square-lean.md)

$$
 f(x)=x^{2^x},\quad R(x)=f^{[x]}(x),\quad g(x)=x f^{[x]}(2),
 \quad h(x)=x R^{[x]}(2),\quad G_i=g^{[i]}(16).
$$

Set $k_2=16$, $k_{i+1}=G_{k_i-1}$, $a_i=h^{[i]}(1)$ and $e=a_{k_3}$. The square scores $32\cdot2^e-28$. Put $K=2^{100000}$.

**Claim.** Every shallow source accepted here scores less than $a_{3K+1}$.

Unfold the cached proof into a program with loops. A number stores its index. An iterate stores its count and its generator. A closure stores references to its environment and its template. A neutral term stores a normal tree. Use an upper bound $x\ge K$ on every individual index, count and quoted tree node count seen so far, ignoring variable labels. Keep names fresh during quotation.

* Applying numbers $C_i C_j$ produces $C_{j^i}$. Applying $C_i$ to an iterate multiplies the counts, and applying it to any other value records a power. Each operation costs at most one update $x\mapsto f(x)$.
* Reading lambda templates and captured variables only builds references and invokes the recorded child judgments. A literal numeral has index at most 256. The early policy reads an independent subtree in the same environment before storing its result. The constant policy stores a value under an unused binder.
* Quoting a numeral costs $2i+3$ nodes. Quoting a lambda or a power opens it with a fresh neutral, then restores one binder. A neutral application joins two normal trees and an application node. Each such size update also fits in one $f$ step. Names or copies with different binder depths need no extra nodes. These operations apply to concrete realizations of the classes, using the same actual generator throughout an iteration.
* The only loop is application of a positive iterate. Its count is at most the current bound at loop entry. Execute the first premise once and the appropriate established closure premise for all remaining calls. Widening a lambda to a power of length one creates no new large count.

This describes a replay of the class proof producing normal forms up to β-conversion. Every neutral already contains normal arguments. Any final lambda body is quoted with a truly fresh name. The resulting tree is normal, and confluence gives a directed reduction to it. Replaying a cached proof uses the **current** bound on its inputs.

With loops left unexpanded, the replay has fewer than $K$ instructions. The checker admits at most 3,000 judgments and 512 child calls per judgment. The root reads a term of at most 128 nodes and asks for its normal form. Each local template is at most that size because lifting replaces disjoint subtrees by variables. Even allowing 1,024 children and 1,024 local size updates per judgment, and one root, unfolding an acyclic table of this size uses fewer than $1024^{3004}<K$ instructions. A loop's distinct premises are charged as separate portions of the static program. This estimate covers any path through them per iteration.

1. With no loops, $K$ steps suffice, giving $f^{[K]}(x)$.
2. A single depth-one loop starting at $x$ takes at most $Kx$ elementary updates, bounded by $R(R(x))$ since $R(x)\ge x^2\ge Kx$. A whole depth-one sequence therefore fits in $R^{[2K]}(x)$.
3. A depth-two loop takes at most $2Kx$ updates of $R$. Now $h(x)\ge 2^x>2Kx+x$. Starting at two, the first $x$ applications of $R$ reach at least $x$. Thus $h(h(x))$ covers the loop. A depth-two sequence fits in $h^{[2K]}(x)$.

Start at $K\le a_K$. All quoted trees consequently have at most $a_{3K}$ nodes. Each archived source has one surviving goal as checked by [the goal reducer](../nf_reduce.py). Undoing the rigid-name identification changes labels and leaves the tree shape intact. Non-growing contractions before selecting the goal leave at most 48 bits of surrounding syntax. A closed tree with $b$ nodes costs at most $b(b+1)$ bits. Hence even $(a_{3K}+48)(a_{3K}+49)$ fits strictly below $a_{3K+1}$. This proves the claim. Finally $k_3>3K+2$ already follows from $f(16)=2^{262144}$.

## Row 139 at 47 bits

~~~text
01000110100001100001011100110000001110011101010
(λu.u u) (λx.x (λy.x (y D) y))
~~~

Define $U_X=\lambda y.X(yD)y$, $B=\lambda x.x(U_x)$, $Y=U_{U_B}$. The program gives

$$
 B B\to^* U_B Y\to B(Y D)Y.
$$

Put $p_s(n)=n^{2^{sn}}$. Then $U_{C_s} C_n$ gives $C_{p_s(n)}$. This follows from $C_s(C_n D)C_n$. In particular $B C_s$ gives $C_s U_{C_s}$. Now

$$
 Y C_n =_\beta B((C_n D)D)(C_n D) C_n
 =_\beta C_{J(n)},\qquad
 J(n)=n^{p_s^{[s]}(2^n)},\quad s=2^{2^n}.
$$

Thus $Y D$ gives $C_v$ for $v=2^{p_{16}^{[16]}(4)}$, and $B(Y D)Y$ gives $U_{C_v}^{[v]} Y$. For $Q_j=C_jY$, the rule

$$
 U_{C_v} Q_j =_\beta C_v (Q_j D) Q_j =_\beta Q_{j(J^{[j]}(2))^v}
$$

combines exponentiation on numerals and multiplication on blocks. Starting at $Y=_\beta Q_1$, define

$$
 w_0=1,\qquad w_{i+1}=w_i(J^{[w_i]}(2))^v,\qquad w=w_v.
$$

All these are finite iterations. Their result is $Q_w$. On a neutral $z$, $Y z$ reduces to

$$
 (z D D)\,(\lambda y.(z D D)(y D)y)\,(z D)\,z.
$$

That is a **four-copy tree**, with one copy under an extra binder. Starting at $b_0=2$, the normal body size satisfies $b_{i+1}=4b_i+124+4^i$ because the shifted copy contains $4^i$ occurrences of the free name. The exact score including the binder is

$$
 \boxed{2+2\cdot4^w+124(4^w-1)/3+w4^{w-1}}.
$$

**Lower comparison.** $J(n)>R(n)$ for $n\ge2$ by starting at $2^n$, taking $s>n$ steps each at least as large as $f$, and exponentiating again. Thus $w>a_v$. Already $p_{16}(4)=4^{2^{64}}$ exceeds $3K+2$. Row 139 beats every shallow source on both panels. It even exceeds $2^{N(Q)}$ for the five-copy 48-bit spine $Q$, since $w>a_v>a_5>22\cdot2^{k_5}$ by [note 203](203-square-lean.md).

**Upper comparison.** For $x\ge2^n$ we have $f(x)\ge sx$, so $p_s(x)\le f(f(x))$. Also $R(n)\ge f(f(n))\ge2s+1$, since $f(n)\ge s$. Therefore

$$
 J(n)\le f^{[2s+1]}(2^n)\le R(R(n)).
$$

If $j,v\le q$, then $J^{[j]}(2)\le z=R^{[2q]}(2)$. As $z\ge q$, $R(z)\ge z^q$ and $h(q)\ge2q+1$, the update $j(J^{[j]}(2))^v$ is at most $h(h(q))$. Starting at $a_v\ge v$ shows $w\le a_{3v}$. And $v\le f^{[33]}(4)\le f^{[34]}(2)$, whereas $k_3\ge G_2>3v+2$. Thus $e>4w$ and the boxed score is below $2^{4w}$, strictly below the square.

## Two other deep certificates at 47 bits

**Row 50.** Write $V_X=\lambda z.z(zX)$ and $A=\lambda x.x V_x$. This is $L A$ with $L=\lambda x.x D x$. Set $P=V_D$, $T=A D=C_2 P$ up to β, and $Z=V_T$. Then

$$
 L A=_\beta P(P A)=_\beta P(A T)=_\beta P^{[3]}Z.
$$

Here $Z D=D(D T)=_\beta C_8 P$, so $P Z=Z(Z D)=_\beta (C_8 P)((C_8 P)T)=_\beta P^{[18]}P$. Here $P T=T(T D)=_\beta P^{[4]}D=_\beta P^{[3]}P$, so $P^{[16]}T=_\beta P^{[18]}P$. Since $P P=P(P D)$ the result is $P^{[21]}D$. Its index comes from 21 applications of $x\mapsto2^{x^2}$ starting at two. Each costs at most two $f$ steps. The score is below $k_3$.

**Row 138.** Define $L_X=\lambda y.y X y$, $F=\lambda x.x L_{x D}$, $T=F D=_\beta C_2 L_{C_4}$. Set $r_c(x)=x^{c^x}$. Then $L_{C_c}$ sends index $x$ to $r_c(x)$. Put $u=r_4^{[4]}(2)$ and $b=r_4^{[6]}(2)$. With $Z=L_{C_u}$ we have

$$
 F F\to^* L_T L_{L_T D} =_\beta Z T Z =_\beta (C_{2b} L_{C_4})Z.
$$

Indeed $L_T D=D T D$ iterates $L_{C_4}$ four times from $D$, and $Z T=T C_u T$ composes $T$ a total of $b$ times. The result is a block of $Z$ whose index starts at one and undergoes $2b$ updates $j\mapsto j r_u^{[j]}(4)$.

For $2\le c,x\le y$, $r_c(x)\le f(f(y))$ since $x\log_2 c\le y^2\le f(y)$. Consequently $b\le f^{[13]}(2)$ and $6b+2<k_3$. For $j,u,4\le q$ each update costs at most $g(g(q))$ because $r_u^{[j]}(4)\le f^{[2q]}(q)\le f^{[3q]}(2)$ and $g(q)\ge3q$. The final index is at most $g^{[4b]}(2b)\le G_{6b}<k_4$. By the [binary tree formula](203-square-lean.md) the score is at most $(5u+12)2^{k_4}$, less than $k_5$ since $u<k_4$ and $g(x)\ge2^{2x}$ for $x\ge2$. Both deep cases therefore also lose to row 139.

## Replay and scope

Run `python3 -BO archive48.py --list` at repository root for each depth, method and goal. The checker verifies the four exceptional syntaxes directly and tests the four-copy size recurrence on the first six positive indices using [independent readback](../formal/square/independent.py). These finite checks support the derivations above. Proof depth depends on the replay policy and can change under β-conversion. A failed bound gives no size estimate and says nothing about divergence. In particular these results do not replace the [47-bit wiki candidate analysis](https://github.com/rain-1/church-growth/blob/master/reports/388-spines.md) or establish a new 49-bit record.
