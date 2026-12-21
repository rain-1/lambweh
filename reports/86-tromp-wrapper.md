# A 548-letter expression that can be removed indefinitely

*Lambweh note 86 · A four-test invariant in the proof of Y U*

While solving [Y U](85-tromp-shield.md), two different applications
kept giving rise to the same operator with a different value saved
inside. One occurrence has 548 letters if a suspended partial
application counts as a single letter. The size of its saved argument
is unrestricted.

Here is an exact theorem about that operator F. For every possibly
open λI term p and every **positive** integer n,

    N(Fⁿ(p))  ⇔  G(Fⁿ(p))  ⇔  G(p)  ⇔  N((V T)⟨p⟩).

Fⁿ means iterate the construction n times. N is existence of a full
β-normal form without η. G is the conjunction of four normalization
tests below. In particular we can remove all n layers when deciding G.
The statement does not identify F(p) with p as a function.

## Reconstructing the operator

In ordinary application B f g x = f (g x) and
C x y z = x (x (λw.x (y (z w)))). X is rigid. **In the following
formulas juxtaposition means composition**, [u] = B⟨u⟩ and only angle
brackets denote application. Parentheses group words and name the
arguments of mathematical constructions.

    L(t) = C [t]                 m = L(X)
    D = m m [m m m]              T = [D] B²
    P = C C [C] B [X]            V = P L(P)
    O(t,v) = t L(t) L(t) L(v)
    J(t) = t L(t L(t) L(t L(t))) B
    g(t) = X [t t [t]] B

    a = g(P B)                   u = g(P (T⟨p⟩))
    b = a L(u) L(O(u,J(u)))      c = a L(b) B²
    w = a L(a L(a) L(c)) B²

    F(p) = [L(a) L(O(a,w))] B².

For the four tests of [note 84](84-tromp-relay.md) put

    r = u L(u) L(X)              h = X (T⟨p⟩⟨r⟩)
    E(p) = [L(h) L(O(h,X))] B².

Write G(p) for N(p⟨v⟩) for all v in the list X, D, T, E(p).
The last test builds its own argument out of the term being tested.
This is why a statement just about normalizing inputs would be
insufficient.

## Proof by leaving p unknown

Use one opaque letter Q. The [symbolic calculation](../tromp_wrapper.py)
is forbidden to compute Q applied to anything. When it encounters a
bare requirement N(Q), this is exactly N(Q⟨X⟩) by rigid probing.
Expand each starting application by one step, then expand every word
goal recursively down to the next application pairs. Retain the
side conditions of [note 85](85-tromp-shield.md). Use the suspended
representation of T for applications being tracked and the equivalent
literal [D] B² in the third test.

The table reports the complete sets of pairs reached. Each row also
requires at most N(Q) from the opaque letter itself. Let f = F(Q)
and let G₃ be the first three tests of G.

| Starting application | Remaining pairs | Distinct nodes including start |
|---|---|---:|
| (V T)⟨Q⟩ | G(Q) | 55 |
| f⟨X⟩ | G(Q) | 210 |
| f⟨D⟩ | G(Q) | 210 |
| f⟨T⟩ | G(Q) | 211 |
| f⟨E(f)⟩ | G(Q) and G₃(f) | 250 |

Every expansion compares N to a conjunction of equivalent requirements.
The only special treatment of Q is to stop on the bare letter.
No test inspects its contents. Thus the table holds under arbitrary
substitution for Q with bound variables renamed to avoid capture.
The first row proves the last equivalence in the theorem.
The next three rows give G₃(f) ⇔ G(Q). In particular the second
row alone gives N(f) ⇔ G(Q). Substitution into the last row gives
G(f) ⇔ G(Q), proving the claim by induction. There is no circular
assumption of the fourth test on f.

In fact each of the four individual tests **on F(p)** is equivalent
to G(p). This licenses a simple automatic rule. On any exact match
for one of the four, replace the goal by the four tests on p.
A solver may miss matches without affecting soundness.

## Measurements on the actual calls

Open the two calls of note 84 with its original rules, stopping at
the next application pairs. Excluding the starting operator's own
group, the first has **16 of 17** groups of the form G(F(p)), and the
second has **16 of 20**. These counts come from structural equality
after rebuilding F on the saved arguments. Length alone is never a
test for identity.

Applying the new rule to the direct proof in note 85 uses it 2,868
times. The shared proof goes from 187,338 judgments at height 8,926
to **165,111 at height 7,278**. These numbers exclude the fixed
symbolic proof of the rule. They describe the resulting proof graph,
without claiming that the search runs faster or that a shortest proof
has been found.

    python3 tromp_wrapper.py
    python3 -m unittest test_tromp_shield
