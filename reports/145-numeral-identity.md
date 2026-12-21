# An identity on numerals that cannot normalize

*Lambweh note 145 · From the [discovery panel](144-discovery.md)*

    00010001101000010110110000101110001110110

This 41-bit function $P$ has **no β-normal form**. Yet for every $n\ge 0$, $P\,C_n$ normalizes to exactly $C_n$. Its first lambda is already visible. The interesting question is what happens beneath it.

We found it by looking at all distance-two neighbours of the 31 programs on [Church Growth's earlier 41-bit frontier](../results/discovery/church41.csv). The 1,481 distinct neighbours include 212 universal numeral producers. Just one of the 212 fails to normalize by itself. That is a count in this sample. The theorem below is for every numeral input.

## The divergent payload

Let $K(a)=\lambda v.a$ with $v$ fresh. Write

$$
F_x=\lambda y.y\,x\,K(y\,K(y)\,y),\qquad
P=\lambda x.(\lambda y.y\,y)\,F_x.
$$

Treat $x$ as rigid and abbreviate $F=F_x$, $U=F\,K(F)$. In the body, application associates to the left. Two useful calculations are

$$
F\,F \to F\,x\,K(U\,F)
\to x\,x\,K(x\,K(x)\,x)\,K(U\,F)
$$

and

$$
U \to K(F)\,x\,K(K(F)\,K(K(F))\,K(F))
\to^* F\,K(U).
$$

For the latter, contract the head $K(F)\,x$ to $F$ and the inner $K(F)\,K(K(F))$ to $F$. Now $F\,K(U)$ takes two head contractions to $U$ applied to another argument. Thus $U$ cannot have finite head cost. Each round spends head steps and returns to $U$ with an extra operand. The one internal simplification cannot increase finite head cost, by [note 4](04-replacing-a-stack.md). The same applies with any suffix, in particular to $U\,F$.

Since $x$ is rigid, all arguments in the first calculation must normalize. Entering the last constant function requires normalizing $U\,F$, which is impossible. By β confluence the original body has no normal form either.

## What changes when a numeral arrives?

The same reductions remain valid after substituting $N=C_n=\lambda f z.f^n z$ for $x$, but $x$ is no longer rigid. Put $A=K(N\,K(N)\,N)$ and let $B$ be the final operand with that substitution. We need to normalize

$$
N\,N\,A\,B.
$$

For $n=0$, $N\,N$ gives the identity, so the result reduces to $A\,B$. For $n>0$, $N\,N$ gives the positive numeral $C_{n^n}$, so the result is a nonempty iteration of $A$ on $B$. In either case the outer $A$ discards its argument and gives $N\,K(N)\,N$. That expression iterates the constant map with value $N$ on the seed $N$. It reduces to $N$ even at zero.

This is why a function census cannot discard every closed term that fails full normalization. The input can eliminate exactly the obligation that made the open body impossible.

## Check

    python3 -m unittest test_discovery.Discovery.test_identity
    python3 lookup.py 00010001101000010110110000101110001110110

The first command compares two cost evaluators on inputs zero through eleven and checks the closed divergence verdict. The second reports universal numericality when the [Church companion](76-lookup.md) is installed. No η steps or extensional equality are involved. The observed cost pattern in the finite test is separate from the proof of the output for all inputs.
