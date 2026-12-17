# An arbitrary suffix disappears, then a single letter stops it

*Lambweh note 68 · Automatic proofs for infinitely many full-normalization questions*

The 44-bit program is

    01000110100001100110000111000000111100111010

It stops at weak head in 16 steps. Its full verdict remains open.
There is a much simpler question whose **divergence would suffice**.
We can put an arbitrary normalizing computation at one place in this
question and prove normalization uniformly. Putting one A at the end
changes what the proof requires of the arbitrary computation.

## The words

Use [note 63](63-three-questions.md). Juxtaposition is composition,
angle brackets are application, [u] = B⟨u⟩, and X is a rigid variable.
All terms are nonerasing. Write N for existence of a full beta-normal
form, equivalent here to strong normalization by [note 34](34-nonerasing.md).

    B x y z = x (y z)                 (ordinary application on these two lines)
    A x y z = x (x (λw.x (y (z w))))

    C(t) = [t] B           L(t) = A [t]             P = A A [L(X)] B
    Q(t) = X L(P) L(t)     Z₀ = X                    Zₙ₊₁ = Q(Zₙ)
    Kₙ = L(P) L(Zₙ)        J(t) = L(P) L(t) B        G(t) = A A [L(t)] B²
    Δ(t) = A⟨A⟨L(Q(t))⟩⟩

The small open question is **N(G(Z₂) A)**. The preceding A's and
the final A are all in composition. No normalization of this question
alone would establish normalization of the program.

## The results

Let S be the normalizing terms. An endomorphism E here is a term
taking every input in S into S. Use open terms throughout, with fresh
binders, including when quantifying over inputs.

* For **every** U, N(G(Q(X U))) if and only if N(U).
* Every G(Zₙ) with n ≥ 1 normalizes. All Kₙ including
  K₀ normalize.
* G(Z₁) T normalizes whenever T⟨X⟩ is an endomorphism. This includes
  every finite, nonempty composition of A and B.
* For every n ≥ 2, N(G(Zₙ) A) is equivalent to N(Δ(Z₁ B)).
  Thus the same question accounts for the whole remaining sequence.
* For every n ≥ 1, N(J(Zₙ)) is equivalent to N(J(Z₁)).
  The small change J(Z₁ B) **does** normalize. We have no verdict on J(Z₁).

The next table gives finite proof sizes from the
[checker](../word_cover.cc). The uniform column allows arbitrary
inputs with stated types. A dash denotes an unrequested comparison.
The values are completed word states for particular searches.

| Question | Ordinary | Uniform |
|---|---:|---:|
| G(Z₁) | 442,419 | 276,378 via the arbitrary suffix proof |
| G(Z₁) A | 450,330 | 276,377 for the stronger Δ(X E) lemma |
| J(Z₁ B) | 158,115 | 95,282 |
| K₀ | — | 23 |
| K₀ maps endomorphisms to endomorphisms | — | 35 |
| K₀ B maps endomorphisms to endomorphisms | — | 38 |
| K₀ B⁴ is an endomorphism | — | 31 |

In particular a proof that the function K₀ B **itself** was an
endomorphism would immediately settle all the G(Zₙ) A positively.
[Note 70](70-counterexample.md) rules this out by constructing a
normal input on which the function diverges.

## How to reason about arbitrary inputs

Call a term inert if applying it to any finite list of normalizing
arguments, including the empty list, gives a normalizing term. A
neutral normal term is inert. A normalizing operator can take an
inert input. Indeed normalize the operator first. If it has a leading
binder, substitute the inert input into its normal body. Process that
body from the inside out. At each occurrence of the parameter, all
its arguments now normalize, so inertness applies. Other variable
heads require only normalization of their children. This also proves
that an inert term may stand in for a fresh variable when establishing
normalization of an open expression.

In particular **X E can replace X anywhere for purposes of N**.
On input t this composition yields X⟨E⟨t⟩⟩, which is neutral after
normalization whenever t normalizes. Further arguments are safe too.
An infinite reduction of the expression with a fresh X would lift
under the substitution in the reverse direction. Use separate names
at each replacement. A bare B power is an endomorphism, since boxing
a normalizing term preserves normalization. So is [U X] Bᵏ provided
N(U). Indeed [U X]⟨t⟩ = U X t and the rigid split gives N(U) and N(t).

