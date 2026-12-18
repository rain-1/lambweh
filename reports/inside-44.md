# What lives inside 44 bits?

*A short guide to the last open full-normalization question in the Lambweh 44-bit census, through [note 72](72-six-pairs.md).*

[Note 73](73-holdout44.md) collects the proofs, saved terms, code and search logs, and derives two further tests from the experiments on goblin.

    01000110100001100110000111000000111100111010

After 16 steps the evaluator has a function. It could stop there if we
only wanted weak head normal form. Our question is whether reduction
can finish everywhere inside that function.

Here is the whole program, with names for the repeated pieces. Read
adjacent terms as ordinary application.

    (λx.x x) F

    F = λx.x (x (λy.x (λz w.y (z w))))

The first step gives F F. Look at the three uses of x inside F.
Two are out in front. The third waits inside a function, where it
receives a version of y that has acquired two extra arguments. What
happens to those extra arguments turns out to matter a great deal.

## A swap and a surprise

Swap z and w in the innermost application. Both versions take 16 steps
to produce a function. Now keep going under the lambdas until a variable
is at the head. [Two independent calculations](41-head-projection.md)
give these results, counting from the original bits.

| Innermost expression | Head steps | Leading lambdas | Arguments of the head |
|---|---:|---:|---:|
| y (w z) | 117 | 7 | 3 |
| y (z w) | 1,002,616 | 129,098 | 15 |

The smaller of these two heads belongs to a program we know diverges
under full reduction. [The proof](56-turn-period.md) finds a pattern
that returns after 32,297,348 tree transitions. It can do so again
regardless of what is waiting farther down its stack. The proof depends
on the order w z.

The open program gives us this expression.

    λx₁ … x₁₂₉₀₉₈. x₁ T₁ … T₁₅

Follow each T in turn. **Fourteen of the fifteen children again expose
x₁ with fifteen arguments.** The remaining child exposes x₂ with one.
It is tempting to declare the first fourteen recursive. The difficulty
is knowing what is inside their arguments.

For a tiny example, compare λx.x ((λu.u) x) and λx.x Ω, where
Ω = (λu.u u) (λu.u u). Both expose x with one argument. The first
finishes as λx.x x. The second keeps reproducing Ω inside that argument.
Even a perfect prediction of the next head can leave the decisive
question untouched.

## A clock with a telltale extra child

On one branch of the open program, record the number of arguments at
each head, the work needed to get there, and which child we followed.
In [134 consecutive blocks](60-return-traces.md) the last **1,474,511
observations** of each block agreed exactly. The differences were
concentrated in the first few observations.

The changes follow a [base-three carry pattern](61-ternary-clock.md).
Think of the way 002 becomes 010 and 022 becomes 100. A short change
at one position can require a longer change every third time, and a
longer one again every ninth time.

The [three-scale comparison](62-three-scales.md) found something
more specific. Within the changing parts of a tick, a head sometimes
acquires an extra argument at the larger scales.

    Smaller scale      x  (A z)
    Larger scales      x′ y (A′ z′)

The new y is already a variable. The calculation continues into the
last argument. In the compared portions, the change occurs exactly
three heads from the end, and the shape of the smaller child predicts
it. This rule accounts for more than 97 quintillion changes in the
checked block.

**What is the relation between A and A′?** That is the question I
would take back to the prover. If we can describe the waiting arguments
at the start of a block and prove that the next block recreates the
description with genuine progress, we may have an infinite branch.
If the transition consumes a finite resource, we may instead have
an enormous countdown. The comparison proves neither outcome.

## The experiment with eight copies

There is a second way into the problem. All the binders in the program
use their arguments. In this calculus, [if a normal form exists, every
reduction terminates](34-nonerasing.md). We can therefore select a
subterm and replace pieces by fresh variables. An infinite reduction
that survives those simplifications would also run in the original.

This led to a [187-bit test](65-eight-copies.md) containing eight
occurrences of F before sharing. Its operator and operand both normalize.
Replace **any one** of the eight occurrences by a fresh variable and
the application normalizes too. That settles all 255 ways of replacing
a nonempty subset. The intact application remains open.

The most revealing experiment was to [let the term make copies first](69-middle.md).
Then we could simplify part of the middle copy and leave its two
neighbours untouched. The checker proved that version normalizes in
333 proof states. By counting variable occurrences through the proof,
we learned something about the original program.

**If the original normalizes, ordinary normal order takes more than
2^(10^891) beta contractions.** Even with identical subtrees shared,
the height of the answer exceeds 2^2961 variable heads.

The 333 states measure one proof about the simplified term. The enormous
bound measures evaluation of the original, conditional on termination.
This is why the time our evaluator has spent tells us so little about
the verdict.

## What the prover can ask now

The [first exact reduction](63-three-questions.md) worth keeping in
view is that the original normalizes exactly when three questions
all have positive answers. The eight-copy test lies inside one of them.

Farther down that route, the prover learned to ask what a function
actually demands of an unknown input. It records the arguments supplied
to that input and tries to finish the rest of the proof without inspecting
the answers. For one operator, the entire condition on a normalizing input
q is that **q D and q D₂ both normalize**, for two fixed arguments.

[Note 71](71-tests.md) explains why both calls matter. Hidden inside
the two arguments are chains of three and four inputs. For every length
there is a closed, already normal function that fails precisely the test
of that length. A prover that merges the two calls can lose the very
distinction that decides the answer.

Applying the method gave 90 calls in a [necessary subproblem](72-six-pairs.md).
The checker proved that six pairs suffice for that subproblem.
One divergent call settles the original negatively. Twelve positive
answers would settle this part and leave the enclosing questions open.

That is where the two investigations meet. The clock tells us where
to look for a return. The call tests give us a way to ask whether the
arguments we would like to identify can actually be told apart.
