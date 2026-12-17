# Finding the exact calls behind a normalization proof

*Lambweh note 71 · A sharp threshold and an infinite family of separating inputs*

[Note 70](70-counterexample.md) found that a tempting rule for the last
44-bit case fails with zero or one trailing B. Four B's suffice. What
happens in between? The answer is **four is the least**. We can say
exactly which calls on an input have to terminate for each of the three
smaller positive lengths. No test on any of those lists is redundant.

## The operator and the answer

Use ordinary application by juxtaposition. Write ∘ for composition,
[t] = B t, and Bᵏ for k copies in composition. X is a rigid free name.
All inputs are nonerasing lambda terms, possibly open. N means existence
of a **full** beta-normal form. In this calculus N is equivalent to
strong normalization, by [note 34](34-nonerasing.md). In particular
every subterm of a normalizing term normalizes. Call a function taking
all normalizing terms to normalizing terms an endomorphism.

    B x y z = x (y z)                  A x y z = x (x (λw.x (y (z w))))
    L(t) = A ∘ [t]                     m = L(X)
    P = A ∘ A ∘ [m] ∘ B                W₀ = L(P) ∘ m
    Wₖ = W₀ ∘ Bᵏ                       (k positive)

The three arguments discovered by the checker are

    C = [X] ∘ B
    D = m ∘ m ∘ [m ∘ m ∘ m]
    D₂ = [D] ∘ B ∘ B.

For every q, **N(Wₖ q) holds if and only if N(q) and every entry
in its row holds**.

| k | Calls required | Completed states |
|---:|---|---:|
| 1 | N(q D), N(q D₂) | 22 |
| 2 | N(q C), N(q D) | 26 |
| 3 | N(q C) | 29 |
| 4 | none | 31 |

For k greater than four, B preserves N, so the empty list still works.
For k = 0 the same method gives nine tests in 19 states, with q
itself occurring inside the arguments. The [record](../results/tests44.json)
includes the words. The negative result at zero is already in note 70.

## How to discover the list

The [checker](../word_cover.cc) runs the word calculation of
[note 63](63-three-questions.md), with the rigid simplifications of
[note 68](68-reset.md). It takes a graph, with one letter Q standing
for an arbitrary q satisfying N(q). It has no table of expected tests.

* On encountering Q applied to t, record t and replace the call by a
  placeholder for a normalizing term. Different occurrences of that
  placeholder can denote different terms. Q applied to a rigid variable
  needs no record since N(q) suffices.
* A placeholder may act only on a rigid variable, returning another
  placeholder. Both Q and placeholders disable the linear shortcut.
  Reject the whole proof if **any** recorded argument contains a
  placeholder, even deep inside a box. Q itself is allowed there.
* Keep every side condition of every rigid cut. Reject graphs containing
  dead definitions or supplied placeholders. Finish every ordinary
  branch. A failed search yields no conclusion.

Here is why the list is exact. The ordinary word rules are beta
conversions or splittings into equivalent conjunctions. At each new
cut of a call, replace that occurrence by a distinct fresh variable.
Normalization before cutting implies normalization of the cut term
and of the call. Indeed any infinite reduction of the open term would
lift through substitution, and the call is a subterm. This gives
necessity all the way down, including tests discovered after earlier
cuts. A placeholder applied to a rigid variable can be weakened again.

For sufficiency restore the cuts. The rest of the computation has been
proved for **arbitrary normalizing values** in the placeholder positions.
An application of such a value to a rigid argument is normalizing.
A recorded call needs just the stated hypothesis because its argument
contains no placeholder. If it contains Q, substitute the same q there
too. Rigid simplifications used inside an argument are reversible for N
in any context given their own side conditions, by the inert substitution
lemma of note 68. Thus the hypotheses license every replacement. Sharing
identical words is sound since these arguments work uniformly for every
assignment to the placeholders. Recording just a set of tests suffices.

The exported words use F with A = F ∘ B ∘ B, square brackets for boxes,
and concatenation for composition. For example, fusing the boxes of
m gives F[[[X]]]BB. In D the last m combines with [m ∘ m ∘ m] to give
L(X ∘ m ∘ m ∘ m). These are the raw spellings recognized by the driver.

## Why the tests look so similar

