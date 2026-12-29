# The countdown that builds its own successor

Row 177, `01000101101010000110000000011100111100111110110`, reaches weak head but has **no full β-normal form**. Use compatible β-reduction without η. Write K(t) for a fresh constant abstraction returning t. All equations below may be used in the forward direction by reduction.

    H(x) y z = K(z (y (x z)))       F x = x H(x)
    B(x,y) = H(x) y                 J(x) z = K(z (x z))

Both B and J instances fix every K(t) and send every argument to a constant abstraction. Consequently B(x,y) reduces to J(x) whenever x always returns constants on a fresh variable and y fixes constants. This reduction takes place under the remaining binder of B.

    P = H(F)       Q = H(P)       Y = Q (P Q)      a = H(Y)
    W = P a        V = B(W, a (F H(W)))
    T₀ = B(P,K(V))                 Tₙ₊₁ = J(Tₙ)

The source reduces to F F F. Substitution gives

    F F F →* K(F Y)            F Y →* K(a ((P Q) W))
    F W   →* K(V)              (P Q) W →* K(W T₀).

Since a u z reduces to K(z (u (Y z))), taking z fresh forces the body W T₀ of the constant u in this opening. By confluence, normalization would require W T₀ to normalize.

The central identity is F Tₙ →* K(Tₙ₊₁). At zero, T₀ z reduces to K(z V), giving K(B(T₀,V)). At positive n, Tₙ H(Tₙ) gives K(B(Tₙ,Tₙ₋₁ H(Tₙ))). The second parameter fixes constants in both cases, since V is a B and Tₙ₋₁ H(Tₙ) reduces to some B (expand T₀ or J). Thus the identity follows.

Put d = a K(Tₙ₊₁), another B. Now W Tₙ reduces to K(Tₙ d). For each j positive, Tⱼ d reduces to K(d (Tⱼ₋₁ d)), hence to K(Tⱼ₋₁ d). At zero we get K(d V), reducing to K²(V Tₙ₊₁). Finally V Tₙ₊₁ reduces to K(Tₙ₊₁ (W Tₙ₊₁)), since a (F H(W)) fixes constants. This gives K(W Tₙ₊₁). Combining,

    W Tₙ →* Kⁿ⁺⁴(W Tₙ₊₁).

A finite normal form cannot contain arbitrarily many leading abstractions. This also settles the leading-lambda copy at 49 bits, row 180.

Run `python3 -B extra243.py` to check the opening, elementary laws and matches. The induction is handwritten. The checker recognizes this family after head reductions and opening initial abstractions.
