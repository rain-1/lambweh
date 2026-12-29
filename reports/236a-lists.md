# The order of the waiting arguments

*Lambweh note 236a · [Layer checker](../layers236.py) · [Sources](../results/round219/hits237.csv)*

**Rows 352, 399, 408, 409, 412, 426 and 480 diverge at weak head.** Each source is $(λu.u\,u)F$. Use call by name without η. Write $K(x)=λz.x$, $I=λz.z$, $R(x)=λz.x\,K(z)$ and $P(x)=λz.z\,K(x)$ with fresh z. Put $H_0=F$ and $H_{i+1}=G(H_i)$. Here $F x=x\,G(x)$ except in 352 where $F x=x\,G(x)\,I$.

| Row | $G(A)b$ |
|---:|---|
| 426 | $A\,K(R(b))\,(A b)$ |
| 352 | $A\,K(b)\,(A(b\,b))$ |
| 408 | $A\,K(b)\,I\,(A(b\,b))$ |
| 409 | $A\,K(b)\,b\,(A(b\,I))$ |
| 399 | $A\,K(A)\,b\,K(b)\,K(b)$ |
| 412 | $A\,K(A)\,b\,P(b)$ |
| 480 | $A(b\,K(J(A)))$ where $J(A)d=A\,d\,K(d)$ |

An arrow denotes compatible β-reduction. Write $s↝t$ when s reduces to t followed by arbitrary operands. This drops only a suffix in operator position. In particular a strict operator satisfies $A x↝x$ on a fresh variable. Each lap below starts with a forced contraction. By [the residual lemma](212a-reverse.md#why-this-grammar-proves-divergence), finite cost to a lambda would strictly decrease on every lap. The initial pair is F F in each case.

## 426 and 352. Stripping layers

In 426 every $H_i K(t)→t$. This holds for F, and given the law at i we get

$$
 H_{i+1}b→ R(b)(H_i b)→b\,K(H_i b),
$$

which proves the next law. Hence $H_{i+1} H_j→H_j K(H_i H_j)→H_i H_j$, and at zero $F H_j→H_j H_{j+1}$.

In 352 we have

$$
 H_1 b→ b\,I\,(F(b b)),\qquad
 H_i b→ b\,(H_{i-2} b)\,(H_{i-1}(b b))\quad(i≥2).
$$

Indeed each displayed rule implies $H_i K(b)→b\,(H_{i-1} b)$, which establishes the next rule. Every layer is strict and fixes I, starting with $F I→G(I) I→I$ since $G(I)→I$. Thus $H_i H_j$ demands $H_{i-2} H_j$ for $i≥2$. At one it reduces to $H_j I (F(H_j H_j))→F(H_j H_j)↝H_j H_j$. At zero it demands $H_j H_{j+1}$.

## 408 and 409. Two answers to the parity test

Put $(L(b),M(b))=(I,b b)$ or $(b,b I)$ respectively. For positive i, $H_i b$ reduces to b with a list of $i+1$ arguments. The list obeys

    Q₁(b)     = [L(b), F M(b)]
    Qᵢ₊₁(b)   = tail(Qᵢ(K(b))) ++ [L(b), Hᵢ M(b)].

The tail operation is exactly the one operand consumed by K. Thus all layers are strict. On $K^p x$, $0≤p≤i$, the surviving list after x has length $i+1-p$. Counting pairs from the right, pair k starting at zero is

$$
 [L(K^{p+k}x),\ H_{i-1-k} M(K^{p+k}x)].
$$

The leftmost pair may have lost its first half. This description follows from the recurrence by deleting from the left. For $r=p+k>0$ the M argument reduces to $K^{r-1}x$ in either program.

In 408 there is an extra identity law. For $0≤p≤i$, $H_i(K^p I)→D=λb.b(b b)$. At zero $F I→G(I)→D$. For positive i each surviving second half reduces to D by induction, since $p+k-1≤i-1-k$ for retained pairs, and $M(I)→I$ at exponent zero. Thus I is followed by alternating operands ending in D. The equations $I I→I$, $I D→D$ and $D I→I$ finish the induction.

Now maintain $H_i(K^p H_j)$ with $0≤p≤i≤j$. At zero demand $H_j H_{j+1}$. At positive i the new head is $H_j$.

* For even $i-p$ the first operand is a second half with $k=(i-p)/2$ and $r=p+k≥1$. It reduces to $H_{r-1}(K^{r-1}H_j)$, another member of the class. Strictness demands it.
* For odd $i-p$ take $k=(i-p-1)/2$, $r=p+k$. In 409 the new prefix is $H_j(K^r H_j)$, in the class. In 408 the first operand is I so $H_j I→D$. D demands the next operand. This is $H_r(K^{r-1}H_j)$ after simplification if r is positive. At zero it is $F(H_j H_j)↝H_j H_j$.

This exhausts the possible returns.

## 399 and 412. A reset that creates many more resets

Let W(b) be the list $[K(b),K(b)]$ in 399 and $[P(b)]$ in 412. Superscripts on lists denote repetitions as separate arguments. We prove

$$
 H_n b→ F b\,W(b)^n,\qquad H_n K(H_n)→H_n.
$$

The first rule is immediate at zero and follows at the next index by using the preceding reset on $G(H_n)b$. To get the reset from the first rule put $A=H_n$.

In 399 for $1≤d≤2n+1$,

$$
 A K^d(A)→K^{d-1}(A)\,[K^{d+1}(A)]^{2n}
 →A\,[K^{d+1}(A)]^{2n-d+1}.
$$

Work downwards from the largest d. Each waiting operand now resets A by the already proved next case, yielding A alone.

In 412 put $S_d=P^d(K(A))$. We have $A S_0→A\,[S_1]^n$, so n zero is immediate. For positive d write $y=S_{d-1}$. Then $G(P(y))x→x\,K(y)\,P(x)$ and

$$
 F S_d→G(S_d) K(y)→y\,P(K(y)).
$$

This gives A for d one, and $S_{d-2}$ for $d≥2$, since $P(v)P(w)→v$. Hence $A S_1→A\,[S_2]^n$. For $2≤d≤n+1$, start at $S_{d-2}$ with n operands $S_{d+1}$. Each of the first $d-2$ removes one P and the next consumes the K. The result is A with $n+1-d$ copies of $S_{d+1}$. Downward induction again gives A alone all the way to d zero.

In either program $H_i H_j→F H_j\,W(H_j)^i↝H_j H_{j+1}$. The extra arguments cannot stop the climb.

## 480. Reset the next operator instead

Put $A_i=J^i(F)$, so $A_i x→F x\,[K(x)]^i$. For $A=A_i$, $B=A_{i+1}$ and $T=K(B)$ we have $B T→B\,[K(T)]^{i+1}$. For $1≤d≤i+1$,

$$
 B K^d(T)→K^{d-1}(T)\,[K^{d+1}(T)]^{i+1}
 → B\,[K^{d+1}(T)]^{i+1-d}.
$$

Thus $B T→B$ by the same downward induction. Start with $F F→F G(F)→G(F) G^2(F)$. The repeatable lap is

    G(A) G²(A) → A (G²(A) T) ↝ G²(A) T
               → G(A) (T K(J(G(A)))) → G(A) B
               → A (B T) → A B ↝ B G(B) ↝ G(B) G²(B).

The final two demands use the list formula for A and B. The index increases by one each time.

## Check

Run `python3 -B layers236.py` to match the equations against the 47-bit panel and check small list lengths on fresh variables. The induction proofs are handwritten. The matcher uses exact seed shapes and cannot conclude anything from an unmatched list or a divergent argument outside the demanded path.
