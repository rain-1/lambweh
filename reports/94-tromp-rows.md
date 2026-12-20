# Four tests disappear by cutting a single argument

*Lambweh note 94 · Two rows suffice for an arbitrary Q*

Work in λI with full β-reduction, including under lambdas, without η.
N means existence of a β-normal form. In ordinary application put

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X

with X a rigid free variable. For **every** Q, eight of the twelve
tests for N(F X Q) in [note 92](92-tromp-twelve.md) suffice.
More compactly the exact condition is a pair of applications
of one function.

## Reconstructing the rows

From here juxtaposition means composition, angle brackets are
application and [u] = B⟨u⟩. Define

    P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B
    O(t,v) = t L(t) L(t) L(v)    K_t(v) = L(t) L(O(t,v))
    Z_t(v) = [K_t(v)] B²         o = O(P,J(P) X)
    z = o Q                      b(e) = X z z [e]
    e = z S [b(z)] B X           h = b(e)
    k(v) = z [Z_h(v)] B²         T(v) = z⟨z⟨k(v)⟩⟩.

The lower-case o here is local to this note. Tromp's composition
combinator is B. All definitions are capture-free.

The [replay](../tromp_rows.py) takes the three singly occurring
first operands from the twelve, extracts v and checks the **entire**
formula k(v), including the common h. Write v₁, v₂, v₃ in increasing
order of the volume of k(v). This defines the two larger words by
a reproducible finite construction. To obtain them use

    from tromp_binary import Binary
    from tromp_rows import rows
    m = Binary()
    h, common, data = rows(m)
    (k1,v1,p1,row1), (k2,v2,p2,row2), (k3,v3,p3,row3) = data

Here pᵢ = Z_h(vᵢ). Word IDs are local to m. Volumes ignore the
operands of suspended applications and are only labels.

| v volume | k(v) volume | Calls from T(v) | Generators |
|---:|---:|---:|---:|
| 1, exactly X | 1,890 | 77 | 4 |
| 17,189 | 19,078 | 77 | 4 |
| 21,485 | 23,374 | 77 | 4 |

For each row, opening T(v) with Q opaque uses the exact two-input
calculus of [note 91](91-tromp-binary.md). The replay keeps the
side conditions from **both** applications of z. It verifies
generation of all 77 judgments by four of them by the closure
test of note 92. The union of the three sets of four is exactly
the previous twelve. Thus the original question is the conjunction
of the three N(T(vᵢ)).

## A one-way proof with no evaluation

If a term with some literal occurrences of V normalizes, replacing
those occurrences by a fresh variable preserves normalization.
Indeed an infinite reduction after replacement lifts by substitution
to one before replacement. In λI a normalizing term admits no such
sequence by [note 34](34-nonerasing.md). Rigid names may then be
identified since this changes no redex.

Cut the displayed parameter v in T(v). Either of the two larger
rows implies the smallest. In fact the checker does this **separately
for each of the four generators**, descending into boxes and the
stored operands of Q. In both cases the image is exactly row 1.
This last check does not require opening T again.

Therefore

    N(F⟨X⟩⟨Q⟩)   ⇔   N(T(v₂)) and N(T(v₃)).

An individual failure in the small row would force failures in both
larger rows. A proof of the small row alone would leave the other
direction open. No independence or minimality of the eight is claimed.

    python3 tromp_rows.py
    python3 -m unittest test_tromp_rows

[Note 95](95-tromp-observe.md) specializes to the actual β. It
explains the three groups of 76 in [note 93](93-tromp-specialize.md)
and gives a different test in which both remaining judgments
have the same head.
