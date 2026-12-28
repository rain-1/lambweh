# Five copies and an exact score

*Lambweh note 136 · A follow-up to the [45–48 bit sweep](130-sweep.md)*

The [Busy Beaver Wiki's 48-bit candidate](https://wiki.bbchallenge.org/wiki/BB%CE%BB) is

```text
010001010101101010101000010110000001110011101010
```

Write $D=C_2=\lambda f z.f(fz)$, $H=\lambda x.x\,D\,x$. The program is $(\lambda x.x\,x\,x\,x\,x)H$, associating to the left. The wiki gives its output shape and a lower bound. Here we compute an exact symbolic score and compare every bracketing. Use full β-normalization without η and count unshared BLC bits.

**Scope.** The original [48-bit file](../results/sweep/open48.csv) lists all 14 bracketings as unknown. Our separate [positive-iteration prover](iterate-classes.md) accepts all 14, using 14 judgments and three invariants for the displayed source. The [46-bit ledger](../results/sweep/full46.hex.gz) already recorded a halt for the four-copy version under an unused lambda. These checks do not rank every normalizer in the census. Many have only a termination verdict.

## The exact size

Let $A_0=2$, $A_{j+1}=A_j^{2^{A_j}}$ and $g(k)=k\,A_k$. Define

$$
k_2=16,\qquad k_{n+1}=g^{\circ(k_n-1)}(16).
$$

The circle means repeated function application. The five-copy program scores **$22\cdot 2^{k_5}-18$ bits**. The padded four-copy program scores $22\cdot 2^{k_4}-16$ bits.

For positive Church numerals $C_a C_b\to^* C_{b^a}$, by iterating the operation of taking a function to its $b$th composition power. Therefore $H C_m\to^* C_{m^{2^m}}$ and $H^j D\to^* C_{A_j}$. Here $H^j t$ means $j$ nested applications. Put $P_k=C_k H$. Then

$$
H H\to H D H\to^* C_{16} H=P_{16},\qquad
H P_k\to P_k D P_k\to^* C_{A_k} P_k =_\beta P_{g(k)}.
$$

**Correction.** The earlier version gave $k^{A_k}$ in this step. Here $P_k$ already takes an argument to $k$ applications of $H$. Composing that operation $a$ times puts $ka$ copies of $H$ around the argument. Indeed $C_a (C_k H)$ and $C_{ka} H$ both reduce to $\lambda z.H^{ka}z$. In particular $C_3(C_2 H)$ gives six copies, whereas the old rule predicts eight. The distinction first affects the three-copy score. The two-copy check and the ordering argument below survive.

Consequently $P_k H =_\beta P_{g^{\circ(k-1)}(16)}$. This proves the index recurrence and termination by finite induction, using confluence to pass between terms with a common reduct.

The full normal form of $P_k$ is $\lambda x.T_k$, with $T_0=x$ and $T_{j+1}=T_j D T_j$. Each body has rigid head $x$ and normal operands. Its bit length starts at two and satisfies $b_{j+1}=2b_j+20$ because $D$ costs 16 and the two applications cost four. Adding the outer binder gives the claimed score.

## Why left association wins

Every tree of copies of $H$ acts as an iterate of $H$. Assign a leaf exponent 1. For a nonleaf tree $X$ write its result as $P_{e(X)}$ with $e(X)=g^{\circ r(X)}(16)$. If $a=e(X)$, then

$$
r(XY)=
\begin{cases}
a-1 & Y=H,\\
a+r(Y) & Y\text{ is a nonleaf}.
\end{cases}
$$

The leaf case follows from $H H$ and the nonleaf case from repeated use of $H P_k$. This rule is strictly increasing in either subtree exponent, including the jump from a leaf to a nonleaf.

In particular $e(XY)>e(X)+e(Y)$. For a right leaf this follows from $g^{\circ(a-1)}(16)>a+1$. Otherwise $e(XY)=g^{\circ a}(e(Y))$ and every step adds more than one. Hence the rank of $(XY)Z$ exceeds that of $X(YZ)$ by $e(XY)-e(X)-e(Y)>0$, whether or not $Z$ is a leaf. Rotating left increases the score even inside a larger tree. Repeating until every right child is a leaf gives the unique maximum among all bracketings at each fixed number of copies.

## Check

Run `python3 five_copies.py`. The [script](../five_copies.py) checks the original ledgers, replays all 14 proofs and checks the size rule against the direct two-copy answer of 1,441,774 bits. The symbolic induction and comparison are mathematical arguments, not proof-assistant certificates.
