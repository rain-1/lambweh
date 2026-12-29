# Five ways to renew a square root, and binary subtraction

*Lambweh note 240 · [Checker](../heads240.py) · [Panel](../results/round219/remaining47_237.csv)*

**Rows 206, 223, 227, 228 and 229 all diverge before reaching a lambda.** [Row 504](#504-binary-subtraction-by-constant-wrappers) also diverges at weak head. Use call by name and β without η. Write $K(t)=λz.t$, $J(t)=λz.z t$ and $Z(t)=λz.K(z t)$, where the last abbreviation means $λz.λw.z t$. Choose binders fresh. Application associates left.

    206  01000110000110001110000101101000010111000110110
    223  01000110001100001010110100001011011000111000110
    227  01000110001100001011010000101101100000011101110
    228  01000110001100001011010000101110001100001101110
    229  01000110001100001011010000110000111100111000110

Each term is $(λf.f S(f)) F$, where S is K except in 206 where $S(f)=J(K(f))$. The F for each row has the form $F=λx.x x H(x)$, with an additional final argument $K(x)$ in row 223. The single-argument H templates are

    206  H(x) = λy.x K(y) x
    223  H(x) = λy.y x K(x)
    227  H(x) = λy.y x Z(y)
    228  H(x) = λy.x K(y) J(x)
    229  H(x) = λy.y (λc.x (y K(c))).

The problem is to feed F an infinite supply of terms t such that $t t→F$. Here arrows permit any sequence of compatible forward β contractions. We call such t a square root, in the same sense as [note 233](233-heads.md). Then $F t→F H(t)$, with an additional suffix in 223. Each lap starts with a forced head contraction. Subsequent compatible steps cannot increase a putative finite cost to a lambda by [the residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Removing trailing arguments cannot increase that cost either. An infinite succession of laps thus proves divergence.

## 206 and 228. Put the argument first

For every t we have $J(t) J(t)→t t$. In particular $J(K(F))$ is a square root. In 206 $H(J(t))→J(J(t))$, while in 228 $H(J(t))→J(J(J(t)))$. Indeed the first two factors $J(t) K(y)$ reduce to y, and the remaining operand is $J(t)$ in 206 and $J(J(t))$ in 228. Thus 206 uses a single J on the current square root and 228 uses two. In 228 the seed itself needs an extra opening. Write $p=K(F)$. Then

    F p → F H(p)
    H(p) H(p) → p K(H(p)) J(p) → F J(p).

Consequently $F H(p)$ reaches $F J(p)$ with H(H(p)) behind it. The J family now applies.

## 227. Use the two spare arguments

For every t,

    H(t) H(t) → t t Z(t) Z(H(t))
    Z(t) Z(t) a b → t t.

Hence when t is a square root the first line gives $F Z(t) Z(H(t))$, reducing to $Z(t) Z(t) H(Z(t)) Z(H(t))$, then $t t→F$. Thus H preserves square roots. The seed K(F) qualifies.

## 229. A fresh probe ensures renewal

Set $P_t(u)=λc.t (u K(c))$. Then $H(t) K(z)→z$ for arbitrary z. Moreover

    H(t) H(t) → H(t) (Pₜ(H(t))) → Pₜ(H(t)) (Pₜ(Pₜ(H(t))))
              → t (Pₜ(Pₜ(H(t)))).

Here the last step uses $P_t(H(t)) c→t c$. If t is a literal abstraction with $t K(z)→z$ for fresh z, then $P_t(H(t))→λc.t c→t$, and $P_t(t)→λc.t c→t$. Each last contraction takes place inside the binder because t is already an abstraction. So the display reduces to $t t$. Thus H preserves the two properties of being a square root and returning the fresh probe. For the seed $p=K(F)$, $p p→F$ and $H(p) H(p)→p (P_p(P_p(H(p))))→F$. The probe property begins at H(p).

## 223. A pair of constant wrappers cancels

Write $T_i=H^{[i]}(K(F))$. First $T_i K(T_j)→F$ for all i,j. At zero this is immediate. Otherwise it reduces to $T_j K(T_{i-1})$, decreasing the sum of indices.

We claim $F K(T_i) K(T_i)→F$. At zero use $F K^2(F)→F K^3(F)→F$ twice. For positive i, put $u=T_i$, $v=T_{i-1}$. Then

    F K(u) → u H(K(u)) K²(u)
           → v K(u) K²(u) K(v) K²(u)
           → F K²(u) K(v) K²(u).

We have $F K²(u)→u K³(u)→K(u)$, using $u=H(v)$. Hence adding the second K(u) leaves

    K(u) K(v) K²(u) K(u) → u K²(u) K(u) → u K(u) → F.

Now $T_{i+1} T_{i+1}→ T_i T_i K(T_i) K(T_i)$, so all T are square roots by induction. Each lap of F on T returns F on the next T with a trailing argument.

## 504. Binary subtraction by constant wrappers

A sixth divergence proof uses a different mechanism.

    01000110100001100101100000011100101110001101010
    (λx.x x) F
    F = λx.x (x H x)
    H = λx y.x (x K(y) y)

Put $P_0=F$ and $P_{i+1}=H P_i$. Then

    P₀ K(x) → x
    Pᵢ₊₁ x → Pᵢ (Pᵢ K(x) x).

We need three preliminary facts.

1. **Strictness.** $P_i x↝x$ for every x. This is immediate at zero. At the next level use strictness twice to reach $P_i K(x) x$ and then K(x) with at least one operand, exposing x.
2. **Exact subtraction.** For $d≥2^i$, $P_i(K^d x)→K^{d-2^i}x$. At the next level, put $m=2^i$. If $d≥2m$, the inner call strips m wrappers from $K^{d+1}x$. Its remaining argument consumes one more. The outer call strips another m from the resulting $K^{d-m}x$.
3. **Reset.** $P_i H→H$. In fact $P_i(K^d H)$ reduces to $K^e H$ for some $0≤e≤d$. Since $H K(x)→K(x)$ and $H H→H$ (reduce under the binder), F H reduces to H, proving the base together with the first displayed rule. At the successor, the inner call leaves at most d+1 wrappers. Applying this result to $K^d H$ leaves at most d, even if it is H itself. Now use induction on the outer call.

Consider the family $P_n(K^d P_r)$ with $n≤r$ and $0≤d<2^n$. For n zero we must have d zero. Then $F P_r→P_r(P_r H P_r)→P_r P_{r+1}$, another instance. For $n=i+1$ put $m=2^i$, $x=K^d P_r$. Start with the forced contractions to $P_i(P_i K(x) x)$.

* If $d+1<m$, strictness of the outer operator exposes $P_i(K^{d+1}P_r)$ with an extra operand.
* If $d+1=m$, the inner call strips exactly m wrappers. Strictness of the outer operator exposes $P_r(K^d P_r)$, still in the family since $d<2^r$.
* Otherwise the inner call and its next argument leave $K^{d-m}P_r$. Thus we reach $P_i(K^{d-m}P_r)$, and $d-m<m$.

Every transition has forced cost, so no member has a weak head. The source reaches the instance $n=d=r=0$. The recognizer looks for the literal abstraction shapes obtained by unfolding each H once. This represents the same family by compatible reductions.
## Reproduction and limits

Run `python3 -B heads240.py` with assertions enabled. The checker verifies open reductions and scans the panel for the families, with bounded search for square roots and a fresh probe represented by a negative integer. Row 223 uses literal tower membership. Under an opened lambda the test gives full divergence only. Inductions are handwritten. No new Lean certification is claimed.
