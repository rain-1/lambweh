# Four peels and three more boxes

*Lambweh note 128 · An infinite family through 46-bit row 53*

The program `0100011010000110000111000000111100111100111010`, row 53 of the [69-row input](../results/arguments/remaining46.csv), **reaches weak head and has no full β-normal form**. This row differs from the older weak-head case 53 of [note 119](119-delays.md).

The [rigid cut search](125-rigid-cuts.md) kept finding larger obligations. The reason became clear once we looked for a growing suffix. A pair of letters returns with three more boxes on its right. We can forget every payload inside those boxes, even when it contains another copy of the process.

## The family

Use full β-reduction under lambdas, without η. For every $k\ge2$ take $(\lambda x.xx)F$ with

$$
 F(x)=x(h(x)),\qquad h(x)(y)=x(b(y)),\qquad
 b(u)(v)=\lambda a.u^k(v(a)).
$$

Here $u^k$ means iteration. Row 53 takes $k=2$. All these programs have the same verdict. Every binder occurs, so an infinite reduction anywhere suffices to rule out a normal form by [note 34](34-nonerasing.md).

In words, juxtaposition means composition with the outermost letter first. Write $U\langle V\rangle$ for applying a word to a term. Words of multiple letters denote a single composition abstraction. On opening that abstraction, nested compositions flatten by β. Any consecutive factor can be used with the actual term on its right as input. In particular we may work inside a word without evaluating its other letters. The identities below always leave arbitrary tails untouched when they are used as data.

Write $P=h(F)$, $Q=h(P)$, $c(u)=h(b(u))$ and call a letter $b(u)$ a box. The input reaches $F(F)$, then $F(P)$, then $P(Q)$. Since $P(t)=F(b(t))$, the initial word is $Q^k c(Q)$, a weak-head return. Direct calculation gives

$$
 b(U)\langle V\rangle=U^k V,\qquad
 c(U)\langle V\rangle=U^k b(V),\qquad
 Q\langle V\rangle=K(V)=b(V)^k c(b(V)).
$$

In particular a row of boxes only **prepends** material. It cannot change the end of the word it receives.

## A word that writes its own tail

Put $d=k^2$. The final letter of $K(X)$ writes $b(X)^k b(T)$ on argument $T$. Each of its $k$ initial boxes prepends $k$ copies of $X$. Consequently

$$
 K(X)\langle T\rangle=X^d b(X)^k b(T)=R_X(T).
$$

We claim that the following family of obligations perpetuates itself.

$$
 K(K(X)),\qquad X=U\,Q Q\,B,
$$

where $U$ is arbitrary and $B$ is a finite word of boxes. We first expose a factor $X K(X)^d$ and then use the two $Q$ letters to rebuild the original shape.

**Entry.** In $Q^k c(Q)$ use the last $QQc(Q)$ on its actual input $Z$. This gives $K(K(Q^k b(Z)))$. There are two adjacent $Q$ letters just before the last box, as required.

**Exposing the factor.** Acting with $K(K(X))$ on any $Z$ gives

$$
 K(X)^d b(K(X))^k b(Z).
$$

Open this word on its actual argument $L$, fresh if under a lambda. The last $k+1$ boxes give $T_0=K(X)^d Z^k L$. The whole action gives $T_d$, where $T_{i+1}=R_X(T_i)$.

At the end of $T_{i+1}$ are the adjacent letters $b(X)b(T_i)$. On any subsequent argument $W$ these give

$$
 X^k T_i^k W.
$$

This contains the boundary $X T_i$. If $i>0$ the two boxes at the end of $T_i$ are available again. Repeat exactly $d$ times. The last boundary is $X T_0$, whose beginning is $X K(X)^d$. Nothing has required evaluating any $X$ as a function. When following a factor already applied to a suffix, the next input may itself be an application. The calculation works unchanged.

**Returning.** The factor contains $Q Q B K(X)^d$. On an arbitrary input $J$ the rightmost $d$ letters produce $R_X^d(J)$. Its suffix is

$$
 X\, b(X)^k b(R_X^{d-1}(J)).
$$

Acting with $B$ preserves that suffix. Denote the result by $Y$. Since $X$ ended in $QQB$, the new word ends in $QQ$ followed by $|B|+k+1$ boxes. The two waiting $Q$ letters give $K(K(Y))$. At least one real β-contraction occurred, and we can repeat forever. ∎

For $k=2$ the successive witnessed suffix lengths are **1, 4, 7, 10, …**. Four peels suffice at every return, even when the number of boxes has become arbitrarily large. This is a count of the marked suffix in the proof. It makes no claim about the step count of the normal-order evaluator.

## Reproduction, scope and frontier

[Symbolic check](../optional_returns.py) · [Ledger](../results/optional/proofs.json) · [Tests](../test_optional_returns.py)

    python3 optional_returns.py
    python3 -m unittest test_optional_returns

The checker for $k=2,3,4$ expands the displayed identities on opaque words and checks each required boundary. The marker for $B$ acts by prepending an unknown word. Larger exponents use the family theorem directly. There is no claim for $k=1$, where the entry argument fails. The proof uses the actual factor and keeps its tail arbitrary throughout. Merely observing longer words in the search would not certify divergence.

Together with [six proofs allowing erasure](127-optional.md), this reduces the [45 full questions](../results/returns/remaining46.csv) to [38](../results/optional/remaining46.csv) and the [14 head questions](../results/returns/head46.csv) to [13](../results/optional/head46.csv). Twelve inputs occur in both new lists. One full question is the still-open 44-bit term under an unused binder. The verdicts cover the archived panel. They do not determine the maximum size of a normal form. Computations ran on the authorized backup after goblin timed out. The mathematical argument has an executable check and no proof-assistant formalization.
