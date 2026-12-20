# 24 · Cutting a composition word or finding a recurring factor

[Guide](README.md) · [Finite rounds](../124-composition-rounds.md) · [Search](../../composition_proofs.py) · [Proof ledger](../../results/composition/proofs.json) · [Independent check](../../test_composition_proofs.py)

**Result.** Three [45-bit inputs](../../results/arguments/remaining45.csv) return a lambda. Two have full β-normal forms. The third admits an infinite reduction. A common representation explains both kinds of proof.

Consider $(\lambda x.xx)F$ with

$$
F(x)=x(h(x)),\qquad h(x)(y)=x^m(b(y)),\qquad
b(u)(v)=\lambda a.\pi(u,v)(a).
$$

In this chapter juxtaposition **inside words means composition**, outermost first. $U\langle Z\rangle$ denotes application. Thus $vvu$ acts as $v(v(u(a)))$. Multiple letters denote one abstraction. Open it to flatten nested compositions by β. There is no η rule equating a single letter with its expansion.

| Input row | $m$ | Word $\pi$ | Full verdict | Witness |
|---|---:|---|---|---|
| 11 | 1 | $vvu$ | Halt | 62,084 goals, rank 9,400 |
| 12 | 1 | $uvv$ | Halt | 9,469 goals, rank 303 |
| 13 | 2 | $vu$ | Diverge | Three recurring adjacent pairs |

Put $P=h(F)$ and $Q=h(P)$. The sources reach $F(F)$, $F(P)$, $P(Q)$. All binders are used. By [λI](../34-nonerasing.md) even an infinite reduction inside a subterm excludes a normal form.

## The common question

A factor is a consecutive block in a composition word. Opening the word exposes each factor acting on its actual suffix. If the word normalizes, so must the factor on a fresh variable. Otherwise substitute the actual suffix for that variable in an infinite reduction. Every contraction persists. Conversely, if the factor normalizes on a fresh variable, it normalizes on **any neutral normal form**. Substituting a variable spine in a normal form introduces no redex. The two directions have different hypotheses about the suffix.

One can organize normalization into finite rounds. Compile $Q$ on one opaque input. Act right to left. A rigid head emits its operand as a separate demand, $b$ builds a word, and $h(u)$ acts $m$ times with the smaller operator $u$ on a wrapped argument. The [template derivation](../124-composition-rounds.md) verifies that $Q$ never inspects its placeholder and eliminates itself from the template. One action therefore terminates by structural induction on the operator. Open the resulting word on a fresh variable for the next round, also processing the emitted demands. An unbounded number of finite rounds remains possible.

## A finite proof by rigid cuts

For $m=1$ write $c(u)=h(b(u))$. The initial word is $\pi(Q,c(Q))$ since $P(t)=F(b(t))$. Substitution gives three actions.

$$
b(u)\langle v\rangle=\pi(u,v),\quad
c(u)\langle v\rangle=\pi(u,b(v)),\quad
Q\langle v\rangle=\pi(b(v),c(b(v))).
$$

A **barrier** takes every normalizable input to a term with a neutral normal form. A rigid variable qualifies. Given barriers $N_1,N_2$, a proof that $M$ normalizes on a fresh variable lets us treat $N_1 M N_2$ as a single barrier. Indeed $N_2$ supplies a neutral normal form, $M$ then normalizes by substitution, and $N_1$ restores neutrality. This is a guarantee about action on inputs. The block need not be β-equal to a variable.

The [cut algorithm](../125-rigid-cuts.md) maintains at most one top-level marker per stored word, including words carried inside letters.

1. Concatenate two compressed words. If they enclose a middle $M$ between markers, record $M$ as a separate obligation, replacing the whole marked block by one marker. The three actions copy or wrap blocks without inspecting their internals.
2. To prove a goal, act on a fresh marker, recording all cuts as they occur. Finally collect the end segments too. For example $A N B N C$ incurs $B$ immediately and can travel as $A N C$. When quoted it also owes $A$ and $C$.
3. Discharge words of only $b$ and barriers by induction on maximum nesting of $b$. Each exposed $b$ contributes just copies of its strict payload and of the argument built so far. On a fresh variable, each segment's maximum depth decreases. At zero only barriers remain.
4. Memoize completed goals. Reject active revisits. Rank other goals by one plus maximum child rank, using zero for an empty child set. An acyclic graph proves the root by induction. Within each round use the lower-rank conclusions in cut order, then assemble the final segments from right to left.

