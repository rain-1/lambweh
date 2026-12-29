# Five infinite climbs

*Lambweh note 233 · [Checker](../heads233.py) · [Input panel](../results/round219/remaining47.csv)*

**Rows 141, 148, 151, 150 and 98 diverge before their first lambda.** The first two force an infinite climb through $W_n=F^{[n]}(F)$, with F specific to each row. The first builds exponentially long auxiliary chains. The second repeatedly descends a triangle of calls and returns to a higher diagonal. The third uses any seed whose square reduces to the right pair. The fourth synchronizes two different towers of abstractions. The fifth uses a strict comparison.

    141  01000101101010000001010110000110111000100111010
    148  01000101101010000001011001100010000110011110110
    151  01000101101010000001011010000101111001100010110
    150  01000101101010000001011001101100001011101000110
     98  01000101100000101000000101011101100110011011010

The first four are $(λu.u\,u\,u)F$. Let $I=λx.x$ and $Δ(a)=λz.z\,a$ with fresh z. Application associates left. Use call by name and β without η. Write an ordinary arrow for zero or more compatible contractions and $p↝q$ if p reduces to q with some trailing operands. A prefix can be followed by another prefix calculation, since trailing operands remain available. This relation must not be used to replace an argument. The [cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) says that any β-reduction preserves or decreases a finite cost to a lambda. Dropping trailing arguments can only decrease that cost or leave it unchanged. Each lap below starts by contracting the demanded operator, so a finite cost would strictly decrease forever.

## 141. Exponential shifts

Here $F=λa\,b.b\,Δ(a)\,I\,(a\,b)$. Put $X_i=F^{[i]}(I)$ and $Y=F\,Δ(F)$. The useful rules are

    F a I     → a (a I)
    F a Δ(b)  → b a I (a Δ(b)).

First $X_i I→I$ by induction from the first rule. Next, for every $n,i≥0$,

$$
 W_n X_i → X_{i+2^n},\qquad X_i Δ(W_n) → Δ(W_n).
$$

For n zero the shift is the definition. Whenever the shift holds for n, prove the second assertion by induction on i. At zero I suffices. At the next index the second rule gives $W_n X_i I (X_i Δ(W_n))$. The shift followed by I leaves just the induction hypothesis. Now $W_{n+1} X_i$ reduces to $X_i Δ(W_n) I (W_n X_i)$, hence $W_n(W_n X_i)$, doubling the shift. This closes both inductions.

Also $X_i Y→Y$. At the successor index we need $Y Δ(X_i)$, which reduces to $X_i Δ(F) I (Δ(F) Δ(X_i))$, hence $F(F X_i)=X_{i+2}$. Thus $X_{i+1}Y→X_{i+2} I (X_i Y)→X_i Y$. The base is immediate.

Finally $W_n Δ(F)→Y$. The successor step gives $W_{n+1} I (W_n Δ(F))$, which reduces to Y by the last two paragraphs. Since $Y I→W_1$, for every n we obtain

    W₁ Wₙ → Wₙ Δ(F) I Wₙ₊₁ → Y I Wₙ₊₁ → W₁ Wₙ₊₁.

The source starts at n zero.

## 148. Descend to climb

Here $F=λa\,b.b\,(b\,I)\,Δ(a\,b)$. Let $J=F I$ and $U_n=Δ^{[n]}(J)$. Directly,

    F a I     → Δ(a I)
    F a Δ(b)  → b b Δ(a Δ(b)).

So $W_n I→U_n$. The second rule gives $J Δ(I)→Δ(Δ(I))$, hence $J J→J Δ(I) Δ(J)→Δ(Δ(I)) Δ(J)→J I→Δ(I)$. Since $Δ(a) Δ(a)→a a$, every $U_n U_n$ reduces to $Δ(I)$.

For $n≥1$, apply the second rule with $b=U_{n-1}$. It follows that $F a U_n→Δ(I) Δ(a U_n)→a U_n$. Iterating gives $W_n U_n→F U_n$. Consequently, for $i,n≥1$,

    Wᵢ Wₙ → Wₙ Uₙ Δ(Wᵢ₋₁ Wₙ)
           → F Uₙ Δ(Wᵢ₋₁ Wₙ)
           ↝ (Wᵢ₋₁ Wₙ) (Wᵢ₋₁ Wₙ).

If i exceeds one, continue with the operator alone. At i equal to one, retain both copies. Each is $F W_n=W_{n+1}$, so the new diagonal is one level higher. The initial $W_1 F$ gives $F J Δ(W_1)↝W_1 W_1$ by the same second rule. Thus the original call diverges.