The uniform proof search uses the following extra letters in place
of the rigid K and Y graph inputs. These names are local to this mode.

* K denotes an arbitrary member of S. To act on y, first prove y
  inert, then return K. Each return may denote a different member.
  The inertness test supplies arbitrary K arguments until the result
  is rigid, retaining every intervening obligation. This is sufficient
  by induction on the number supplied. In particular it does not
  assume K itself is inert.
* Y denotes an arbitrary endomorphism. On y, require N(y) and
  return K. Also allow X Y to collapse to X. Collapse X followed
  by either of the other endomorphisms above, retaining N(U) when
  appropriate.

These letters invalidate the linear shortcut even in the absence
of F. Successful proofs still require the entire finite derivation
including all emitted obligations. A cycle or budget cut gives no
verdict. To prove U preserves endomorphisms the checker simply proves
N(U⟨Y⟩⟨K⟩). There is no assumption that an unknown input is a
composition word.

## The calculation

The arbitrary suffix certificate uses U = K. For the converse,
U is a subterm. To see why so many proofs coincide, use these two
identities, with any obligations from the cut rule of note 63.

    G(Q(t))⟨X⟩       = Δ(t X)
    (G(Q(t)) T)⟨X⟩   = Δ(t (T⟨X⟩))

Indeed [L(Q(t))] prefixes L(Q(t)) to two boxes around the operand.
Fusing the boxes twice appends the operand to t. For t = X U the
first identity exposes X U X, leaving X and N(U). The second identity
with t = X uses the uniform certificate for Δ(X E). A and B each
preserve endomorphisms. For A, take x an endomorphism, y normalizing
and z,w fresh in the ordinary equation above. Then y (z w) normalizes,
and x preserves normalization at all three uses. The proof for B
uses just one such use. Since X is an endomorphism, induction gives
the claim about compositions.

In general Zₙ X collapses to X, requiring N(Kₙ₋₁) for n positive.
Acting with Kₙ on X therefore reduces the question to the same
calculation for K₀ and the preceding K. This proves the K induction
from the finite K₀ proof. It gives the G result by the first identity.
In J(Zₙ) the corresponding expression is Zₙ [X] = Q(Zₙ₋₁ X), which
collapses to Z₁ with already proved obligations.

Finally put T = A. We have A⟨X⟩ = C(X [X]) after the adjacent rigid
cut. For n ≥ 2 the new argument of Δ is

    Zₙ₋₁ C(X [X]) = Q(Zₙ₋₂ X [X]) B.

Collapse Zₙ₋₂ X as above, then X [X] to X, since [X] is an
endomorphism. This leaves Z₁ B. The same rightmost A which was
harmless at n = 1 has left a B **inside** the argument.

## How the problem occurs in the 44 bits

Start with s from [note 65](65-eight-copies.md). The expansion of
[note 69](69-middle.md) gives C(L(e) L(e L(e))) with three independent
copies of e after unsharing. Identify all rigid names for this verdict.
In the first e cut the same prefix as in that note, leaving C(X [h]).
In h = P L(P) X X L(P) L(d), replace the prefix through the second X
by X and d by X. This gives h = Z₁. In the middle e replace the
prefix X X u X by X and h by X, giving C(Z₁). Replace the last L(e)
by X. Selecting the contents of the outer context now gives

    L(C(X [Z₁])) L(C(Z₁) X).

One expansion requires J(Z₁). One expansion of J(Z₁) requires

    C(G(Z₂) G(Q(Z₁ G(Z₂)))).

Both implications are checked by comparing the sets of word obligations.
Select the prefix through the first A of the second G to obtain G(Z₂) A.
A contiguous factor can be made a subterm by reassociating composition.
All the projections are necessary by λI and lifting reductions through
substitution. No implication back to the original follows from them.

## Reproduction on goblin

    python3 word_resets.py 01000110100001100110000111000000111100111010
    python3 -m unittest test_word_resets

The [driver](../word_resets.py) rebuilds the fifth split and checks
the source, the two expansion implications and the universal lemmas.
The tests also run the ordinary proofs. The [saved output](../results/resets44.json)
records the finite calculations separately from the inductions above.
