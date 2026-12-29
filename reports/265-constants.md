# Adding indices by discarding arguments

*Lambweh note 265 · [Finite checks](../constants265.py) · [Sources](../results/archive50/remaining50.csv)*

**Nine decisions.** Row 2152 implements addition on an infinite family of functions, forcing a new call under every application in a certain family. Five other sources never expose a lambda either. One more generates arbitrarily many leading lambdas. The two normalizers have exact scores, both below the [nested square](202-nested-square.md).

Rows are the `row` field of the 50-bit list. Use call by name for weak head, full β without η for normalization and unshared BLC output bit length. In each section names are local. Write $K(t)=\lambda u.t$ with u fresh, $D=C_2$, $C_n=\lambda f z.f^{[n]}z$ for positive n, and $P_j=C_j X$ for the current X. The latter reduces to $\lambda z.X^{[j]}z$. We use $C_n C_m\to^* C_{m^n}$ and $C_n P_j\to^*P_{nj}$ with the target block written in expanded form.

A forced first head contraction strictly decreases any finite cost to the first lambda. Subsequent compatible contractions cannot increase this cost by [note 212a](212a-reverse.md#why-this-grammar-proves-divergence). Removing trailing operands cannot increase it either. An operator X is strict here if exposing the weak head of $X t$ requires exposing that of t. Thus returning to the same call family beneath strict operators or with trailing operands contradicts minimality of any finite cost in the family.

## 2152. Exact addition

    (λx.x x x) F       F x y = D (x y) K(y)

Define $X_0=F$ and $X_{i+1}=F\,K(X_i)$. A direct calculation gives

$$
 F x y\to^* x\,y\,(x\,y\,K(y)),\qquad
 X_{i+1}t\to^* X_i(X_i\,K(t)).
$$

For **any** t we have

$$
 X_i K^2(t)\to^* K(t),\qquad X_i K(t)\to^* F K(t).
$$

For the first identity the base case follows by reducing $F K^2(t)$ under its remaining binder. At the successor, the two applications of $X_i$ peel one constant each from $K^3(t)$. For the second identity, $X_{i+1} K(t)$ reduces to $X_i(X_i K^2(t))$ and hence to $X_i K(t)$. In particular $X_i K(X_j)$ gives $X_{j+1}$. This proves an addition rule

$$
 X_{i+1}X_j\to^* X_i X_{j+1},\qquad X_i X_j\to^* F X_{i+j}.
$$

Now $F X_i X_j$ reduces to $X_i X_j (X_i X_j K(X_j))$. The operator gives $F X_{i+j}$. For any k,

$$
 F X_k K(X_j)
 \to^* X_{j+1}\,(X_{j+1} K^2(X_j))
 \to^* X_{j+1}\,K(X_j)\to^* X_{j+1}.
$$

Consequently **every** $F X_i X_j$ reduces to $F X_{i+j} X_{j+1}$, starting with forced head steps. The source starts at $(0,0)$. The indices follow the triangular numbers and the natural numbers. The proof needs no repeated concrete state.

## Four strict returns

### 2100

    (λx.x x (x x)) (λu.G)      G y = y (y D y)

The source reduces to $G G$, hence $G(G D G)$. Here $G D=D(D D D)$ gives $C_{256}$. Use $X=G$ for blocks. Since G sends numerals to numerals, $P_j D$ reduces to some $C_m$. Therefore

$$
 G P_j\to^* G^{[j]}(P_{mj}).
$$

The first step is forced and G is strict. Start at $j=256$.

### 2568

    (λx.x (λy.y D x K(y))) M       M x = x x

The program gives $X X$ with $X x=x D M K(x)$. We have $X D\to^* M^{[4]}K(D)\to^* M^{[3]}D$, a numeral $C_m$ with $m\ge2$. Hence after contracting the head

$$
 X X\to^* M^{[m]}K(X)\to^* M^{[m-1]}X=M^{[m-2]}(X X).
$$

M is strict, so the call cannot return.

### 2700

    (λx.x K(x)) X      X x = (λy.y y x) (x D)

Contract inside X before starting, obtaining $X x=x D (x D) x$. Then $X D$ gives a numeral, $X X=(X D)(X D) X$ gives $P_m$ for some positive m, and

$$
 X K(X)\to^* X X K(X)\to^* X^{[m]}K(X).
$$

This reproduces the initial demanded call beneath $m-1$ strict copies of X.

### 3742

    (λx.x x) X       X x = x T(x) K(x)       T(x) y = y D x

Write $t[a,b]_r$ for t followed by r pairs of operands a,b. Thus $T(x)^{[r]}t\to^*t[D,x]_r$. For $N=C_n$, $X N$ reduces to $K(N)[D,N]_n$, then to $N N[D,N]_{n-1}$, a numeral. Applying one pair D,X to X gives a block $P_j$ because $X D$ is a numeral. Another pair changes $P_j$ to another block since $P_j D$ gives a numeral.

The source reduces to $X T(X) K(X)$. Use $B=K(T(X))$. Then

$$
 X T(X)\to^* T(T(X)) D X B
 \to^* D D T(X) X B\to^* X[D,X]_4 B\to^* X^{[h]} B.
$$

Here $h\ge2$ since $X D$ gives $C_{65536}$ and the later indices are at least two by the numerical formula. But $X B\to^* T(X) K(B)\to^* K(B) D X\to^* T(X)$. This restores $X T(X)$ beneath strict calls.

## 2732. Three constants and one extra operand

    (λx.x K(x)) X       X x = x x T(x)       T(x) y = y D x

Set $B_0=K(X)$, $B_{i+1}=T(B_i)$. The starting call is $X B_0$. For $i>0$,

$$
 X B_i\to^* B_i D B_{i-1} B_{i+1}
 \to^* D D B_{i-1} B_{i-1} B_{i+1}.
$$

Thus $X B_0\to^* X B_1\to^* X B_2$, using $B_0^{[4]}B_0\to^*X$. Next $B_1^{[4]}B_1$ gives $B_1[D,B_0]_4$, which reduces to $X[D,B_0]_3$. So $X B_2$ gives $X[D,B_0]_3 B_3$.

The first pair gives $X D B_0\to^* B_0[D,D]_4$, namely X followed by seven copies of D. The initial $X D D$ then gives $D[D,D]_4$, leaving a spine of fourteen Ds in all. This is a positive numeral. The second pair first gives a numeral and then $B_0$, since iterating a constant positively gives that constant. The third pair gives $B_0 D B_0\to X B_0$. The extra operand $B_3$ is immaterial. This completes a strict return to the original call.

## 3309. A growing lambda prefix

    (λx.x x) X       X x = K(x (x D x x))

Here $X D\to^* K(C_m)$ with $m=2^{32}$ because $D(D D D D)$ gives $C_m$. Also $X K(t)\to^* K(t)$ for arbitrary t. Thus $P_j D\to^* K(C_m)$ for positive j. The initial $X X$ reduces to $K(X P_m)$. Now

$$
 X P_j \to^* K(P_j(P_j D P_j P_j))
 \to^* K(P_j (C_m P_j))\to^* K(X^{[j]} P_{mj})=_\beta K(X P_{mj}).
$$

In the last step each outer X disappears on the constant result of the innermost application. This constructs arbitrarily long prefixes of lambdas. Every further β reduction preserves such a prefix, ruling out any finite normal form by confluence. Weak head was already reached.

## Two exact sizes

### 1851. A tower whose height is itself a tower

    (λx.x K(x) x) F       F x y = x D y y

Set $A_j=F^{[j]}F$, $H_0=1$, $H_{i+1}=2^{H_i}$. For $j\ge1$ we have $A_j D\to^* C_{a_j}$ with $a_j=H_{2j+2}$. Indeed $A_1 D\to^* D D D D$, and each increment appends two copies of D.

The source reduces to $F F F$, then to $D D F F F$, which yields $A_4 F$. Since $A_4 F\to^* (A_3 D) F F\to^* A_{a_3}$, opening the last lambda gives $y^{[a_{a_3-1}]}y$. Counting one opening binder, every variable and every application gives the exact BLC score

$$
 4H_{2H_8}+4.
$$

### 3203. A ternary tree with one shifted copy

    (λx.x x) X       X x = K(x D (x x) x)

Here $X D$ gives $K(C_m)$ with $m=2^{256}$ by evaluating $D D (D D) D$. Thus $X X\to^* K(C_m X)$. With z fresh, $X^{[i]}z\to^* K(b_i)$ for $i\ge1$, where

$$
 b_1=z D (z z) z,\qquad b_{i+1}=b_i b_i K(b_i).
$$

These terms are normal with a variable head. The final normal form is $\lambda u z w.b_m$. Immediately inside the last binder, $b_i$ has $4\cdot3^{i-1}$ occurrences of z. Its bit length starts at 36. Each step triples the old length, adds six bits for two applications and one lambda, and charges one extra bit per z in the last copy. Restoring the three binders gives exactly

$$
 39\cdot3^{m-1}+4(m-1)3^{m-2}+3.
$$

This is below $2^{4m}<H_6$. Both scores lie below the [nested square](202-nested-square.md#the-exact-score). In that note $g(16)>H_{16}>2H_8+2$, $k_3>g(16)$ and $h(n)\ge 2^n$, so the square's exponent is at least $H_{k_3}$.

## Replay and limitations

Run `python3 -B constants265.py`. It checks the source reductions, representative identities of the addition calculus, the finite returns and small instances of the size recurrences. The inductions, head-cost arguments and symbolic evaluations of huge numerals are handwritten. The conditions concern these call families. No inference follows from the failure to match one.
