# Thirteen iterations hiding behind a constant

*Lambweh note 155 · [Compressed inference](154-compressed.md) · [Examples and tests](../test_compressed_rank.py)*

Two 47-bit programs on the open lists had neither a weak-head answer nor a full answer. Both have minimum intersection rank eight in the calculus of [note 151](151-ranks.md). Their normal form is the Church numeral obtained by **thirteen iterations of $t\mapsto t^{2^t}$ starting at two**. Even the second iterate is $16^{65536}$. The inference machine needs just 276 different calls for each program.

    01000101101000000011000010110000001110011101010
    01010001101000010110000001110011101010000000110

Use unrestricted pure β reduction, including underneath lambdas. Put $C_m=\lambda f x.f^m x$, $H_m=\lambda x.x\,C_m\,x$, $A_0=K=\lambda a b.a$ and $A_{j+1}=\lambda u.A_j$ with $u$ unused. The sources are $(\lambda x.xxA_1)H_2$ and $((\lambda x.xx)H_2)A_1$.

## When does the calculation become arithmetic?

**Claim.** For $m\ge1$ and $j\ge0$, both source patterns with $H_m,A_j$ are strongly normalizing. Set

$$
M=m^{m^m},\qquad f_m(t)=t^{m^t},\qquad
d(j)=\lfloor j/2\rfloor+
\begin{cases}
1 & j\text{ even},\\
3 & j\text{ odd}.
\end{cases}
$$

If $M\ge d(j)$ the answer is $C_{f_m^{M-d(j)}(m)}$ where the superscript on the function denotes iteration. Otherwise it is a member of the constant family given by the transitions below.

**Proof.** Write $H=H_m$, $N=C_m$. Both programs reduce to

$$
H H A_j\to H N H A_j\to N N N H A_j\to^* H^M A_j.
$$

For positive $a,b$ the term $C_a C_b$ reduces to $C_{b^a}$ since each of the $a$ iterations multiplies the number of copies of the function by $b$. Thus $N N N$ denotes $m^{(m^m)}$. We never appeal to η conversion.

Work from the inside. In one application $H$ offers two arguments to a constant. Three cases suffice.

$$
H A_{j+2}\to^* A_j,\qquad
H A_1\to^* K A_1\to A_2,\qquad
H A_0\to^* N.
$$

So an even number of extra constant binders buys one delay per pair. An odd leftover adds a detour from $A_1$ through $A_2$ to $A_0$. This gives exactly $d(j)$ applications to reach $N$. After that,

$$
H C_t\to C_t C_m C_t\to^* C_{t^{(m^t)}}.
$$

For the two sources $M=16$ and $d(1)=3$. Adding one unused binder **increases** the number of arithmetic iterations to fourteen, since $d(2)=2$. In either case the BLC length of the final numeral for $v$ is $6+5v$.

To see strong normalization, take the indicated finite reduction with the numeral expansion done first and the iterations done inside out. The initial steps and the positive numeral calculations use their arguments. The constant transitions discard only closed normal forms, namely numerals or constants. A normal form has a top-free intersection proof by typing each neutral spine and collecting demands under lambdas. Lift that proof back over each β step as in [note 148](148-intersections.md). Every occurrence of a substituted argument in a top-free proof has at least one typed visit. If there are none because the redex erases its binder, supply the discarded closed normal form's own proof as the one domain component. Thus the original term has a top-free proof. This reasoning covers even the cases with too few iterations to reach a numeral.

## An exact compression law

Can we predict the saving from the syntax? Here is a family where we can. Write $I=\lambda x.x$, $D=\lambda x.xx$, $B_0=I$, $B_{n+1}=D B_n$. For positive $n$ the minimum rank is two. Simple typing fails on $D$. At rank two each use of $B_i$ can be assigned a fresh simple identity type, applying one instance at the type of the other to get another identity. Starting with $I$ proves this inductively.

For the optimized [machine](../compressed_rank.py) started at rank two on $B_n$, let $s_n$ count distinct calls and $w_n$ count calls after expanding every shared edge with multiplicity. Then

$$
s_n=6n+2,\qquad w_n=8\cdot2^n-6.
$$

**Proof.** At the base we visit the identity and its body. At one layer we visit the application $B_{i+1}$, the lambda $D$ with one slot, its body $xx$, and the operator occurrence $x$ with the other occurrence pending. The operator forwards to $B_i$ at ceiling zero with that pending argument. This fifth call splits the spine. It asks for $B_i$ with an empty stack, and for $x$ with an empty stack at zero. The latter is the sixth call and forwards to exactly the same empty-stack $B_i$ at zero. The binding remembers which $B_i$ was saved, so distinct layers do not collide. The occurrence with a pending argument and the one without it are distinct. Hence one copy of the recursive cost for $s$ and two for $w$, both with an additive six. Solving the recurrences gives the formulas. The root's higher ceiling changes no count.

At $n=100$ the machine has 602 states. [Note 152](152-rank-cost.md) counts $7\cdot 2^n-5$ visits for the earlier machine. The two traversals differ at the simple cut, so only the optimized traversal has the $8\cdot 2^n-6$ formula. These are counts of inference calls. They do not measure β reductions, proof bytes or peak memory.

## Reproduction and limits

    python3 -m unittest test_compressed_rank.Compressed.test_iterations test_compressed_rank.Compressed.test_sharing
    python3 compressed_rank.py 01000101101000000011000010110000001110011101010 7
    python3 compressed_replay.py --controls

The arithmetic test uses shared symbolic numerals for $m=2$, $0\le j<8$. The second command rejects seven and succeeds at eight. The last checks the archived certificates and lower ranks for both programs. The rank-eight result is for these sources. The family theorem asserts termination without a uniform bound on rank.
