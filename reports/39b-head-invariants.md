# How much of a divergence proof survives at weak head?

*Lambweh note 39b · Four strict tests and an extension of the composition calculus*

A proof that goes under a lambda can show non-normalization while the original program halts immediately. This note gives sufficient conditions for a stronger conclusion. All the top-level terms in the weak-head tests are closed. Weak-head evaluation always contracts the redex on the left spine, stopping at the first unapplied lambda.

## A table of infinitely many arrows

In [arrows.py](../arrows.py) a mark is a pair of a label and a natural number. D = (1,0) is bottom. A table lists application rules

    f · a ⇒ b

with either a mark or a wildcard in the argument position. Indices in one row may be constants or a shared natural parameter plus offsets. Each parameter is universally quantified within its row. The table makes **no** assumptions about the meaning of the other labels.

An application is assigned a result using a row, checking its function and its argument at the two input marks. A wildcard requires no check. D absorbs arbitrary arguments and entails every other mark. An abstraction can receive a mark other than D if its body proves the prescribed output for **all** rows and index instances with that source. In each obligation the bound variable receives the argument mark, or no assumption for a wildcard. A variable may use its assumption.

Substitution preserves these judgments. The application rule for a lambda redex picks one of the very obligations discharged at introduction, so contraction preserves the result. An absorbing function of mark D cannot be a lambda in the first place. The application rules propagate preservation up the spine. Thus any closed term deriving D keeps this mark forever and can never reach a lambda.

The universal check matches indices by solving n+p = m+q over the naturals. For example if p > q the solutions are exactly m = n+(p−q). The substitution has to propagate through the entire environment. With one side constant there is either a single choice, a free parameter, or no obligation. Application uses sufficient uniform witnesses. The search can split a parameter into zero and successor and check both. An incomplete witness search can miss a proof.

One [library](../results/arrows.txt) of 13 tables suffices for 14 goals. For instance the same six-row table works for two different inputs `01000101101010000001011101000011100111000110` and `01000101101010000001011101001011100011000110`. Each table is tried independently of the input that suggested it. The generator borrows the counter and indexed mark searches of David Beteta's [Limb](https://github.com/bVidDa/Limb/tree/d684526ef4251484065b0332c2cf70b672a81344/crates/limb-prove/src). [mine_arrows.py](../mine_arrows.py) modifies a temporary source archive to suppress the bottom introduction at lambdas and request only bottom at the root. Standard Limb tables are also candidates. The Python derivation check is the sole reason to accept a candidate for weak head. Neither the generator nor the hints are needed during proof replay.

## One number per variable

A second test, adapted from [MaxDrop](https://github.com/bVidDa/Limb/blob/d684526ef4251484065b0332c2cf70b672a81344/lean/Theory/Towers2.lean), assigns natural number upper bounds. Larger bounds are allowed by weakening. Fix p,q positive. For function bound a and argument bound b the application has bound

    max(0, a−p, b−q).

A zero function bound absorbs any operand. A lambda may take a **positive** bound n if its body under arbitrary argument bound m has bound at most max(0,n−p,m−q). Substitution followed by this inequality proves preservation under the root step. Monotonicity gives preservation in spine contexts, with the same absorbing case as before. Zero rules out a lambda.

[stack_grade.py](../stack_grade.py) represents each bound as the maximum of a nonnegative constant and variables with individual offsets. Abstraction requires the bound variable's offset to be at most −q, if present. Increase all remaining offsets by p. A positive constant grows by p, a zero constant needs only 1. Subtracting p in the application rule recovers the old upper bound for all inputs. The example `01000101101010000001010111000001110011011010` uses p = 1 and q = 2. In full mode the check may first descend into a lambda or select a necessary argument of a rigid head. This descent is forbidden in weak-head mode.

## A cycle with no repeated head state required

The program `01000110100001100001110010111000001110000010` has a period-two cycle beginning at round three of complete beta developments. A round contracts every original redex, developing its parts first. A new redex created at an application that was originally not a redex must wait until the next round.

By the triangle property of parallel beta reduction, if t reduces in one parallel step to u, then u reduces in a parallel step to the complete development t*. This follows by induction on the parallel step, using substitution compatibility in the contracting application case. It also gives monotonicity of the star operation for parallel steps by applying the triangle twice. Iterating along any finite reduction to a lambda shows that some complete development is a reduct of that lambda. It would still be a lambda. All terms in the checked prefix and cycle are applications, so the cycle excludes even a weak-head result. A cycle found just inside an argument would prove no such thing.

## Exact recurrence with projections

For `01000110100001100001110000101111001100010110`, the [Limb pattern prover](https://github.com/bVidDa/Limb/blob/d684526ef4251484065b0332c2cf70b672a81344/lean/Theory/Patterns.lean) produces a full divergence certificate. The [head checker](../head_path.py) accepts only a restricted trace. The 2,501 auxiliary rows build exact beta reductions from identity on variables, congruence, transitivity and root contraction. There are no holes. Check the warm-up and the loop alike using only these reductions, dropping the right child of an application, and explicit root contractions.

If a term reaches weak head in h steps, its function part takes at most h steps. An arbitrary beta reduction cannot increase finite call-by-name head cost. To see this, commute the reduction past the first head step. A contraction off the head path is copied to zero or more residuals after substitution. If the contracted redex was the head redex, that head step has been saved. Induction on h, with the lambda case immediate, bounds the cost after each residual reduction. This is also the monotonicity argument used in Limb's pattern theory. An explicit root step decreases h by exactly one. The archived 20-operation loop returns to exactly the same term and includes eight such strict steps. A finite h would satisfy h ≥ h+8.

The distinction matters even for a Limb head-pattern proof. Its initial segment is normally allowed to cross binders. We reject such a segment. The checker accepts only a subset of the upstream format.

## A small extension of the word calculus

In [note 25](25-composition.md) the letter H acts by H x →⁺ x [x], with [x] y z →⁺ x (y z). Also admit a closed P with P x →⁺ x H. It forces x with one additional operand. Similarly F x →⁺ x H x supplies two. These letters can coexist with H in a word. Their profile bounds are (0,1) and (0,2). In a finite word computation P acting on Y is simply Y acting on H. In the induction the last two exposed letters still must be H, and the earlier prefix is used only through its profile. The rest of the rank proof is unchanged. [The recognizer](../composing.py) verifies the new actions by applying to a symbolic variable. Two late weak-head goals use the mixed alphabet.

## Reproduction

    python3 -m unittest test_44
    python3 head_path.py ../Limb 01000110100001100001110000101111001100010110
    awk -F, '$1=="head" && $4=="arrows" {print $2}' results/late44.csv | python3 mine_arrows.py ../Limb > candidates.txt

The last two commands are optional searches. Use the pinned checkout and release CLI described in [note 40](40-survey44.md). Only the first command is needed for the focused regression tests. Each new result uses a sufficient test. Limits on table sizes, substitutions, developments and replay length leave the search incomplete.
