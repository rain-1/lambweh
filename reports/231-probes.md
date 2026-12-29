# Seven divergers from two tests on an operator

*Lambweh note 231 · [Prover](../identity231.py) · [Source strings](../results/round219/hits232.csv)*

Rows **407, 432, 435, 441, 467, 513 and 514** of the 47-bit rankings all diverge at weak head. Use call by name to the first lambda, without η. Each source contracts to $F\,F$. Write $I=\lambda z.z$, $K(t)=\lambda z.t$ with z fresh, and $H_0=F$, $H_{i+1}=G(H_i)$. Here are all seven definitions. Each entry in the right column is the body of $G(a)$ on input b.

| Row | $F\,x$ | $G(a)\,b$ |
|---:|---|---|
| 432 | $x\,(G(x))$ | $a\,K(b)\,(b\,I\,a\,b)$ |
| 435 | same | $a\,K(b)\,(b\,I\,(a\,b))$ |
| 441 | same | $a\,K(b)\,(a\,(b\,I\,b))$ |
| 513 | $x\,(x\,I\,(G(x)))$ | $a\,K(b)\,(a\,b)$ |
| 514 | $x\,(x\,I\,(G(x)))$ | $a\,(a\,K(b)\,b)$ |
| 467 | $x\,(G(x))$ | $a\,(a\,K(b)\,Z\,b)$ with $Z=K^2(I)$ |
| 407 | $x\,(G(x))$ | $a\,K(b)\,K(a\,b)\,I$ |

Write $s\leadsto t$ when s β-reduces to t with any trailing operands. This is safe in a demanded operator position. If s had finite head cost then t would cost no more by [the residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). In each infinite chain below the first contraction of each link is forced, so the cost would strictly decrease. Exact reductions, denoted by arrows, may also simplify inside operands.

## Discover the layer by probing it

For the first four rows the checker searches for a lambda template in F that may capture its parameter. It tries three symbolic probes. Does the operator fix I, send $K(x)$ to x, and demand an arbitrary x (reduce on x to a prefix headed by x)? Check F directly. Then check $G(A)$ with A an opaque earlier operator satisfying these laws. Each test of identity or cancellation requires an exact reduction. For strictness an exact return of $A\,x$ also suffices.

This proves the three laws at every layer. For two independently chosen operators A and B satisfying them, the last tests are

$$
 F\,B\to^* B\,G(B),\qquad G(A)\,B\to^* B\,(A\,B)
 \quad\text{or}\quad G(A)\,B\to^* A\,B.
$$

For instance in 441 the operand $B\,I\,B$ becomes B. Thus $H_i H_j$ demands $H_{i-1} H_j$ at positive i. At zero it demands $H_j H_{j+1}$. These rules never run out. The checker uses only the exact I and K laws in substitutions. It never substitutes an unknown suffix into a template.

## An exponential threshold for 514 and 467

The first calculation fails on these two because a layer can consume many constants. Let $d=0$ for 514 and $d=1$ for 467. Write $Z^d$ in a spine for zero or one **operand** Z. Define

$$
 c_0=1,\quad c_{i+1}=2c_i+d,\qquad
 H_{i+1}b\to H_i\,(H_i\,K(b)\,Z^d\,b).
$$

Thus the two thresholds are $2^i$ and $2^{i+1}-1$. The crucial law is

$$
 H_i(K^m x)\to^* K^{m-c_i}x\qquad (m\ge c_i).
$$

At zero use $F\,K(x)\to^*x$. At the next level the inner call removes $c_i$ wrappers from $m+1$. The optional Z and final operand remove $d+1$ more, leaving $m-c_i-d$ for the outer call. Also every $H_i$ demands its input. Inductively the outer call demands its argument, then the inner call demands $K(b)$, and at least one operand is available to expose b.

