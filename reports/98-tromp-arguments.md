# A repeated operation inside the larger argument

*Lambweh note 98 · One domain calculation for both surviving rows*

Take full β-normalization N in λI, without η. In ordinary application
B f g x = f (g x) and C x y z = x (x (λw.x (y (z w)))). X is rigid.
Use composition by juxtaposition, application in angle brackets and
[u] = B⟨u⟩. Put

    S = C C [C] B               P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B
    O(t,v) = t L(t) L(t) L(v)   K_t(v) = L(t) L(O(t,v))
    Z_t(v) = [K_t(v)] B²        o = O(P,J(P) X)
    α = X (C⟨P B⟩)             β = S⟨α⟩                    j = J(α)
    z = o β                     b(e) = X z z [e]            M = o B
    e = z S [b(z)] B X          h = b(e)                     h₀ = X z M
    g(v) = j M B [v] B          Y = S⟨P⟩                     F = Y⟨X⟩.

The two inputs to h in [note 95](95-tromp-observe.md) were specified
by extracting words from a large calculation. Both admit short formulas.
For an operator r define

    A(r) = r L(r) L(r L(r) L(X))
    D_r(u) = r [r [X [u]] B] B
    E(r) = D_r(D_r(r [X] B)).

With T = z (S⟨h⟩) and R = b(T), the parameters are **exactly**

    v₂ = A(R)                  v₃ = E(R).

The [checker](../tromp_domain.py) reconstructs these two words in
the original opaque calculus, checks equality by word identity and
requires no pending side conditions. Their volumes are 17,189 and
21,485. The following reduction removes R from the larger argument.

## The new criterion

Put R₀ = b(z (S⟨h₀⟩)). Then N(F⟨X⟩⟨β⟩) is equivalent to the
conjunction

    N(h)
    N(h₀⟨g(A(R₀))⟩)
    N(h₀⟨g(E(h₀))⟩).

The first condition has the separate four-test criterion in
[note 96](96-tromp-domain.md). It is required explicitly here since
h has been removed from the other two formulas. All three are open.

By note 95 either original application forces N(h). Assume it.
Note 96 gives h ≈ h₀, N(S⟨h⟩) and N(K_h(X)). In particular R ≈ R₀.

We claim that R⟨a⟩ ≈ h₀⟨a⟩ whenever the word a begins with X.
First N(j T) follows by probing. Indeed

    T⟨X⟩ = z⟨Z_h(J(h) X)⟩ ≈ z⟨Z_h(X)⟩ ≈ o⟨[[X]]⟩.

The first replacement uses rigidity and N(J(h)) from N(S⟨h⟩).
The second uses note 95, which also proves N(j⟨o⟨[[X]]⟩⟩).
Since j begins with X, j T a ≈ a whenever a begins with X.
Now use z⟨t⟩ ≈ M⟨j t⟩ from note 96 to obtain

    R⟨a⟩ = X⟨z⟨z⟨T a⟩⟩⟩ ≈ X⟨z⟨M⟨a⟩⟩⟩ = h₀⟨a⟩.

Apply this to R [X] B on an arbitrary first argument t. The
argument to R is X [t]. Inside D_R(u), the inner R receives
X [u] [t], and the outer R receives a word beginning with R,
itself beginning with X. Thus R [X] B ≈ h₀ [X] B and
D_R(u) ≈ D_{h₀}(u) for every u, by the list test of
[note 83](83-tromp-order.md). Iterating twice proves the criterion.
This reasoning leaves the R₀ in A(R₀) because C can supply a
different kind of argument there.

## A common test for arbitrary v

Let tᵢ(Q) be the six arguments extracted by opening h₀⟨Q⟩ and
uⱼ(Q) the four obtained by opening j⟨M⟨[Q]⟩⟩. The replay verifies
that the former are all of the form Z_r(X), the latter all K_s(X),
with rigid r,s depending on Q. The inner list before minimization
contains 25 calls and is unchanged if j is removed.

For any v put tᵢ = tᵢ(g(v)) and qᵢ = v [tᵢ]. Then

    N(h₀⟨g(v)⟩) ⇔ N(v⟨tᵢ uⱼ(qᵢ)⟩) for all six i and all four j.

Indeed the outer list asks for N(g(v)⟨tᵢ⟩), exactly
N(j⟨M⟨[v [tᵢ]]⟩⟩). Apply the inner list and expand
qᵢ⟨u⟩ = v⟨tᵢ u⟩. Substitution here is literal, including copies
inside stored arguments. This gives a common sufficient strategy
for the two remaining applications. It suffices to understand v on
these particular compositions of a Z and a K. Requiring all such
compositions would be stronger than the proved criterion.

    from tromp_domain import Unary, templates, nested
    m = Unary()
    calls, outer, inner = templates(m)
    v, arguments, side = nested(m, 3)  # or row 2

Each pair in `outer` and `inner` is a marker m.q and a word ID
for its argument in m.words. The generator `nested` performs both substitutions and
returns 24 distinct arguments in each row. Require N(v⟨a⟩) for each
returned argument a **and N(s) for every word s in side**. The latter
are the conditions cut out by rigid simplifications during construction.
N(h) remains a separate requirement.

| Row | Volume of v | Largest argument volume | Side volumes |
|---:|---:|---:|---|
| 2 | 19,421 | 82,177,314,709 | 19,690 |
| 3 | 2,118 | 9,881,227,989 | 1 and 2,387 |

These volumes count the symbolic words before sharing. They describe
the cost of writing the arguments out in full, with literal β here
and a suspended letter for Q in the earlier reconstruction. They are
neither normal-form sizes nor counts of β steps. The generator uses
shared word IDs and never writes out the repeated copies.

    python3 tromp_domain.py
    python3 -m unittest test_tromp_domain

The [constant case](97-tromp-boxes.md) is settled by finite induction.
That proof uses two fixed probes which have not been established for
either larger input. Divergence in the new criterion would settle the
44-bit term by [note 82](82-tromp-self.md). A positive verdict would
settle only the smallest fixed test for Y Y.
