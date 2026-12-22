# A countdown whose proof rank grows without bound

*Lambweh note 160 · [Symbolic induction](../unbounded_rank.py) · [Benchmark](../unbounded_bench.py) · [Certificates](../results/unbounded/induction.json) · [Tests](../test_unbounded.py)*

Three 50-bit programs halt at weak head. **None has a full β-normal form.** The prover finds a common induction. After rounds of lengths $1,2,\ldots,m$ the visible part of **any** hypothetical normal form requires result rank at least $m(m+1)$. We can attain this bound exactly if we fill in just the unobserved parts freely.

We use pure β reduction including under lambdas, without η. Weak head evaluation stops at the first exposed lambda. Full normalization means existence of a finite β-normal form, or equivalently termination of leftmost-outermost reduction. The example contains erasure. Merely excluding strong normalization of the source would leave the full question open.

## A reason to believe a rank lower bound

Use the top-free [strict intersection calculus](151-ranks.md). An atom has rank zero. A finite nonempty domain has the maximum of its component ranks, with a floor of one if there are multiple components. An arrow takes the maximum of the codomain rank and the domain rank, incrementing the latter by one when positive. A variable uses any one of its binder's components. Every argument must be typed at every component in its slot.

Consider a visible piece $\lambda z.z\,A_1\cdots A_k$ of a normal form.

* If any $A_j$ is $z$ itself, the result rank is at least two. A simple result would give $z$ one simple type, with itself as a proper subtree in slot $j$.
* If any $A_j$ requires positive result rank $r$, the outer result rank is at least $r+2$. One increment comes from putting the child's type into the head's arrow domain. The other comes from putting that arrow into the binder domain.

These statements survive any filling of the other arguments. In particular, a chain of $N$ such heads, each calling its **own** binder and the last offering itself, forces rank at least $2N$. This is sharp for the observation alone. Put $I=\lambda v.v$ into the missing slots, keep the final bare self argument and work from the inside out. Give each head singleton arrow slots with the argument types just constructed and an atomic codomain. Give the last bare self occurrence the atom and collect both its types at the binder. This costs two there and two more per enclosing head.

Every finite closed normal form admits some finite top-free proof. Type each argument recursively, give each variable use an arrow consuming its arguments and returning an atom, and collect demands at each binder, using an atom for an unused one. Thus if the source forces such observations at unbounded $N$, **there is no normal form to type**. Confluence justifies observing different finite reducts. Once a variable head is exposed, further reductions preserve its binders, head and argument positions. This uses no subject expansion across an erasing redex.

## The three terms

    A   01000110100001100000010101011110100011001111011010
    B   01000110100001100000010101011110100011010011110110
    C   01000110100001100000010101111001101000110011110110

Write $K(z)=\lambda u.z$ and use juxtaposition with a list to append arguments in order. All three are $(\lambda x.x\,x) F$ with the following templates.

$$
 F=\lambda x.x\,L(x),\qquad
 L(P)=\lambda y z.P\,S(z)\,K(z)\,\mathrm{Tail}(P,y,z).
$$

| Term | $S(z)$ | Tail in order |
|---|---|---|
| A | $z$ | $(P\,y),\ z$ |
| B | $z$ | $z,\ (P\,y)$ |
| C | $z\,z$ | $(P\,y)$ |

Put $R_0=F$, $R_{i+1}=L(R_i)$ and $T_{i,j}=R_i R_j$. The control law at zero is immediate.

$$
 T_{0,j}\to T_{j,j+1}.
$$

The difficult part is to keep the recursive operand alive. A stack that swallowed that operand could invalidate the whole argument.

**Stack lemma.** For a fresh $z$, $H_i(z)=R_i\,S(z)\,K(z)$ reduces to $z$ with at least one argument. At zero we have $S(z)\,L(S(z))\,K(z)$ after one step. At the next index we have

$$
 H_{i+1}(z)\to^2 H_i(K(z))\,\mathrm{Tail}(R_i,S(z),K(z)).
$$

Substitute $K(z)$ for the fresh variable in the induction hypothesis. Its first argument is available, so $K(z)$ consumes that argument and returns $z$. Even if the old stack is now empty, the appended tail supplies another argument. This proves the lemma uniformly over the index.

For $i>0$ the first step of $T_{i,j}$ now opens

$$
 \lambda z.H_{i-1}(z)\,\mathrm{Tail}(R_{i-1},R_j,z).