At the indicated arities they all expose a rigid head. Their conditions
on arbitrary actual arguments are surprisingly short.

    N(C a b)       ⇔ N(a (b X))
    N(D a b c)     ⇔ N(a (b (c X) X))
    N(D₂ a b c d)  ⇔ N(a (b (c (d X) X) X))

Additional arguments merely have to normalize. For fewer arguments
pad with fresh rigid variables. N(u) is equivalent to N(u X), since
a variable cannot create a redex inside the normal form of u. We can
identify rigid names throughout. The first equation follows from
C a b reducing to X (a ∘ b).

For the second, expand

    m u v w  →*  X (u (X (u (λp.X (u (v (w p))))))).

Put h = X ∘ u ∘ v ∘ w. The condition is N(u h). Indeed this
contains u and h as subterms, and the extra outer copy of u receives
a neutral argument. In particular

    N(m u v)  ⇔  N(u ∘ v).

To see this take w rigid. Then h is inert given N(u ∘ v), by
the rigid split of note 63. Conversely h contains the computation
of u ∘ v on a neutral argument, which can be weakened to a variable.
One more padding step proves m is an endomorphism.

Now put M = m ∘ m ∘ m ∘ a and f = m M. Then D a b c reduces to
m f b c. By the expansion its condition is N(f (X ∘ f ∘ b ∘ c)).
The two-input identity for m turns this into

    N(M ∘ X ∘ f ∘ b ∘ c)  ⇔  N(M) and N(f ∘ b ∘ c).

The second conjunct already contains M inside f. Apply the composition
to X to obtain N(m M (b (c X))). Use the identity again to get
N(M ∘ (b (c X))). Applying to X and removing three endomorphisms m
gives the stated condition. Finally D₂ a b reduces to D ([a] ∘ b).
Substitution into the second equation gives the third.

## A closed normal argument that singles out any one length

For n ≥ 2 define a linear test Tₙ with n inputs. Start with the
last input applied to X. Working right to left, each intermediate
input takes the accumulated value and then X. The first input takes
only the accumulated value. Put the result under a rigid X. Thus

    T₂ a b     = X (a (b X))
    T₃ a b c   = X (a (b (c X) X))
    T₄ a b c d = X (a (b (c (d X) X) X)).

We will apply C, D and D₂ only at an exposed spine in the following
argument, so the three equations above suffice. We need no assertion
about replacing the operators inside arbitrary higher-order contexts.

Write H(p) = λx y.x (λa b.x a (p (y b))). By the copier proof of
[note 64](64-hidden-call.md), H(p) H(q) has no normal form. Set

    Rₛ = λu v.u H(s v)          Mₜ = λa.H(t a)
    Sₙ = λz r₁ … rₙ₋₂ s t.z r₁ … rₙ₋₂ Rₛ Mₜ.

Each Sₙ is closed, beta-normal and satisfies the strict binder order of
note 64. The new r's occur in order before the two operands with latest
free names s and t. The two operands are exactly those of note 70.

**Sₙ Tⱼ diverges precisely when j = n.**

* At equality, Rₛ receives Mₜ X. With its second argument v either
  supplied or still bound this gives H(t X) H(s v).
* If j is larger, Mₜ receives at least two rigid or neutral arguments.
  The first produces a copier, the second fills its x with a neutral
  head. Supplying H(s v) as y is safe since y is used only on a fresh
  variable. All remaining outer heads are rigid.
* If j is smaller, Rₛ is either beyond the last input or receives only
  X as the last input's operand. The extra inputs sit under a rigid
  head, and all normalize.

Consequently S₂, S₃, S₄ isolate C, D, D₂ respectively. In particular
S₂ refutes preservation at both k = 2 and k = 3. S₃ and S₄ show
independently why neither test for W₁ can be deleted. The same argument
separates any finite selection of the Tₙ. With a rigid head collecting
the calls z Tₙ, any such selection can itself be realized as a
normalization test.

## Reproduction

    python3 word_tests.py
    python3 -m unittest test_word_tests

The [driver](../word_tests.py) extracts the five lists and checks the
three-by-three example using actual beta reductions, looking for a
normal form or a pair of copiers. The tests run the same comparison
through length nine. The infinite statement is the argument above.
The [next note](72-six-pairs.md) applies the first row to the 44-bit
question. None of these separating inputs on its own gives a verdict
on that program.