## 151. A square root suffices

Here $F=λa\,b.b\,b\,H(a,b)$ with $H(a,b)=λc.a\,(c\,I)\,b$. Write $D=F F$. The invariant for the call $D t$ requires only $t t→D$, which holds for the seed F. Put $K=H(I,t)$ and $P=H(F,t)$. We have

    K K → I (K I) t → t t → D
    P I → F I t → t t K → D K
    P P → F (P I) t → t t H(P I,t) → D H(D K,t).

Thus

    D t → t t P → D P ↝ P P → D H(D K,t)
        ↝ H(D K,t) H(D K,t) ↝ D K.

The operand K satisfies the same invariant. The first step in each lap is forced. The recognizer searches for a square reducing exactly to D in at most 31 head steps. It does not need to predict the shape of the square roots.

## 150. Synchronized towers

Write $K(t)=λz.t$, $H(t)=λz.t\,z\,K(z)$, $L(t)=H(K(t))$, and $F=λa\,b.b\,(b\,a)\,H(b)$. Two identities do most of the work.

    F a K(b) → b L(b)
    L(a) b   → a K(b)

Put $X_i=L^{[i]}(F)$. Then $X_i b→F(K^{[i]}(b))$ by induction. Fix any $T=F v$ and for m positive put

    Aₘ = F (Kᵐ Xₘ₊₁)       Bₘ = Hᵐ (K T).

Superscripts on K and H count wrapping. Thus $X_m X_{m+1}→A_m$. Also $B_m a$ reduces to T followed by m copies of K(a), all as separate operands. When $a=K^m X_{m+1}$, the first copy gives $a L(a)$, and the next m−1 copies complete the m arguments needed to expose $X_{m+1}$.

Consequently $A_m B_m→ B_m (B_m a) B_{m+1}→ B_m X_{m+1} B_{m+1}$. The first two factors give T with m copies of $K(X_{m+1})$. The first copy yields $X_{m+1} X_{m+2}→A_{m+1}$. Each additional copy returns exactly the same $A_{m+1}$ by the first identity. Thus we reach $A_{m+1} B_{m+1}$.

For the seed put $D=F F$, $U=F X_1$, $T=A_1$. We have

    D F → F D H(F) → F (F D K(D)) K(F D K(D)) H(H(F))
    F D K(D) → D L(D) → D K(D K(F)) H(L(D))
              → U L(U) H(L(D)).

Now $U L(U)→L(U) (L(U) X_1) H(L(U))$. Its inner call gives $U K(X_1)→X_1 X_2→T$. Thus $U L(U)↝U K(T)→T L(T)=A_1 B_1$. In the first displayed line the demanded operand $F D K(D)$ is exposed by contracting the leading F. Therefore the source reaches the tower family with a trailing stack. This argument uses a prefix only after it becomes the demanded operator.

## 98. A comparison in the other direction

Here $Q=λx.I$ and $F=λa\,b.a\,a\,(b\,(b\,a))\,b$. The source is $(λu.u\,Q\,u)F$. Put $W_0=Q$ and $W_{i+1}=F W_i$. These terms satisfy

    Wᵢ I   → I
    Wᵢ Wⱼ  → Wⱼ   when i > j
           → I    when i ≤ j.

Induct on the maximum index n. At zero Q returns I. At a positive index the previous diagonal gives

    Wₙ b → Wₙ₋₁ Wₙ₋₁ (b (b Wₙ₋₁)) b → b (b Wₙ₋₁) b.

Taking b equal to I gives $W_{n-1} I→I$. Next, for every j below n, the same formula gives $W_n W_j→ W_j (W_j W_{n-1}) W_j→W_j I W_j→W_j$. This uses only the old square of the table. Finally compute $W_i W_n$ for i from zero through n in increasing order. Zero is immediate. At positive i we get

    Wᵢ Wₙ → Wₙ (Wₙ Wᵢ₋₁) Wₙ → Wₙ Wᵢ₋₁ Wₙ → Wᵢ₋₁ Wₙ → I.

Thus the table extends by one row and one column. The original source gives $W_1 F$. For every n positive, $W_n F→F(F W_{n-1}) F=W_{n+1} F$, proving divergence.

## Replay

Run `python3 -B heads233.py` with assertions enabled to check the defining contractions, auxiliary equations on open syntax and recognizer on both panels. The inductions are handwritten. The bounded recognizer accepts the infinite families proved above with arbitrary trailing arguments. A match under an opened binder gives only full divergence. No conclusion follows from failure.
