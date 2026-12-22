# How little of the normal form must we keep?

*Lambweh note 164 · [Evaluator](../lazy_halt.py) · [Open-case trials](../halting_challenge.py) · [Replay](../halting_replay.py) · [New halters](../results/halting/normal.csv) · [Comparison](163-halting-comparison.md)*

Consider a 47-bit input from the [width snapshot](../results/width/remaining47.csv).

    01000101100000010110011100110110001101000011010
    (λx.x (λy z.z (y (z y)) (λu.z)) x) (λx.x x)

The [size evaluator](../normal_size.py) finds **268,041,805,961,091,197** leftmost-outermost β contractions ending in just **10 BLC bits**. We can prove full normalization with 148 entries in a closure table including its rigid marker. A second spelling below finishes one contraction earlier.

    01000101101000011010000001011001110011011000110

The two wrappers reach the same expression. Put $D=\lambda x.x\,x$ and $H=\lambda y z.z\,(y\,(z\,y))\,(\lambda u.z)$. The first wrapper gives $D\,H\,D$ then $H\,H\,D$. The second immediately gives $H\,H\,D$. The size calculation and the proof of existence use different amounts of information.

## An evaluator that keeps just enough

Weak head stops at the first exposed lambda of a closed term. Here we want a full β-normal form, including under lambdas. The evaluator combines the neutral value of [eager evaluation](../eager_nf.py) with suspended arguments and closure interning. We never need to know **which** already normalized variable spine we have, or how many arguments it has.

Use two judgments on a term in an environment. A successful force supplies either a lambda closure or a special value $R$. The latter represents any expression reducing to a free variable applied to zero or more normalizable arguments. A successful readback certifies existence of a normal form.

1. Intern each closure by its syntax and the identifiers of precisely its free bindings. Forward a variable to its binding. When closing new syntax, already forced bindings may be replaced by their results.
2. Force a lambda by returning its closure. To force an application, force just the operator. If the result is a lambda, force its body in the extended environment with the **suspended** argument. If the result is $R$, first establish readback of the operand. Then return $R$.
3. For readback, force the closure. A rigid result suffices. For a lambda, read back its body with a fresh variable represented by $R$.
4. Save only completed judgments. A repeated active demand, stack or table limit, or timeout leaves the question open. The optional shortcut called `cut` also accepts a readback if all free bindings are rigid and simple inference on the open syntax succeeds, allowing separate simple types for free occurrences.

**Soundness.** Interpret $R$ independently at every occurrence by any such normalizable neutral. Interpret a closure by capture-avoiding substitution of realizations of its bindings. For a completed force to a closure, any starting realization reduces to *some* realization of that closure. For readback, every realization normalizes. Prove these two assertions together by the order in which judgments complete. An already justified force can be used to reduce any captured subexpression before using a new closure. The application rule with a lambda performs a genuine β step after those reductions. An application of a neutral to a normalizable operand is again a normalizable neutral. Readback of a lambda chooses a fresh variable as one allowed realization of $R$. All steps inside the body are legal under the binder. This also explains why merging the identities of two rigid variables cannot introduce a false positive.

For the shortcut give every free occurrence a distinct fresh name and use its simple proof. Normalize that open term first. Substituting normalizable neutrals for the names in its normal form preserves normalizability, since no substituted head can turn into an applied lambda. This proves the readback claim. We never infer a function result from mere simple typability. The shortcut is used only when readback itself is the requested conclusion.

These are sufficient positive rules. They allow the program to erase a divergent operand. They do not prove strong normalization, give an unshared reduction length or distinguish the final variables. The exact counts at the start came from a separate calculation.

## Returning to the open questions

The [comparison](163-halting-comparison.md) suggested testing lazy closures on the **original** inputs, even where an earlier search had already tried related methods on reduced goals. We tried six configurations on all 9,381 remaining full questions. Each got up to 12 ms of thread CPU per input, with the same scoring convention as the comparison. The first three were run in one batch, then the last three separately. All attempts are archived in [the first batch](../results/halting/challenge.csv) and [the follow-up](../results/halting/followup.csv).

| Configuration | Full halts |
|---|---:|
| Lazy closures | 175 |
| Lazy after η contraction | 175 |
| Simple inference after η and parallel β passes | 0 |
| Shared syntax, policy 208 | 112 |
| Erasing rank 24 after η and one bounded β pass | 0 |
| Split proof lifting after η | 0 |

The two lazy columns differ on two sources. Their union has 176. One more comes from shared syntax alone. The six columns establish **177 additional full halts**, representing 150 distinct archived full goals. Eleven also settle a previously open weak-head question. The three preprocessing variants that found nothing also stopped for resources on many rows. These results concern the particular budgets and inputs.

| Bits | New full halts | Remaining open in either mode |
|---:|---:|---:|
| 45 | 0 | [36](../results/halting/remaining45.csv) |
| 46 | 0 | [122](../results/halting/remaining46.csv) |
| 47 | 8 | [645](../results/halting/remaining47.csv) |
| 48 | 15 | [1,288](../results/halting/remaining48.csv) |
| 49 | 46 | [2,709](../results/halting/remaining49.csv) |
| 50 | 108 | [5,627](../results/halting/remaining50.csv) |

This leaves 9,204 full questions and another 1,223 programs whose full divergence is known while weak head is open. The older intensive lists use different budgets. These are additions to the comparable archive.

### How many are really beyond the old evaluator?

All timed successes replay without timers. We also ran [shared syntax reduction](../shared.py) on the original inputs at policy 208 and 24,000 nodes with no CPU cutoff. It certifies **176 of 177**. Thus most of the practical gain can also be had by giving an older general evaluator more time on the original programs. This observation would have been obscured by counting only the first winner.

The single shared-syntax miss was

    01000101101010000001011000011110011100110001110110

Lazy evaluation uses 2,485 closure entries including the marker. [The independent stack evaluator](../normal_size.py) uses 128,786 entries and gets a **541-digit** normal-order step count, beginning 1081673198530533, with a final size of 84 BLC bits. The [ledger](../results/halting/normal.csv) gives the entire integer. The stack evaluator had a 35,000-entry allowance on the other cases, raised to 400,000 on this sole shared miss. In total 82 exact step and size pairs were obtained. A blank is an unfinished measurement. Every new verdict is confirmed by the syntax evaluator or by the exact size evaluator.

## Reproduction

    python3 halting_replay.py
    python3 -m unittest test_halting_bench test_lookup50
    python3 audit_lookup50.py --halting
    python3 lookup.py --through50 01000101101010000001011000011110011100110001110110

Replay uses the archived hits. The last two commands require the optional through-50 index. To rerun both timing experiments and replace their dependent files, use a separate checkout.

    python3 halting_challenge.py -j 5
    python3 halting_challenge.py --more -j 5
    python3 halting_replay.py --write

The measurements were made on tiamat at kbld.uk when goblin was unreachable. The analysis uses mathematical arguments and executable checks without formal verification.
