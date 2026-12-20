# One table, two meanings of a cycle

*Lambweh note 100 · Automatic full normalization and weak-head divergence*

For a first test take $D=\lambda x.xx$, $\Omega=D D$, $I=\lambda z.z$. All three programs below contain the same cyclic application.

| Program | Weak head | Full β-normal form |
|---|---|---|
| $\Omega$ | diverges | none |
| $\lambda r.r\,\Omega$ | immediate | none |
| $(\lambda r.I)\,\Omega$ | reaches $I$ | $I$ |

A procedure that evaluates both operands early will see the cycle in all three. Which conclusions can it safely draw?

[call_table.py](../call_table.py) extends the [eager normalizer](../eager_nf.py) with an explicit work stack, application keys, and two ways to justify cycles. [The 45–46 ledger](../results/branches/proofs.json) includes a 46-bit normalizer needing 1,051 simultaneously pending calls, four 45-bit proofs using a cycle under full evaluation and two proofs of genuine weak-head divergence.

## Shared machinery

Intern each lambda as a positive integer representing its body and a vector of captured value numbers. Keep the shortest initial segment reaching all its free de Bruijn indices. Compute the required length by index plus one at a variable, maximum at applications and subtraction of one floored at zero under a binder. Closures capture earlier values, so these descriptions are well founded.

Evaluate variables by indexing, lambdas by interning and applications by evaluating both sides, then requesting the pair of result numbers $(f,x)$. For positive $f$ evaluate its body with $x$ prepended to the captured vector. Cache each finished pair. Maintain a second dictionary mapping pending pairs to their depth. On re-entry the difference in depths gives the length of the cycle of call dependencies. It counts calls, not β-contractions.

## Full evaluation

Here 0 denotes an arbitrary rigid variable spine whose arguments all have full normal forms. A free rigid variable starts at 0. For the pair $(0,x)$ quote $x$ and return 0. Quoting 0 succeeds immediately. Quoting a lambda applies it to 0 standing for a fresh variable and quotes the result. Quote the root result as well. A re-entry of a pending pair stops this run.

**Finite success proves normalization.** Interpret the numbers by sets of concrete values. Every representative of 0 has a normalizable rigid spine. Every positive number represents its lambda instantiated with any representatives of the captured entries. Induct on the finite call derivation. Evaluation reduces to some representative, and quotation proves normalization of any representative of its input. In the application case a lambda consumes the evaluated argument by one β-step. A neutral operator gains one argument whose normalization is supplied by the quotation premise. In the quotation case opening the lambda with a fresh variable gives exactly the body to normalize. The universal quantifier over representatives justifies reusing a result with different rigid variables. Successful memo entries can be unfolded in completion order.

**Re-entry proves absence of a full normal form for nonerasing inputs.** Check that every binder is used, including binders inside values. By the λI theorem in [note 34](34-nonerasing.md), a normalizable input would be strongly normalizing. On such an input even the uncached eager evaluator with quotation has a finite derivation.

To see this last implication, realize the abstract values concretely, retaining the actual neutral arguments. Induct lexicographically on maximum remaining β-reduction length and term size. Evaluate application children by the smaller-size case. Reducing either child decreases the first coordinate. Applying a lambda then strictly decreases it again. In the neutral case quotation acts on the smaller operand. To quote a lambda evaluate its body with the binder renamed to a fresh variable, which is smaller, and quote the resulting value. This last invocation is on a reduct of that smaller body. Equivalently, prove evaluation followed by optional quotation together, handling a value directly. The implementation's extra pair $(f,0)$ during lambda quotation is just the request to open this body. There is no need to charge an artificial contraction to the original term.

Project this finite derivation onto the value numbers. The abstract rules are deterministic. Repeating an active pair would require its unique finite derivation to contain a strictly smaller derivation for the same pair, impossible. With erasure the last conclusion fails, as the third example shows. The checker returns unknown on such a cycle.

## Weak-head evaluation

Use only closed terms. Now 0 means no weak-head normal form. It absorbs in **operator** position. An operand of 0 may still be discarded. There is no quotation. At active re-entry tentatively return 0 and mark that key. Require the original invocation of every marked key to return 0, rejecting the entire table if any check fails. Require the root to return 0 as well.

**Why does this say anything about lazy reduction?** The completed table satisfies simultaneous equations, one per visited application. Use a step index $k$. Say a concrete suspended term agrees with a number to index $k$ when, if it exposes a lambda in $j\le k$ weak-head β-steps, the number is positive, the body matches and the captured suspensions agree with the recorded environment to index $k-j$. Unused environment entries do not matter. This definition recurses into earlier value numbers. Agreement is downward closed.

For each visited evaluation, agreeing input environments give agreeing results. Induct first on $k$, then on syntax size. Variables and lambdas follow from the definition. If an application exposes a lambda within budget, its operator exposed a lambda in some $j<k$ steps. The smaller syntax gives a matching positive operator number, with captured entries agreeing to $k-j$. The operand suspension agrees with its number to $k$ by the other smaller-syntax premise, whether forced or discarded. One contraction leaves $k-j-1$ for the matching table body. Its evaluation is covered by the strictly smaller index even when this application was a back edge. This completes the induction. Agreement with 0 for every $k$ rules out any finite weak-head reduction. A positive abstract answer alone gives no converse.

## Replay and limits

Run `python3 branch_frontier.py --cross-check` to regenerate the frontier in memory, check the published evidence and compare both modes on all closed inputs through 27 bits with a 500-operation budget. Run `python3 -m unittest test_branches` for erasure and malformed evidence controls. The certificates are deterministic replay recipes, including the work budget and observed counts. The verifier reruns the procedure. These are mathematical soundness arguments plus executable checks, without a formal proof of the implementation. A cutoff, failed consistency test or missed cycle is inconclusive.