$$

The lemma leaves the **entire outer tail** in place. So a child of the freshly bound $z$ is exactly $T_{i-1,j}$. At $i=1$ the same head has a bare $z$ operand, from the tail for A and B and from $S(z)$ for C.

From the wrapper we reach $T_{0,0}$, then $T_{0,1}$, then $T_{1,2}$. The first round descends once. The restart turns $T_{0,2}$ into $T_{2,3}$. Inductively round $r$ begins at $T_{r,r+1}$ and supplies $r$ more nested heads. Finish round $m$ and retain the final bare self argument. We have $N=m(m+1)/2$ heads. The rank argument gives the claimed contradiction for every proposed finite bound.

## How long does it take to see the proof?

The stack lemma costs $1+3i$ contractions. Exposing one positive-index head costs $1+1+3(i-1)=3i-1$. There is one wrapper contraction and $m+1$ zero-index steps through the end of round $m$. The cumulative cost **along the chosen path**, skipping other children, is

$$
 2+m+\sum_{r=1}^m\sum_{i=1}^r (3i-1)
   =2+m+\frac{m(m+1)^2}{2}.
$$

| Rounds | Heads | β contractions | Minimum rank of the observation |
|---:|---:|---:|---:|
| 1 | 1 | 5 | 2 |
| 2 | 3 | 13 | 6 |
| 3 | 6 | 29 | 12 |
| 20 | 210 | 4,432 | 420 |

The separate closure evaluator in the tests checks the formula after each of the first twenty rounds on all three terms. The finite counts are checks only. The quantified stack lemma is essential. The [47-bit normalizer](158-rank-iterator.md) is a control with a very long finite rise.

## What the machine discovers

The input to the prover is just the BLC string. After optional unused outer lambdas and a bounded head prefix it looks for $F F$. It recovers $L$ from the head of $F X$ on a fresh variable. It then exposes $L(P)Y$ on two different fresh variables, opens $z$ and splits the resulting $P$ stack into a prefix $A(z)$ and a tail containing the literal operand $P Y$. It tries different split points. The proof checks four open reductions, with variables treated as opaque.

1. $F X\to^* X L(X)$ and $L(P)Y\to^*\lambda z.P\,A(z)\,\mathrm{Tail}(P,Y,z)$.
2. $F A(z)\to^* z\,U$ with $|U|\ge q$. Require a bare $z$ somewhere in $U$ or the outer tail.
3. $L(P) A(z)\to^* P\,A(D(z))\,V$.
4. $D(z)\,b_1\cdots b_q\to^* z\,W$ on distinct fresh variables, with $|W|+|V|\ge q$.

The candidate $D$ comes from subterms of the first transferred operand. The checker substitutes it throughout the entire prefix and verifies equality. The last condition restores the induction invariant even with exactly $q$ arguments. Any remaining arguments survive. Substitution into open reductions is capture avoiding. Here the prover discovers $A=(S(z),K(z))$, $D=K$ and $q=1$. The search tries up to four opaque operands and up to twelve head steps per symbolic calculation. The witness stores $A$ and $D$ closed by an extra lambda and includes the six step counts for the first rule pair (including the opening of the body), base, transfer and consumption. Replay recomputes the identities with the proposed parameters, sharing the reduction code with discovery.

The family is infinite. For instance append any number of extra bare $z$ operands to A. The outer recursive position remains present and the stack inequality only improves. The tests also vary the implementation of $K$. A program outside the rule gets no verdict.

## Reproduction and scope

    python3 unbounded_bench.py --write
    python3 unbounded_bench.py
    python3 -m unittest test_unbounded
    python3 audit_lookup50.py --unbounded

Search over [the previous archive](159-rank-relays.md) found the three examples among 9,388 open full questions at 45–50 bits. All had known weak-head halts. The 569 distinct known normalizers in the rank and normal-order controls gave no hits. The 44-bit term also gave no hit. Its $F X$ returns $X$ applied to an expression that does not supply the required second rule. [Note 161](161-rank-siblings.md) investigates why the same rank argument is difficult there.

The [new archive](../results/unbounded/) leaves 9,385 open full questions and 1,223 additional programs with only weak head open. The 50-bit list falls to [5,737](../results/unbounded/remaining50.csv). The first command regenerates the data. The second checks the archived successes and resulting lists. The last uses the optional through-50 index. These are mathematical proofs with executable checks, without formal verification.