**Boundary tests.** In 514, $H_i(K^m I)\to^* I$ for $0\le m\le c_i$. Start with $F I\to^*I$. For $m+1\le c_i$ the inner call gives I, leaving $H_i(K^m I)$. Otherwise cancellation leaves $H_i(K^{m-c_i}I)$.

In 467 the answers for the same range lie in $\{I,\Delta\}$ where $\Delta=\lambda z.z\,z$. At zero $F I\to^*\Delta$. When $m+1\le c_i$, the inner answer applied to Z and $K^m I$ gives either $K I$ or I. For $m=c_i$ cancellation leaves $K I$ before those two operands, hence $K^m I$ after them. For $m>c_i$ it leaves $K^{m-c_i-1}I$ after the operands. All are in range for the outer call. In particular $H_j Z$ returns I or $\Delta$ for $j\ge1$.

**The infinite chain.** Take all calls $H_i(K^m H_j)$ with $i\le j$ and $0\le m<c_i$. At zero we get $H_j H_{j+1}$ using the I test when needed. For a positive first index $i=n+1$, compare $m+1$ with $c_n$.

* Below it, strictness demands $H_n(K^{m+1}H_j)$.
* At equality, the inner result is $H_j$. In 514 this demands $H_j(K^m H_j)$. In 467 apply the Z test. For I the outer call is $H_n(K^m H_j)$. For $\Delta$ and positive m it becomes $H_n(K^{m-1}H_j)$. For $\Delta$ and zero m it demands $H_j H_j$.
* Above it, the inner result is $K^{m+1-c_n}H_j$. If the exponent covers all $1+d$ operands we get $H_n(K^{m-c_n-d}H_j)$. The one remaining possibility is d equal to one and exponent one. This demands $H_j(K^{c_n} H_j)$, valid because $j\ge n+1$.

All successors remain in the stated set, which includes $F F$. The threshold separates an exact cancellation theorem from a divergence theorem on these particular wrapped inputs.

## The alternating pairs in 407

Put $E=\lambda z.z I$. Here $F I\to^*E$, $F E\to^*I$ and $F K(x)\to^*x$. For $n\ge1$, write $H_n x\to^* x\,R_n(x)$ for a list of $n+1$ operands. The first list is $K(F x),I$. For the next list drop the first element of $R_n(Kx)$ and append $K(H_n x),I$. This follows immediately by expanding $G(H_n)x$. It also proves strictness.

After supplying $K^r x$ for $0\le r\le n$, remove the first r operands. The remaining list has an optional initial I followed by complete pairs

$$
 K(H_{n-1-k}(K^{k+r}x)),\ I
$$

in decreasing k down to zero, with $2k+2\le n+1-r$. This follows by indexing pairs from the right. In particular $k+r\le n-1-k$.

For $x=I,E$ all $H_n(K^r x)$ in this range return I or E. Induct on n, using the base equations above. Each retained pair has an inner answer I or E by the index inequality. Either starting value applied to I gives I, and either applied to $K(u),I$ gives I for $u=I,E$. Now take $x=H_j$ and **positive** r. The same induction works because the inner exponents are positive. The list is nonempty. Its first I or its first pair starts the calculation using the preceding result on $H_j I$ or $H_j K(u)$ for $j\ge1$. For $j=0$ use the base equations directly.

Finally $H_{n+1} H_j$ reduces to $H_n(K H_j)\,K(H_n H_j)\,I$. For positive n the first factor returns I or E, either of which exposes $H_n H_j$ as a prefix. At n zero it returns $H_j$, which demands the constant and has at least one operand to open it. This again decreases the first index, with $F H_j\to^* H_j H_{j+1}$ at zero.

## Replay

Run `python3 -B identity231.py` for the seven hits. The first method discovers a template and verifies its probe equations with bounded reductions. The other three match the indicated G template and check the requisite seed reductions. The inductions are handwritten. The [wider scan](../round232.py) checks for demanded self-application, opening leading lambdas only for full negatives. A failed search is inconclusive.
