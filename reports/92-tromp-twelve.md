# Twelve calls for the smallest test, three tests for the six

*Lambweh note 92 · Removing a hypothesis by opening its operands*

In ordinary application, with X rigid, set

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X                 W = F X Q.

Take full β-normalization N in λI, without η. **N(W) is equivalent
to twelve particular calls Q t u for arbitrary Q.** More generally
the conjunction of the six fixed tests of
[note 90](90-tromp-common.md) is equivalent to three of them.
The reduction even works for arbitrary Q in place of β throughout
the six contexts.

## The implication that costs no evaluation of Q

[Note 91](91-tromp-binary.md) gives a finite exact list for W while
leaving Q opaque. Write L(t) for the corresponding list of pairs
obtained by opening a word t. This L is local to this note. A pair
(a,b) means N(Q a b). By nonerasure,

    (a,b) implies every pair in L(a) and L(b).

This remains valid if Q occurs inside a or b. The [checker](../tromp_binary.py)
takes a list of judgments and subtracts every one implied by another.
**That subtraction is only a guess.** For example two judgments
implying one another would both disappear. The checker starts
afresh with the survivors and repeatedly adds consequences until
nothing changes. Every original judgment must be present.

For W, exactly 12 of 693 suffice. They all occur in the initial
list, giving the other direction. No test on this list requires
three arguments of Q as a single call. There is no assumption that
the twelve are independent.

| First operand volume | Number of first operands | Second operand volumes per first operand |
|---:|---:|---|
| 1,890 | 1 | 996 |
| 19,078 | 1 | 996 |
| 23,374 | 1 | 996 |
| 4,803 | 3 | 996, 58,029, 96,099 |

The operand of volume 996 is a single fixed normalizing word, the
same for all six first operands. It has the form S r, as do the
three first operands of volume 4,803. The checker verifies the S r
shape by exact reconstruction. Volumes count suspended applications
as single letters, without counting their saved arguments. They are
for describing the outputs. The derivation uses actual word identities.

## Generalizing the six contexts

Switch to **composition** by juxtaposition and application in angle
brackets. Let [u] = B⟨u⟩. In these formulas W is still F⟨X⟩⟨Q⟩.
Put h = X W and define

    r = h [X] B                d = h [X [r]] B
    s = h [d] B                v = h [X [s]] B

    t₁  = X
    t₃  = [X] B
    t₅  = r
    t₁₃ = [d] B
    t₁₉ = [h C [h] C [h C [h] C [X]]] B
    t₂₇ = [h [v] B] B.

Write Tᵢ for N(W⟨tᵢ⟩). Then T₁ is just N(W) by probing. The
subscripts count W as a single letter. These are precisely the
third-argument contexts from note 90 with Q in place of β. The code
gets them from that earlier calculation and substitutes W, keeping
all side conditions. Each generates 693 pairs.

* T₁ and T₅ have the identical pair set.
* T₁₃ implies T₁, and T₁₉ implies T₁₃.
* T₂₇ implies T₁.

For the whole union the checker finds 3,465 pairs and verifies a
generating subset of 36. Twelve come from each of T₃, T₁₉ and
T₂₇. Hence the conjunction of **just those three** suffices. The
converse is immediate. The missing implications in this list are
not claimed false. For example T₃ implies N(W) directly by
nonerasure, whether or not the particular closure search sees it.

For the smallest frontier in Python use

    from tromp_binary import Binary
    m = Binary()
    twelve = m.minimize(m.leaves(m.test))

For the complete replay use

    python3 tromp_binary.py
    python3 -m unittest test_tromp_binary

At Q = β this shortens the fixed part of the Y Y criterion. The
parameter checks and exceptional pair from note 90 still apply.
None of the new implications decides N(F X β) by itself.
