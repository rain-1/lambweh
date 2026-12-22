# Two applications bring us back to a numeral

*Lambweh note 149 · Two programs from [the intersection experiment](148-intersections.md)*

Use pure β reduction everywhere, including beneath lambdas. Application associates to the left. Write $C_n=\lambda f x.f^n x$, $I=\lambda x.x$ and $N=C_2$. For positive $a,b$, the term $C_a C_b$ reduces to $C_{b^a}$ by iterating the operation of taking a function to its $b$-fold iterate. The positivity assumption avoids any issue with the unexpanded identity at exponent zero.

## A 47-bit return map

    01000101100001100001100110110100000011100111010

    R x = λz.z (z x)
    L   = λx.x (λz.z (z x))
    P   = (λx.x L x) N

Both questions were open on the [45–50 bit sweep](143-swarm.md). The `split` search gives a strong normalization derivation with 329 shared proof nodes, 97 types including the atom, and maximum intersection width 39. There is also an exact description of the answer.

**Claim.** For every positive integer $m$ put $f_m(t)=m^{t^2}$. Then

$$
L(L C_m) \longrightarrow_\beta^* C_{g(m)}, \qquad
g(m)= f_m^{\,2m^3+3m-2}(m).
$$

Superscripts on functions denote composition. In particular $P$ reduces to $N L N$, hence to $L(L N)$. Its normal form is the Church numeral obtained by **twenty** iterations of $t\mapsto 2^{t^2}$ starting at two. Its BLC size is $6+5g(2)$ bits. No need to construct the numeral.

**Proof.** Fix $M=C_m$, abbreviate $S=R M$ and $A=M S$. The term $A$ is $L M$ after a step. It acts on an argument by $m$ iterations of $S$. On numeral inputs we can interpret $S$ arithmetically,

$$
S C_t \to^* C_t(C_t M) \to^* C_{(m^t)^t} = C_{f_m(t)}.
$$

But the first application we actually need is to a function. To see how that function disappears, write $D=R A$. Then $L A$ reduces to $A D$, hence $S^m D$. Expand just its innermost step,

$$
S D \to^* D(D M) \to^* B(B A),\qquad B=M(M A).
$$

For any argument $u$, $B u$ reduces to $A^{m^2}u$. Indeed $M A$ iterates $A$ exactly $m$ times, and $M$ repeats this block $m$ times. Thus $B(B A)$ reduces to $A^{2m^2}A$. The innermost application now starts with

$$
S A \to^* A(A M) \to^* S^{2m}M .
$$

This is the return to ordinary numeral arithmetic. There are $2m^3$ applications of $S$ in $A^{2m^2}A$. Replace the first by $2m$ and add the $m-1$ still waiting outside $S D$. The total is $2m^3-1+2m+m-1$, as claimed.

**Corollary.** For every $m\ge1$ and $j\ge0$, $C_{2j} L C_m$ normalizes to the numeral for $g^j(m)$. An odd count gives one further $L$. This too normalizes, since $L C_t$ reduces to $\lambda u.(R C_t)^t u$ and each application of $R C_t$ to a variable-headed normal form $v$ gives the variable-headed normal form $v(v C_t)$. This describes a function on all Church inputs with an alternating output shape. It does not assert that every odd result is distinct from every numeral.

For positive iteration counts these are also **strong** normalization results. All binders in these programs use their variables. This property survives β reduction because every substitution inserts its argument at least once. Start with a top-free intersection derivation of the normal form, obtained by giving each variable-headed spine a suitable arrow chain and collecting the types of its occurrences at abstraction. Lift backwards across each contraction as in [note 148](148-intersections.md). With no erased arguments every demand set at a reconstructed redex is nonempty, and top never appears. For count zero the outer iterator discards a closed normal form $L$, which can be assigned its own top-free type.

## A 49-bit term beyond every simply typed reduct

    0100010110001010000001010111000000111001110101010

    F = λx y.x N y y
    Q = (λx.x I x) F

**Claim.** Write $t_0=2$ and $t_{i+1}=2^{t_i}$. The term $Q$ is strongly normalizing with normal form $\lambda y.y^{t_4}y$, where $t_4=2^{65536}$. **No β reduct of $Q$ is simply typable.**

**Proof.** We have $Q\to^* F I F\to^* N F F\to^* F(F F)$. Expand only the outer $F$ to obtain $\lambda y.(F F) N y y$. The closed prefix satisfies

$$
(F F)N\to^* F N N N\to^* N\,N\,N\,N\,N \to^* C_{t_4}.
$$

Five copies of two, associated to the left, give four exponentiations. The claimed normal form follows. It has $4t_4+4$ bits. Strong normalization follows from the same non-erasing argument or the **63-node proof** found automatically. The root type in that proof is $(o\cap(o\to o))\to o$. The innermost $y$ supplies a value and all the other copies act as endofunctions.

The subterm $y\,y$ forces a circular equation in ordinary simple types. If *any* β reduct had a simple type, confluence and preservation of simple types by β reduction would give that type to the normal form too. This is impossible. The same obstruction applies to every $\lambda y.y^k y$ with $k\ge1$. The argument concerns finite simple types without recursive equations.

## Checks and boundaries

    python3 intersections.py 01000101100001100001100110110100000011100111010 --strategy split
    python3 intersections.py 0100010110001010000001010111000000111001110101010 --strategy spine --proof
    python3 -m unittest test_intersections

[The symbolic test](../test_intersections.py) interns applications between numeral values as ordered pairs. On an ordinary function it instead runs the given finite iterator. It independently builds the two sides of the return formula for $m=1,2,3,4$ and compares the resulting application trees. It also checks the five-copy prefix. The type checker verifies termination of the two bit strings. The arithmetic identifying their normal forms and the generalization to all inputs are mathematical arguments, separate from that checker.
