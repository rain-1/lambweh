# Let a failed call propose the next lemma

*Lambweh note 123 · Case 10 and a comparison of the application calculi*

[Search](../return_bounds.py) · [Comparison](../compare_bounds.py) · [Measurements](../results/returns/comparison.json) · [Proof ledger](../results/returns/proofs.json)

## Four obligations solve case 10

The program `010001101000011000000111100001011011001111010` is $(\lambda x.xx)F$ with

    F x     = x (H x)
    H x y z = x (B y z)
    B y z a = a z (y a).

It reaches a lambda and has **no full β-normal form**. Use ordinary β-reduction under arbitrary contexts, including under lambdas. The program and its lifted presentation are nonerasing. Consequently an infinite reduction suffices by the λI theorem in [note 34](34-nonerasing.md).

Write $s=H F$. We reach $F s$ after two lifted instructions. We want a family containing this call, with the property that each member reduces to a term containing another member. Suppose $X,Y$ range over a grammar $G$ yet to be constructed. Start with $s$ as its only production. Try two shapes of call, $F X$ and $X Y$.

1. $F X\to X(H X)$. This is the second shape if we admit **$H X$**.
2. $s Y\to^*\lambda z.F(B Y z)$. This is the first shape if we admit **$B Y z$** for arbitrary $z$.
3. $(H X)Y\to^*\lambda z.X(B Y z)$. The second production just discovered handles the argument.
4. $(B X z)Y\to^*Y z(X Y)$. Inside the result sits the second shape unchanged.

That is the entire proof. Formally let $G$ be the least set containing $s$ and closed under $H X$ and $B X z$ for all $X\in G$ and arbitrary $z$. Every $G$ operator has one of the three forms covered by lines 2–4. Every line performs an actual contraction. We can therefore keep reducing inside the selected occurrence indefinitely. A sibling may be a rigid variable or a complicated term. Its value has no bearing on the proof.

The same four obligations work when $B y z a$ is any nonerasing applicative context containing $y a$. The regression test varies the number of enclosing applications. A failure to find an occurrence says nothing about whether the term normalizes.

### How the computer discovered the grammar

The search enumerates closed prefixes $A s$ of a short lifted entry trace. Put the obligations $(A X,X)$ and $(s Y,A)$ on a queue. A pair $(t,h)$ asks whether a reduct of $t$ contains $h\,u$ for a usable $u$. Search by traversing subterms and contracting partial or saturated constant heads. For a partial call the remaining binders are opened with opaque symbols. No rule reduces an opaque symbol. Opening a bare constant does not count as progress.

If $u$ is a grammar variable or the seed, discharge the obligation. Otherwise require exactly one grammar-variable occurrence. Replace it by a hole, and interpret each opaque leaf as an arbitrary argument. For every new wrapper $W$ enqueue $(W[X]\,Y,X)$. The goal set can therefore grow during proof search. It is the closure of this queue that justifies using the generated productions together. The implementation uses bounded, greedy choices. It makes no claim to find the smallest grammar. The proof here took four one-block reductions. No input identifiers or special $F,H,B$ definitions appear in the search.

## How good is the application calculus?

There are two different tests. The [weighted paths](119-delays.md) and [two-kind table](120-bridge.md) prove **weak-head divergence**. The [new return-set calculus](121-returns.md) uses stronger demands to prove **full divergence**. We compare like with like.

### Weak head

The first benchmark is deliberately favorable to the two numerical rules. It keeps their outer lambda structures and substitutes all ordered applicative bodies of up to five leaves over the prescribed variables. Each method sees every program independently. The cycle detector has 32 steps and 500 nodes. The control-flow analysis uses history depth one, variable forwarding and a 10,000-operation budget. All entries count divergence proofs.

| Grammar | Programs | Cycle or pump | Forwarding flow | Numerical rule | Numerical wins missed by both |
|---|---:|---:|---:|---:|---:|
| Weighted paths | 15,764 | 4,165 | 7,258 | 1,493 | 404 |
| Two kinds | 3,873 | 431 | 2,727 | 616 | 68 |
| Combined | 19,637 | 4,596 | 9,985 | 2,109 | 472 |

The first two methods together prove 10,016. Adding the numerical rules brings that to **10,488**, a 4.7% increase. The bounded evaluator also observed 7,003 halts, none contradicted by a divergence proof. The remaining 2,146 inputs receive no verdict here. No inference about their true status is needed.

Now take the much broader [historical matrix](87-reach.md). Among 33,415 distinct goals the two rules find only **five** weak-head proofs, all by weighted paths. Two of these had no win in any of the 25 old columns. The implementation filters by the necessary lifted rule shapes and uses the ordinary bounded entry search. These are specialized rules with real marginal coverage. The strong showing on their own grammar does not carry over to arbitrary syntax.

### Full normalization

On the historical [113-row specialist panel](../results/reach/deep_full.csv) we ran the exact hoisted evaluator, the grammar learner and the two return-set modes, with depth through three and at most 3,000 propagation events per saturation attempt. An open goal is closed by binding its free variable, preserving the full-normalization question. The new implementation obtains 37 answers, comprising ten exact normalizations, four grammar proofs and 23 return-set proofs. All agree with the archived verdicts.

The historical 55 columns together solved 106 rows. Our search adds **four of the seven misses**, representing three distinct goals. The joint total is 110. This compares outcomes under different resource budgets, including historical timeouts. It establishes no general subsumption or speed ranking.

## The new frontier

| Bits | Input rows | New full divergences | New full halts | Remaining full questions |
|---|---:|---:|---:|---:|
| [45](../results/arguments/remaining45.csv) | 14 | 4 | 1 | [9](../results/returns/remaining45.csv) |
| [46](../results/arguments/remaining46.csv) | 69 | 24 | 0 | [45](../results/returns/remaining46.csv) |

At 45 bits the open input rows are 3, 5, 6, 7, 9, 11, 12, 13 and 14. Four contain erasure and need a justification before an infinite inner reduction can prove divergence. Rows 11–13 share a composition pattern. The experiments did not resolve them. At 46 bits there are still [14 weak-head questions](../results/returns/head46.csv) in this panel, including row 34 whose full question is now settled. Separate older head-only archives are outside the experiment.

    python3 return_bounds.py
    python3 compare_bounds.py
    python3 -m unittest test_return_bounds test_argument_bounds test_lookup

The first command reconstructs the frontier. The second prints the comparison data. All computations for notes 121–123 ran on the authorized backup after goblin timed out. The proofs are mathematical arguments supported by Python checks and have no proof-assistant formalization.
