# Two stacks of swaps, one subtraction

*Lambweh note 178 · [Lean proof](../formal/census/Swap.lean) · [Binding to the binary source](../formal/census/Supplement.lean)*

    010001011000110100000010110011100010000110110

This 45-bit program diverges at weak head. Consequently it has no full β-normal form. A small recurrence also tells us exactly when to look for successive copies of the same pattern.

Use ordinary call by name, stopping at the first exposed lambda. Each contraction on the left spine counts once. For the full question allow pure β-reduction anywhere, including under lambdas. There is no η rule. Application associates to the left.

## The program

Let $I=\lambda z.z$, $K(t)=\lambda z.t$ for fresh $z$, and $R(t)=\lambda z.z\,t$. Define

$$F=\lambda x\,y.\; y\,(x\,I)\,(\lambda z.z\,y).$$

The source is $(\lambda x.x\,(K(x))\,x)\,F$. A wrapper $R$ swaps its payload with the next operand in one step. Put $T_0=F$ and $T_{i+1}=R(T_i)$. A checkpoint is the whole term

$$A(a,b)=F\,T_a\,T_b.$$

A finite head calculation enters $A(2,4)$ after 32 contractions. The exact starting point matters. The earlier checkpoints at 15 and 22 contractions are $A(2,2)$ and $A(0,3)$, which lie outside the invariant below.

## The cancellation lemma

With $i\le j$ we can go from $T_i\,T_j$ to $F\,T_{j-i}$ in $2i$ head contractions. At zero this is equality. For positive indices, two swaps remove one wrapper from each side.

$$T_{i+1}\,T_{j+1}\longrightarrow T_{j+1}\,T_i
  \longrightarrow T_i\,T_j.$$

An arbitrary stack to the right survives this calculation unchanged.

## Why the return cannot be the last

For $1\le a<b$ the following round is forced.

$$
\begin{aligned}
A(a,b)&\longrightarrow^{2} T_b\,(T_a\,I)\,T_{b+1}\\
&\longrightarrow T_a\,I\,T_{b-1}\,T_{b+1}\\
&\longrightarrow I\,T_{a-1}\,T_{b-1}\,T_{b+1}\\
&\longrightarrow T_{a-1}\,T_{b-1}\,T_{b+1}\\
&\longrightarrow^{2(a-1)} A(b-a,b+1).
\end{aligned}
$$

The transformed left index $b-a$ is positive and strictly smaller than $b+1$. The checkpoint therefore reproduces its own precondition. Every round starts with a head contraction, so a finite head computation would have to contain infinitely many contractions.

There is a useful stronger observation. **Two rounds simply add one and two to the two counters.** Applying the map twice gives $(a+1,b+2)$. A round costs $2a+3$ contractions and the following one costs $2(b-a)+3$. The pair costs $2b+6$ independently of the left index. Starting from the checkpoint at 32, the exact time of checkpoint $(2+m,4+2m)$ is

$$32+\sum_{j=0}^{m-1}(14+4j)=32+12m+2m^2.$$

Thus the pair of counters keeps growing even though the computation requires only a fixed recurring argument about cancellation.

## What Lean checks

[Swap.lean](../formal/census/Swap.lean) constructs the source and $T_n$ as literal de Bruijn syntax. Its `enter` proof uses 32 calls of the proof-producing head evaluator. `cancel` and `round` exhibit reductions for arbitrary indices. For the contradiction, Limb's `Height.standard` converts a hypothetical full normal form into a finite head computation. A head contraction strictly reduces its remaining cost, and compatible β-contractions cannot increase that cost. Strong induction on cost in `endless` rules out any such computation at a checkpoint. The theorem `Scan.Next.special` in [Supplement.lean](../formal/census/Supplement.lean) checks the exact encoding against the program used by the proof.

The [separate clock theorem](../formal/census/SwapClock.lean) counts every head contraction. Its indexed relation records the number of steps and both endpoints. The proof lifts the cancellation trace through the last argument, composes two rounds and inducts on $m$. Both the exact formula and divergence are kernel checked. Nothing here determines what happens for arbitrary starting pairs outside the invariant.

For reproduction, follow the [45-bit replay](../formal/census/README.md#extending-the-replay-to-45-bits). After the build, `bash next.sh join` checks the divergence proof and its connection to the classifier. Run `bash next.sh controls` for the clock theorem. The [axiom list](../results/formal/45/axioms.txt) separates the ordinary kernel proof from the large census checks.
