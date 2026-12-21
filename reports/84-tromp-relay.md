# Y U in two calls

*Lambweh note 84 · Saving partial applications of a four-input test*

For the last full-normalization problem at 44 bits, write X for a
rigid variable and use ordinary application in these definitions.

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              U = S X

Write N for existence of a full β-normal form in λI, with no η.
**N(Y U) is equivalent to the conjunction of two particular calls**.
Both are open. Divergence of either would settle the full program
`01000110100001100110000111000000111100111010` by [note 82](82-tromp-self.md).
A positive answer to both would prove N(Y U) and still leave work
on Y Y, R and the original program.

## A square with a removable tail

From here on juxtaposition is composition, angle brackets are
application and [u] = B⟨u⟩. Put

    S = C C [C] B             P = S [X]            L(t) = C [t]
    m = L(X)                  D = m m [m m m]      T = [D] B²
    V = P L(P)                W = V L(V T)         J = P L(V L(V)) B.

The following are equivalent.

    N(Y⟨U⟩)
    N(J⟨T⟩)
    N(W W)
    N(W V C)

The first equivalence uses N(Y⟨u⟩) ⇔ N(J u) from note 82.
Probe J U on a fresh variable and use U⟨X⟩ ≈ T from
[note 83](83-tromp-order.md).

For the second, J⟨T⟩ = P⟨C⟨W⟩⟩ because V L(V) [T] = W.
The action C⟨W⟩ = [W W [W]] B exhibits W W as a factor before
box fusion. So N(W W) is necessary. For the converse the checker
opens W W, takes its word states and application conditions as
hypotheses and completes a finite proof of N(J⟨T⟩).

The last step holds for **every** term t replacing T in W. By the
first transfer in [note 81](81-tromp-transfer.md),

    N(W P L(P) L(V t))  ⇔  N(V t) and N(W P L(P) L(X)).

Likewise probing W P L(P) C gives the same condition as probing
W P L(P) L(X). Indeed C⟨X⟩ ≈ [X] B and L(X)⟨X⟩ = C⟨X X⟩ ≈ [X] B.
Finally N(V t) is necessary already from W. This proves the claimed
equivalence and removes one entire copy of t. The concrete instance
is also checked computationally.

## Why stop a calculation at four arguments?

By [note 71](71-tests.md) and the contextual lemma of note 83, T can
be stored as a letter carrying zero to three saved arguments. On the
fourth input its output has a rigid head and the only required call is

    T p q r s     requires      N(p (q (r (s X) X) X))

in ordinary application. Record the left operator p and the computed
operand separately. Replace the result by a rigid name. This is safe
inside an arbitrary larger context provided the recorded condition
holds. The condition itself is necessary by nonerasure. In particular
the recorded test may contain **other partially applied copies** of T.

Partial evaluation also yields early exits. Continue in ordinary
application, with ∘ for composition.

* If p = u ∘ X, require N(p) and use T X in place of T p.
  The input passed to p is retained under the neutral head supplied to u.
* If q = u ∘ X, require N(p (q X X)) and replace T p q by [X] ∘ B.
  Indeed, for w = r (s X) X, the head supplied to u in q w is
  X w. This can be replaced by a fresh variable given N(w).
  The remaining requirement N(w) is equivalent to N(r (s X)),
  the two-input test of [X] ∘ B. If q itself is inert use N(p)
  as the side condition.
* If r = u ∘ X, require N(p (q (r X X) X)) and replace T p q r by X.
  The remaining condition on s is just N(s).

Here u may be absent, leaving X. These rules compare all remaining
argument lists, padding shorter calls with fresh names. Neither the
individual arguments nor any side conditions can be silently erased.

One more rule makes the second exit useful. Return to word notation.
In a place testing inertness the checker recognizes

    X [u [v X e]] B²

where e is absent or X e has itself passed this rule. The additional
requirement is N(u [v X]). To prove this, supply any normalizing t.
Before the outer rigid head the word becomes u [v X e [t]]. Probe
on a fresh X to get u⟨v X e [t] X⟩. The two rigid names enclose
e [t], which normalizes. If e is present, inertness of X e means
that e maps normalizing inputs to normalizing outputs. Apply it to
[t]⟨X⟩, which normalizes. Collapse the rigid pair, leaving exactly
the probe of u [v X]. Conversely, if the original term normalizes,
probe with rigid t. Spelling out the same cuts in the necessary
direction supplies the stated conditions, including the subterms
at each nested application of the rule.

## The four columns

The [checker](../tromp_relay.py) expands each ordinary word until
only application pairs remain. It does not expand those pairs during
this phase. The construction is deterministic up to the order in
which equal edges are visited. The rigid and box rules are those of
[note 79](79-tromp-r.md). The new frontier has a useful regularity.
For each operator p the four operands are precisely

    X        D        T        E(p).

Here is the formula the replay checks against the entire extracted set.

    A = P (T⟨p⟩)                       f = [A A [A]] B
    r = X f L(X f) L(X)                h = X (T⟨p⟩⟨r⟩)
    E(p) = [L(h) L(h L(h) L(h) L(X))] B²

Parentheses in the word lines group letters. Only angle brackets
mean application. Notice that E(p) uses the tested operator itself.

| Question | Nonempty word states before stopping | Distinct application pairs |
|---|---:|---:|
| J⟨T⟩ | 1,289 | 80, in 20 groups |
| W W | 1,030 | 60 |
| W V C | 985 | 56, in 14 groups |

Assuming the square's frontier and completed words gives the original
test in 19,708 more states. Assuming the short word's frontier and
completed words gives the square in 58. These counts describe the
particular proofs, with sharing. They do not measure β steps.

## Discovering the last two calls

The search attempts to remove each of the 56 calls. It may assume
the other remaining calls and one round of their consequences.
Proofs under assumptions are local to that attempt. On success remove
the call permanently. A budget cut merely keeps a call.

Exactly two calls remain. Both have the form **N(p⟨E(p)⟩)**.
To identify them independently of allocation order, take the two
operators in the short word's frontier whose word lengths are
**28,295** and **52,235**. This length counts C, X, every box,
every B and each suspended relay letter once, expanding shared words
at each occurrence. Saved operands inside a relay letter contribute
no additional length. No comparison of lengths is used as a proof.

A separate arena reconstructs the short word and those two actual
members of its frontier. It assumes just the two calls and derives
their necessary consequences by expansion up to the next application
pairs. With those hypotheses it proves the whole short word in
**141 additional states**. An active node cannot discharge itself.
Necessity follows because both calls were extracted from the short
word. This verification does not depend on the deletion heuristic.

    python3 tromp_relay.py
    python3 tromp_relay.py --search
    python3 -m unittest test_tromp_relay test_tromp

The first command discovers and checks the reductions. The second
also attempts the two remaining calls in independent bounded searches.
Both exhausted their budgets. No lower bound on proof difficulty or
verdict on Y U follows from a resource limit.
