# A wrapper that forgets its own parameter

*Lambweh note 245 · [Checker](../heads245.py) · [Panel](../results/round219/remaining47_242.csv)*

**47-bit row 333 diverges at weak head.** Use call by name without η. All variables in templates are fresh.

    01000110100001011000000101111001100011100011010
    (λa.a a) F
    F = λx.x H(x) x
    H(x) = λy z.x (z K(y)) K(z)
    K(y) = λw.y

Write $A(t,u)=λz.t (z K(u)) K(z)$, so $H(t) u→A(t,u)$. An ordinary arrow permits compatible β contractions. Write $a↝b$ if a reduces to b with some trailing operands. This relation composes on the demanded prefix but it cannot replace an operand.

Call t admissible if $t x↝F x$ for every x. The seed F qualifies. The trick is that for **any** u the following transformation preserves admissibility.

    A(H(t),u) x → H(t) (x K(u)) K(x)
                → t (K(x) K(x K(u))) K²(x)
                → t x K²(x).

The parameter u disappears before it can matter.

## The return

Take admissible t, and put $u=K(H(H(t)))$, $B=A(t,u)$, $C=A(B,K(u))$. We first obtain

    F t → t H(t) t ↝ F H(t)
        → H(t) H(H(t)) H(t) → t B K(H(t)) ↝ F B
        → B H(B) B → t C K(H(B)) B ↝ F C.

Now put $V=A(C,K²(u))$. Then

    F C → C H(C) C → B V K(H(C)) C
        → t (V K(u)) K(V) K(H(C)) C ↝ F (V K(u))
        ↝ V K(u) → C u K²(u)
        → B (u K²(u)) K(u) K²(u)
        → B H(H(t)) K(u) K²(u)
        → t A(H(t),K(u)) K(H(H(t))) K(u) K²(u)
        ↝ F A(H(t),K(u)).

Thus the new operand is admissible. Every lap begins with a forced head contraction. Subsequent compatible contractions cannot increase a putative finite cost to a lambda by [the residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Removing trailing operands cannot increase the cost either. A finite cost would strictly decrease forever.

## Check

Run `python3 -B heads245.py` with assertions enabled. It checks the primitive equations on open syntax and searches demanded spines for F with an admissible argument. It tests admissibility by running the argument on a fresh opaque variable, stopping at an exact F prefix with that variable as first operand. All contractions before this point survive arbitrary substitution. A match under an opened binder excludes full normalization only. The bounded recognizer is sufficient, and the general return proof is handwritten.

## A different return with growing arity (170 and 264, open)

Use **separate notation** for the pair from [note 230](230-grade.md). The sources are $(λu.u u u)G$ and $(λu.u(u u))G$.

    G x = x H(x) x
    H(x) = K²(B(x))
    B(x) c d = x (d c)
    C(x,c) d = x (d c)
    D = G G

Both reach G D. The key is to retain the G deposited after **every** nested application. Define

    R(0,a) = G a
    R(k+1,a) x = R(k,x a G)
    Q₀ = D
    Qₙ₊₁ = C(B(Qₙ),G).

Then $Q_n x$ reduces to $R(n,x G)$. The first slot deposits only x G. Indeed D reduces to $λx.G(x G)$, and $Q_{n+1} x y$ reduces to $Q_n (y (x G))$, giving $R(n,y (x G) G)$ by induction. Here R at positive index denotes an explicit abstraction and the calculation on y takes place under its binder.

The observed landmarks $P_n=G (B(Q_n)) G$ have the exact compatible reduction for $n≥1$

    Pₙ →* R(n−1, G (R(n,Qₙ₊₁)) G).

Indeed $G (B(q))→^*q C(q,H(B(q)))$. Feeding this C into the first slot of q produces accumulator $q (B(B(q)))$. For $q=Q_n$ this reduces to $R(n,Q_{n+1})$ since $B(B(q)) G→Q_{n+1}$. The final external G consumes the next slot.

For $X=R(k,a)$ with $k≥2$, the next rule explains why these arities nest.

    G X →* R(k−2, X (B(X)) G)
        →* R(k−2, R(k−2, G (R(k−1, G a a G)) G)).

The first line uses $H(X) a G→^* B(X)$. The second uses $B(X) a G→^*X (G a)$ and expands the first slot of X once more. Thus losing two slots can expose **two** copies of that smaller arity.

The same command prints a finite replay. It contracts G, D, H, K(B(x)), B and C by the equations above, with compatible simplifications $G H(x)→^* B(x)$ and $G (K(B(x)))→^* C(x,K(B(x)))$ inside operands. Application decomposition costs zero. Every other tick begins with at least one demanded contraction. The first fourteen successive landmarks occur after

    22 100 175 333 661 1360 2804 5767 11777 23952 48450 97559 195568 390393

ticks from G D. This certifies a lower bound of 390393 weak-head contractions by the same residual lemma. The last stack has 126350 entries, including the two explicit operands of G. The reduction identities hold at arbitrary arity. Whether the actual stack always supplies enough arguments to reach the next landmark remains unresolved.
