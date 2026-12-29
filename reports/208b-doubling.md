# Doubling a power under a rigid head

*Lambweh note 208b · [Iterator probe](208-runtime49.md) · [Ledger](../results/runtime49/probe.csv)*

Row **1490** in [the full 49-bit rankings list](../results/rankings/remaining49.csv), row **1297** in the 2,011-source probe, reaches a lambda after two weak-head β-steps but **has no full β-normal form**. This is a subsequent proof for an entry marked unknown by that automated pass.

~~~text
0100011010000001010111000110110011000011100111010
(λu.u u) F
F = λa b.a (λz.b) a (b (λz.b (b z)))
~~~

Use β alone, with application associating left. Write $K(t)=\lambda z.t$ and $S(t)=\lambda z.t(t z)$ with fresh z. Put $P_1=F$ and $P_{2n}=S(P_n)$ for powers of two n. These represent compositions, with no η contraction. The runtime clue was a term $S(b)$ with b rigid. At the crucial moment b is itself a composition of F.

## Keep just the first and last operands

For any a and b, forced head steps give

$$
 P_n\,a\,b \longrightarrow^*
 a\,K^{[n]}(b)\ \underbrace{a\ \ldots\ (b\,S(b))}_{2n\ \mathrm{operands}}.
$$

This is an untouched head trace, including the displayed operands. The case $n=1$ takes two steps by direct substitution. For $2n$, open the composition to $P_n(P_n a)b$. The first use of the formula gives $(P_n a)\,K^{[n]}(b)$ with $2n$ more operands ending in $b\,S(b)$. The second use, with inputs a and $K^{[n]}(b)$, inserts another $2n$ operands starting with a. The old suffix stays intact. The proof does not inspect the middle of either list.

**Theorem.** For powers of two m and n with $m\le 2n$, $P_m P_n$ has no full normal form.

Take a fresh rigid variable x. First the formula for m gives

$$
 P_m P_n x\longrightarrow^*
 P_n\,K^{[m]}(x)\,P_n\,\vec w,
 \qquad |\vec w|=2m-1.
$$

Apply the formula for n to those first two operands. The result begins with $K^{[m]}(x)$ followed by $K^{[n]}(P_n)$, then $2n$ more operands ending with **the exact term** $P_n P_{2n}$, then the old suffix $\vec w$. The constant functions consume m arguments. Since the designated operand was in position $2n+1$, it survives as a direct argument of the rigid x. Thus the next obligation is $(n,2n)$, and the inequality holds again.

To justify the descent, suppose a normalizing pair exists, minimizing the length of its leftmost outermost β-normalization. Such a reduction exists by standardization. Applying the closed pair to a fresh x adds exactly one contraction, since it opens the first lambda that would otherwise be normalized under, replacing its bound name by a fresh variable. The forced prefix above takes more than one contraction. At a rigid head each operand must normalize independently. Hence the surviving pair has a strictly shorter normal-order normalization, impossible by minimality.

For the actual input, one contraction gives $P_1 P_1$, and the second exposes the lambda immediately. This example includes erasing binders. An infinite path in an arbitrary subterm would give insufficient evidence. The position count proves that the particular subterm we follow survives **all** the erasures before the rigid head.

## Replaying a finite prefix

From the repository root, this checks the source, the position and the entire operand count in the first few doublings. The induction above establishes the unbounded result.

~~~python
import blc
from refine import beta

bits = "0100011010000001010111000110110011000011100111010"
F = (((((1, (1,)), 1), (0, ((1, (1, 0)),))),),)
assert blc.parse(bits) == (((0, 0),), F)
p = {1: F}
for n in (1, 2, 4, 8, 16):
    p[2*n] = ((p[n], (p[n], 0)),)  # p[n] is closed

for m, n in [(1, 1), (1, 2), (2, 4), (4, 8), (8, 16), (4, 2)]:
    t = ((p[m], p[n]), 0)
    args = []
    while isinstance(t, tuple):
        if len(t) == 2:
            args.append(t[1])
            t = t[0]
        else:
            t = beta(t[0], args.pop())
    args.reverse()
    assert t == 0 and len(args) == 2*n + m
    assert args[2*n-m] == (p[n], p[2*n])
~~~

## A test for a whole family

The [survival test](../survival49.py) allows an arbitrary prefix of constant functions, arbitrary ignored syntax in the middle or at the end, and a variable repetition factor. In an open context of rigid names, recognize

$$
 F\,a\,b=a\,K^{[s]}(b)\,u_1\ldots u_L,\qquad
 u_1=a,\qquad u_j=b\,(R\,b)
$$

by matching the body of two lambdas. Here $2\le j\le L$, $0\le s\le j$, and $R\,b$ means either b literally or $\lambda z.b^{[r]}z$ for $r\ge1$. In the literal case set $r=1$. The other operands may depend on both a and b. The algorithm asks only for the full divergence of $F F$.

Set $Q_0=F$ and $Q_{i+1}=R\,Q_i$ with the same literal or lambda convention, and $n_i=r^i$. In the head trace of $Q_i\,a\,b$ the leading term is $a\,K^{[s n_i]}(b)$, followed by $L n_i$ operands beginning with a. The distinguished operand $b\,(R\,b)$ is at position $L(n_i-1)+j$ among these. Indeed each successive expansion of a composition prepends a block, keeping the outermost suffix unchanged. More explicitly, $Q_{i+1}\,a\,b$ first gives $(Q_i^{[r]}a)\,b$. Peeling off the outer copy inserts the final $L n_i$ operands with the stated distinguished entry. Each remaining copy inserts $L n_i$ more on the left and adds $s n_i$ constant binders. The innermost copy starts its list with a.

Consequently $Q_h Q_i x$ for $n_h\le n_i$ produces a rigid head with $Q_i Q_{i+1}$ surviving. The number of discarded operands is $s n_h\le L(n_i-1)+j$, one short of the distinguished position or less when we count the initial argument $K^{[s n_i]}(Q_i)$ as well. This works even when $s=0$. The descent above applies unchanged to these pairs since $n_i\le n_{i+1}$. In an open context the pair still exposes a lambda. Any unrelated free variables remain rigid.

The implementation tries the source and up to twelve head contractions or openings of leading binders. Merging external variable names preserves the redex positions as in [note 209](209-transfer49.md). It requires exactly one argument, identical to the operator, before invoking the theorem. The witness records the preliminary step count and $s,L,j,r$. In this panel the sole hit is row 1297, with witness $(1,1,2,2,2)$. The [tests](../test_runtime49.py) include a three-copy case with a trailing operand and reject an over-budget call. Exceeding the budget gives no verdict.