The independent checker concatenates whole right-hand sides before splitting and sorts the graph topologically. Moving one letter changes the observed dependency height by a factor of about 31. These are ranks of particular proofs, neither minimal ranks nor β-costs.

## A recurrent factor with an arbitrary suffix

For $m=2$, $\pi=vu$, seek a call $Q(V)$ where $V$ ends in $Q$ with a nonempty prefix. The following is the $k=1$ instance of [the last-letter theorem](../126-last-letter.md). Set

$$
C(t)=h(b(t)),\quad W(t)=C(t)t,\quad T(t)=h(W(t)),\quad
\Phi(t)=W(t)\langle T(t)\rangle.
$$

Since $C(t)\langle Z\rangle=b(Z)tt$, $P(t)$ reaches $\Phi(t)$ and $Q(V)$ reaches $K(V)=\Phi(\Phi(b(V)))$. Write $D=T(b(V))V$ and $R=b(D)b(V)^2$. Substitution gives

$$
K(V)=b\big(T(R)V^2D\big)R^2.
$$

Thus a copy of $V$ sits next to $T(b(V))$ inside the first box. The search enumerates adjacent pairs, applying the right letter to an opaque tail. Stop if the left letter now gives the target call. Otherwise apply it too and queue the resulting words. Reject actions requiring inspection of an opaque operator.

* **`Qh`.** The boundary contains $Q\,T(b(V))$. On actual tail $X$ the right letter gives $Y=b(E)b(V)^2$, where $A=b(X)V$ and $E=b(A)b(V)^2 V$. Expanding $Q(Y)$ exposes a copy of $Y$.
* **`bb`.** Its first two boxes on tail $Z$ give $Z V E$. At the boundary the last $Q$ in $V$ meets the first $b(A)$ of $E$.
* **`Qb`.** On actual tail $L$ this gives $Q(L A)=Q(L\,b(X)V)$. The argument again ends in $Q$.

The entry occurs inside $T(Q)$ in $\Phi(Q)$. It acts twice with $W(Q)$, starting on a boxed variable. The first result ends in $Q Q$, and the second action starts with the rightmost $Q$ on that result. Each circuit contracts real redexes. Search rediscovers the pairs for $\pi=vu^k$ at $k=1,2,3$. The theorem supplies all larger positive powers.

## A growing suffix at 46 bits

[Row 53 of the later panel](../128-boxes.md) uses $m=1$, $\pi=u^k v$, $k=2$. Here $K(X)=Q\langle X\rangle=b(X)^k c(b(X))$. Put $d=k^2$. Then

$$
K(X)\langle T\rangle=X^d b(X)^k b(T)=R_X(T).
$$

Seek $K(K(X))$ where $X$ ends in $QQ$ followed by a word $B$ of boxes. The initial $Q^k c(Q)$ supplies this for $k\ge2$. Acting on $Z$ and opening on $L$ gives $T_d$, with $T_0=K(X)^d Z^k L$ and $T_{i+1}=R_X(T_i)$. Each final pair $b(X)b(T_i)$ exposes $X^k T_i^k$ before the actual tail. Follow the boundary $X T_i$ exactly $d$ times to find $X K(X)^d$. The factor $QQB K(X)^d$ restores the hypothesis. The $K(X)$ actions leave a suffix $X$ followed by $k+1$ boxes, and $B$ can only prepend material. The two waiting $Q$ letters complete the return. Four such boundary selections at $k=2$ give suffix lengths $1,4,7,10,\ldots$.

```sh
python3 composition_proofs.py
python3 -m unittest test_composition_proofs test_optional_returns.OptionalTests.test_family
```

[The box checker](../../optional_returns.py) expands $k=2,3,4$ symbolically and uses the family theorem for larger exponents. A failed cut, growing graph or exhausted search gives no verdict. In an erasing program the infinite inner reduction alone would be insufficient.
