# Can a self-applicable specializer rediscover pair?

**Yes, with a mathematical pass and an environment analysis.** The [generated program](../results/mix/h1.scm) reads no environment, walks each encountered lambda body once, and skips arguments when the operator returns 0 or 2. Compare the [same table with all binder inputs retained](../results/mix/h1-all.scm). The compiler never reads the handwritten `pair`. We use it only as a test oracle.

The surprise was what happened on other tables. An interpreter with *six* labels also lost its entire environment, and gave 50 proofs missed by all four default chains on our ledger sample. Following that clue led to [a decision procedure for the whole one-probe family](78-single-probe.md).

## What was automatic?

We used [Scheme Specialization Lab at 494a2bd](https://github.com/rain-1/scheme-specialization-lab/tree/494a2bd20519823b9f3aa69a342139b5abed2e7e) unmodified. Our [two-input interpreter](../specialize/chain.scm) has a static application model and a dynamic de Bruijn tree with an environment. Its only variable rule is list lookup. It knows neither the height nor any distinguished variable value.

```scheme
(define generate (run (mix mix-source mix-source)))
(define compile-chain (run (generate (read-one "specialize/chain.scm"))))
(standalone (compile-chain (plan A #t)))
```

* We supplied a [planner](../specialize/compiler.ss) that checks the table, selects binder probes by the theorem below, and computes the columns of the inverse operation. Passing `#f` retains all probes.
* Self-application generates the compiler generator. Its compiler specializes the interpreter to each plan. Each static walk over the columns becomes straight-line code with residual recursive calls on the dynamic tree. We check equality with direct specialization, including the compiler itself.
* We supplied a small analysis of that residual code. If every recursive call passes the environment unchanged or pushes the same quoted constant, every valid lookup returns that constant. The initial environment is empty and closedness ensures that every lookup is valid. Project the state to its tree component. Unrecognized state uses or multiple pushed constants disable projection. A separate lowering emits ordinary Scheme, branching on the operator once and skipping the operand for constant rows.

Mix alone keeps the environment and all the probes. The passes apply to every eligible input table. Neither tests for a particular height. With height one the result is

```scheme
(lambda (term)
  (let loop ([x term])
    (if (number? x)
        '1
        (if (null? (cdr x))
            (vector-ref '#(1 2 2) (loop (car x)))
            (case (loop (car x))
              [(0) 0]
              [(1) (vector-ref '#(0 0 2) (loop (cadr x)))]
              [(2) 2])))))
```

The two vectors are the lambda and argument decisions in [pair](../chain.py). A structural induction now gives identical labels on every closed tree.

## The exact set of probes

A closed program halts when call-by-name head reduction first exposes an unapplied lambda. We do no η steps or reduction under a returned lambda. Label zero proves weak-head divergence. All positive labels are inconclusive.

Use the chain 0,…,⊤ with A(0,q)=0 and A(⊤,q)=⊤. Here **both** arguments of A must be monotone. Variables read their environments, applications use A, and a lambda with body labels B(q) receives the least positive f such that

    B(q) ≤ A(f,q) for every q.

As in [note 74](74-head42.md), a finite return derivation would produce a positive lambda label bounded by the original label. In the application case the returned operator is bounded by the original operator, and the displayed inequality bounds the instantiated body. So zero excludes any finite return. The binder can be computed as the maximum of the least qualifying positive f at each q.

By structural induction B is monotone in q. At nested lambdas increasing any outer label increases the body pointwise, which can only shrink the set of qualifying f. For each positive row f, retain the last q of each constant run whose value is below ⊤. Take the union across rows. The last inequality of each run implies all earlier ones in the run. Bounds of ⊤ are automatic.

**Every retained probe is necessary** for a fixed subset of comparisons that works for arbitrary monotone bodies. Suppose q was retained because the row f ends a run of value v < ⊤ there. Take B(i)=0 for i<q and v+1 elsewhere. This is monotone and passes that row everywhere except q, including when q is the last index. Omitting q would admit f, while with q every label through f fails. This minimality statement allows abstract bodies that might not be realized by lambda terms. It does not rule out adaptive tests.

For the default three-label table, the sole relevant row is (0,0,⊤). Only q=1 survives. For [flat](../results/mix/flat.scm), every intermediate row f has value f−1 through q=3 and ⊤ thereafter. Only 3 survives. Even [zero](../results/mix/zero.scm) produces an environment-free program, this time substituting 0. It proves nothing on closed inputs.

## A trap when ranking larger domains

Heights three and four proved the same number of sample cases. Could one just keep the larger model? In fact, **every nonempty finite interval of default heights** occurs as the exact set of heights proving some closed term divergent.

Let D = λx.x x, I = λx.x and K(U) = λz.U for fresh z. For 1 ≤ a ≤ b form

    Rₐ = K^(a−1)(D) applied to a−1 copies of D
    Lᵦ = λx.x D … D I                     (b copies of D)
    T  = Lᵦ Rₐ.

Use the default height-h tables of [note 75](75-chain.md) for all integers h≥1. D has label 1 and I has label ⊤, the latter by testing q=h. Wrapping a closed positive label in K increments it, saturating at ⊤, by testing q=0. Applying to D decrements a finite positive label and leaves ⊤ fixed. Thus Rₐ has label 1 precisely for h≥a, and ⊤ otherwise.

When h≤b, every finite x reaches zero before I, while the bound on x=⊤ is automatic. Lᵦ gets 1. When h>b, x=b+1 reaches 1 just before I and then ⊤. No intermediate row permits that at a finite argument. Lᵦ gets ⊤. Hence T gets zero exactly on [a,b]. Operationally Rₐ reduces to D and the head eventually loops at D D with a suffix. Taking a=b separates each height from **every** other height.

## Measurements

[Raw results](../results/mix/bench.json) on the paired ledger panel from [note 75](75-chain.md), comprising 12,000 known weak-head divergers and 1,232 halts. Times are median process CPU milliseconds over five passes through the parsed panel in Chez Scheme 10.0.0. The columns successively use the generic interpreter, generated full-column interpreter, generated reduced-column interpreter and final standalone code.

| Model | Probes | Generic | Mix | Cut | Final | Proved |
|---|---|---:|---:|---:|---:|---:|
| [h1](../results/mix/h1.scm) | 1 | 8.973 | 5.335 | 2.586 | 1.356 | 3,456 |
| [h2](../results/mix/h2.scm) | 2,1 | 13.653 | 8.181 | 4.196 | 3.631 | 1,625 |
| [h3](../results/mix/h3.scm) | 3,2,1 | 20.486 | 11.967 | 6.296 | 5.863 | 1,588 |
| [h4](../results/mix/h4.scm) | 4,3,2,1 | 32.724 | 18.051 | 9.944 | 9.215 | 1,588 |
| flat | 3 | 62.848 | 33.011 | 3.543 | 2.231 | 148 |
| [stairs](../results/mix/stairs.scm) | 4,3,1 | 26.207 | 15.447 | 5.969 | 5.634 | 57 |
| zero | 0 | 38.538 | 20.105 | 2.009 | 1.103 | 0 |

All four paths agreed on all labels with each other and the Python reference for each model on 15,219 inputs, including all 1,972 closed terms through 20 bits and 15 height windows. No halt was rejected. The seven models together proved 3,653 ledger divergences. The planner also passed every monotone body against every admissible three- and four-label table, 17,250 comparisons, with a removal witness for each of 1,272 retained columns.

Setup for self-application and compiler generation took 5.514 ms. Planning, generating and evaluating h1 averaged another 0.410 ms over 20 builds. At this panel size reuse matters. The last stage includes both environment projection and table lowering. The JSON syntax counts measure Scheme pairs outside vector literals before and after the full transformation. Large residuals can grow, and several probes still give potentially exponential work in binder depth. These timings compare Scheme with Scheme on one host. The measurements and proofs are independent of any claim about peak compiler performance.

## Replay

From the Lambweh root with Python 3.10+ and Chez Scheme, use a sibling clone or pass a different lab path. Only trusted Scheme source should be loaded.

```sh
git clone https://github.com/rain-1/scheme-specialization-lab ../scheme-specialization-lab
git -C ../scheme-specialization-lab checkout 494a2bd20519823b9f3aa69a342139b5abed2e7e
echo '#(#(0 0 0) #(0 0 2) #(2 2 2))' |
  scheme --script specialize/compile.ss ../scheme-specialization-lab
python3 specialize/replay.py ../scheme-specialization-lab
python3 -m unittest test_single_probe
```

The first command after checkout needs no Python oracle or benchmark files. The [full replay](../specialize/replay.py) invokes [the lab experiment](../specialize/run.ss), rebuilds the artifacts and refreshes the timings. Set `SCHEME` to change the executable for Python. Use the resulting lambdas only on closed trees, encoded as integers, one-element lists for binders and two-element lists for applications. The tree for Ω is `'(((0 0)) ((0 0)))`, with exactly one binder on each side.
