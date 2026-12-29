# A hundred thousand returns through a stack of templates

*Lambweh note 224 · [Compressed replay](../relay224.py) · [Return laws](220-heads.md)*

**If 46-bit specialist 32 reaches a first lambda, it needs at least 323,076,126 call-by-name β contractions.** The first replay gives 226,406,318. The stronger proof below keeps only 38 of the 846 arguments. This is a finite lower bound. Divergence remains possible.

    0100011010000110011000000101111001111000110110
    (λu.u u) (λx.x (x (λa b.x (x (λz.b)) a)))

Use ordinary β without η. Write K(z) for a constant abstraction returning z. As in note 220 let

    H(v) = λa b.v (v K(b)) a
    F    = λx.x (x H(x))
    W    = H(H(F))
    T    = H(W H(W))

## Compile a return into a stack instruction

Here is a reusable rule. Give a closed operator P distinct fresh variables as arguments. Run a symbolic head computation until it exposes one of those variables. It may also simplify arguments by compatible β-reductions. Record the exposed variable, all remaining arguments as templates, and a count c of forced head steps. Refuse the rule if the computation underflows, inspects a variable, or cannot complete within budget. For every substitution for these variables and every further stack, one can replace the call by the exposed argument with the instantiated templates prepended to the stack. The cost credit is at least c.

Indeed the witness precedes any inspection of an unknown operator. Every head contraction of a known abstraction with an available operand stays forced after substitution and appending the suffix. Every other β-reduction remains valid and cannot increase finite head cost by the [disjoint residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Subtraction of the forced contractions thus gives the stated credit. For the same reason one can simplify inside the instantiated templates later when reading the stack, before moving an argument into head position.

For P = T the two-variable compilation returns its second argument and **846 templates** in 2,178 head transitions. The fifth template is K(K(y)) for second variable y. These are precisely the two 423-argument returns analyzed in note 220. The source contracts once to F F, which reaches T with 857 arguments in another 2,206 transitions.

## Implementation and finite result

Each invocation pushes a reference to the shared template array, a position, and the two actual operands. The interpreter instantiates only the position it pops. A popped term may expose another T. In that case the same compiled instruction applies again. All syntax nodes are interned by exact equality. No matching up to a size threshold is used.

Besides the compiled rule the evaluator uses F with one operand, H with two and K with one, charging only one head step even for the two binders of H. The builder also simplifies K applications, F K(v) to v and saturated H applications inside arguments. Those shortcuts receive no credit. Splitting an application costs zero.

Run `python3 -B relay224.py` with assertions enabled. Credits exclude the initial contraction.

| T instructions completed | Accumulated credit | Stack entries including compressed slices |
|---:|---:|---:|
| 10 | 24,382 | 30 |
| 100 | 228,264 | 1,143 |
| 1,000 | 2,265,669 | 5,729 |
| 10,000 | 22,637,150 | 39,771 |
| 100,000 | 226,406,317 | 390,316 |

The last row supplies the lower bound after adding one. It says nothing about whether the pending stack will eventually be exhausted. The instruction schema is general, while the choice of T and the three primitive operators is specific to this source. The replay is a computational mathematical argument without Lean verification.

## The projected return

The stronger version comes from asking which parts of the stack actually matter. Call the templates of T in order $B_i(x,y)$. For the first 38 the syntax contains **no x**, as checked on the shared graph. So for any terms $a,b$ and any stack,

$$
 T\,a\,b\,\ldots \leadsto b\,B_1(b)\cdots B_{38}(b).
$$

Here the arrow permits forgetting a trailing list of operands. This is safe for a lower bound. If a call with extra arguments reaches a lambda, its operator prefix has to reach a lambda first. The credit for a complete return is now 3,121 forced β steps, because every saturated H requires two consecutive contractions. No credit is taken for any shortcut inside an operand.

Repeat the following procedure. At T, read two operands, remember only the second and **throw away the entire old stack**. Resume with that second operand and the first 38 templates. If this shortened stack runs out, the test is inconclusive. If a second operand repeats by exact syntax at two such visits, the same projected computation can be repeated forever, since every lap has positive credit. This would give a divergence proof even with different first arguments and different trailing stacks.

Run `python3 -B relay224.py --cut`. No exact repetition was found in 100,000 visits. The shortened machine never underflowed. Here are some record accesses to the freshly installed templates, counting positions from one.

| Returns already completed | Furthest position read so far |
|---:|---:|
| 49 | 23 |
| 22,449 | 32 |
| 57,265 | 38 |
| 100,000 | 38 |

Position 24 went unused for over twenty thousand visits and was then demanded. A proof that assumes a permanently bounded prefix on this evidence would be unsound. Position 38 suffices for this particular finite witness only.

The projected run credits 323,076,125 steps including 3,161 for the initial trip from F F to T. Add one for the original redex. More generally, if $b_0$ is the second operand of the initial T call (entry `init[1]`), the proof gives the same remaining credit of **323,072,964** for every $T\,a\,b_0$ with arbitrary closed first argument and any closed trailing operands. This follows from the very first projection. We have no corresponding upper bound.
