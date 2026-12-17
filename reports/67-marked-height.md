# Counting just one name on a path

*Lambweh note 67 · A height bound for the last 44-bit case*

Consider

    01000110100001100110000111000000111100111010

If this program has a full beta-normal form, its height in variable
heads exceeds **2^581**, even with identical subtrees shared. This
improves the [previous lower bound of 2^394](62-three-scales.md).
The program still has no full verdict.

The key is to leave just one name marked. In the term of
[note 66](66-affine-counts.md), cut 22111, retain Y as a distinct
rigid variable. It is the argument in V(p)⟨Y⟩. Its first appearance
in the source is in definition 17 of the [fifth graph](../results/split44.json).
In the normal form of that cut there is a path containing exactly

    8397632663254445512340597351886902373298037302709427696837790102301162674682218936969587240700165539832660055655664570116233619423368238820707136304296684375000528367813483025

heads named Y, and no path contains more. This is an unconditional
result about a term proved normalizable. It was computed using only
integer addition and maximum for the path arithmetic.

## The extra bit needed for the calculation

For a normal form λx₁…xₖ.v T₁…Tₙ define

    h = [v is Y] + max(0, h(T₁), …, h(Tₙ)).

Retain the definitions of neutral argument and absorber from note 66.
If N is neutral, we must know both its height t and the bit ρ telling
whether **its head** is Y. Appending another argument A gives

    h(N A) = max(t, ρ + h(A)).

Knowing t alone cannot distinguish a mark at the head from a mark
buried in a different child. For each fixed ρ, the response of W to
neutral input has the form

    h(W⟨N⟩) = max(c, d + t).

In the normal body, substituting N for the first parameter creates no
new redex. At every occurrence of that parameter the calculation either
enters N or takes one of the old children, gaining ρ in the latter
case. Induction up the finite normal tree gives the displayed form.
The empty maximum is minus infinity. Nonerasure ensures there is a
term containing t. For an absorber the formula works for arbitrary
normalizing inputs, and the exposed output has a fixed head bit.

This is the affine calculation from note 66 with addition replaced by
maximum and multiplication replaced by addition. In particular, for
the composite absorber L U R, take the pairs (c,d) of L and (m,n) of
R. Query U with the exposed head bit of R to obtain (q,s). Then

    f = max(c, d + q, d + s + m)
    g = d + s + n.

Its exposed head bit comes from L. Its bare height is max(f,g) because
a fresh binder is unmarked with height zero. After any absorber consumes
an argument, the result is neutral. Its new slope for further arguments
is the exposed head bit. This is where simply changing arithmetic in
the earlier counter would have lost information.

The [implementation](../word_counts.py) uses a distinct formal marker
for each new query. A finite map represents the maximum of a constant
and expressions of the form offset plus marker. An absent entry stands
for minus infinity. There is no rounding in this mode. The
[47 results](../results/marked44.json) include zeros when a cut removes
the marked name. A separate test compares the calculation with direct
head-exposure graphs on small generated examples.

## Why this gives a path in the original term

Plain height can be lost when a rigid variable is replaced by a
lambda. We chose Y because none of the three removed factors in
notes 65 and 66 contains it. Normalize the weakened term first,
lifting those contractions when restoring the factors. Keep the
chosen occurrences of Y distinguished.

In a λI reduction, a nested chain of distinguished Y heads survives.
To check this, consider a redex (λx.M) N. A part of the chain inside
M stays there under substitution. A part inside N survives in at least
one copy because x is used. A single descending chain of Y heads cannot
run from inside M to inside N in the redex, as they are separate
subtrees. Heads above the redex remain on the path. A Y-headed
application can never contract at its own head. This argument also
applies when embedding node 27 in the rest of L₅.

Finally restore the rigid prefixes of [note 59](59-rigid-split.md).
Y becomes a variable applied to E₁ through E₄. Extra arguments do
not consume any of the existing arguments. Every distinguished head
on the chain therefore gives a head on a path in the actual normal
form. The earlier linear contractions preserve the normal form by
confluence. The path lies under E₅ and hence inside the full answer,
should it exist. A descending path in a finite tree visits strictly
smaller subtrees, so sharing identical subtrees cannot shorten it.

    python3 word_counts.py 01000110100001100110000111000000111100111010 --marked
    python3 -m unittest test_word_counts test_word_cover
