# The last holdout and a descending chain of normal forms

*Lambweh note 13 · 16 December 2026 · BBλ(42)*

All terms here lack a full beta-normal form. The most interesting one is **#356**, the last of the [pilot](10-bblambda.md) to yield a proof. It returns a lambda in four weak-head steps. The rest of the note records proofs for other families in the exact-length scan. IDs refer to column A of the [public sheet](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit#gid=1544675322). We use independent local names for each argument. K t is λu.t with u fresh. All reductions are beta reductions, including those inside lambdas.

## #356 · A function that passes its obligation to its successor

    010001101000011000000111100111001111000110

After one step the input is F F where

    F x → x T(x)
    T(x) y z →* x (y (x (K z))).

Here T(x) is the literal two-binder template on the right. In particular F (K x) reduces to x. For a term t with a full normal form write |t| for its **node count**. A rigid application requires all its arguments to normalize. Each contributes a proper subtree. A term under an unapplied lambda must also normalize and is strictly smaller. Confluence allows finite preliminary reductions. Fresh names never capture parameters.

Call X admissible if for every a and every list b₁,…,bₘ, possibly empty, normalization of X a b₁ … bₘ entails normalization of F a and all bᵢ, each with strictly smaller node count. These conditions concern even arguments that are themselves functions. We do not assume that an arbitrary application preserves normalizability.

### Getting started

Set H = T(F) and take a fresh rigid z. We have

    H y v →* F (y v)
    H (K u) →* K (F u)
    X = T(H) z
    X u v →* F (z (K (F u)) v).

The last term has rigid head z and includes K (F u) and v as arguments. More trailing arguments remain in place. With no v, read the body under the lambda with a fresh v. Thus X is admissible. And

    F F → F H → H T(H) →* λz.F (T(H) z).

A finite answer would therefore require F X to normalize.

### The closure lemma

Suppose X is admissible. Take an arbitrary parameter b and form

    D = T(X)        Q = T(D)        W = X (K b)        Y = Q W.

**Claim.** Y is admissible too. To see this, expose its first two arguments.

    Y a →* D (W (D (K a)))
    Y a c →* X (W (D (K a)) (X (K c))).

Keep any additional arguments in place. If c was absent, work under the exposed lambda with a fresh c. Apply admissibility of X. It preserves every additional argument and requires a smaller normal form for

    F (W p q)       with p = D (K a) and q = X (K c).

This reduct has the form W p q (T(W p q)). Since W = X (K b), admissibility of X requires smaller normal forms for both p and q. But

    p →* λv.X a        and        q = X (K c).

The first requires F a by admissibility, and the second requires F (K c), which reduces to c. All relevant inequalities are strict. This proves the claim.

### Descent

For any admissible X, normalization of F X requires a strictly smaller normal form for F D. Indeed F X reduces to X D. Now

    F D → D Q →* λb.X (Q (X (K b))).

Read the body with a fresh b. Admissibility requires a smaller normal form for F Y, with precisely the Y in the closure lemma. Therefore

    |F X| > |F D| > |F Y|.

The lemma lets us repeat this indefinitely. Natural numbers admit no such chain. This proves non-normalization. The fresh b can differ at every stage. Counting nodes avoids any issue with changes of de Bruijn indices.

The reusable idea is to quantify over **every suffix of arguments**. The inductive proof needs to inspect W with three extra arguments, even though the initial application of X has only one. A statement about X a alone would lose that information.

## A rigid cycle

For the ledger rule `rigid_cycle`, let F x y →* y (y (K y) (x y)), G = F F, M = G F, A = F (K F) G and L = F M. Then M reduces to F A. For any u, F u forces its next operand when given one, and F u (K v) reduces to v. Thus G (K G) reduces to G. Now

    A →* G (G (K G) F) →* G M
      →* M (M (K M) (F M)) →* M (M L)
      →* M (L (L (K L) (A L))) →* M (L (L (A L))).

The last term forces A again at smaller head cost. Here we used M →* F A both to reduce M (K M) and to expand the inner M L. Finally read F A under a fresh variable y. The result y (y (K y) (A y)) requires the divergent prefix A.

## Two placements of a rigid variable

For `left_rigid` and `right_rigid`, let v be rigid and choose J(y,u) = v y u or y v u respectively. Put

    F x → x T(x)       T(x) y → x (J(y,x y))       Xₙ = Tⁿ(F).

The right-hand placement is also discussed at sheet #32. Here is an argument that explicitly tracks necessity. For every neutral N, Xₘ N reduces to a neutral containing N as a subterm along a path through arguments of rigid heads. For m = 0 use N T(N). For the step use Xₘ (J(N,Xₘ N)), whose argument is neutral in either placement. Induction applies.

For every m,n, normalization of Xₘ Xₙ thus requires Xₙ Xₙ₊₁. At m = 0 this is a head step. At m+1, the argument J(Xₙ,Xₘ Xₙ) becomes neutral because Xₙ v does, and visibly requires Xₘ Xₙ. Apply the preceding observation, then induction on m. This case gives a strict decrease in normal-form nodes. Starting at F F, the first two transitions may give equality, and thereafter the decrease is strict at every round.

## Why adding a binder can preserve a divergence proof

Write E x → x (T(x)) with T(x) y → x (x (K y)). The ledger's seven `base` cases reach an E E prefix on a necessary path, including rigid-argument and lambda descents. The `two_wrappers` case is D D with D x → K (x E). It exposes E E beneath two lambdas.

The following variants each start at F F, with X₀ = F and Xₙ₊₁ = T(Xₙ).

| Rule | F x | T(x) y |
|---|---|---|
| base | x T(x) | x (x (K y)) |
| eta_left | λz.x T(x) z | x (x (K y)) |
| eta_right | x T(x) | λz.x (x (K y)) z |
| discard | K (x T(x)) | x (x (K y) y) |

In the first three rows Xₙ (K y) reduces to y whenever y is a syntactic lambda. For the inductive step the inner occurrence at K² y first returns K y, and the outer one returns y. A wrapper λz.y z disappears by one beta step for a lambda y. Thus Xₙ y reduces, for a lambda y, to y T(y), possibly with an outer λz.(…) z. More precisely one can follow the operator under each wrapper, simplifying internal operands by the lemma, until the defining F call. With one trailing argument u, Xₙ Xₙ₊₁ u forces Xₙ₊₁ Xₙ₊₂ u. Each round includes a genuine head step. For the base row no trailing argument is needed, proving head divergence of E E. In the other rows read the exposed wrapper under a fresh variable, or apply the same calculation directly when the prefix already has a pending argument. In particular eta_right starts F F → F X₁ → X₁ X₂, which exposes a wrapper. No assumption about arbitrary eta conversion preserving scores is needed.

For the last row the auxiliary identity becomes Xₙ (K y) y →* y. The induction step first simplifies Xₙ (K² y) (K y), then Xₙ (K y) y. Hence Xₙ y reduces to K (y T(y)). Each round of Xₙ Xₙ₊₁ inserts a literal unused binder around Xₙ₊₁ Xₙ₊₂. Finite normal-form size is again impossible.

One additional case, sheet #55, exposes a closed term under a binder. [The weight checker](../weight.py) proves head divergence of the body.

## Two swaps and a composition

The public arguments at #84 and #315 in the linked sheet suggested the following calculations. We include the necessary details so the proof does not depend on a mutable spreadsheet.

Let T(x) y → y x, I x → x. Simultaneously peeling a pair gives Tⁿ(x) Tⁿ(y) →* x y by two steps per layer.

* For #84 (`swaps`), F x y →* y y x T(y). The goal reaches F I F. Put a = Tⁿ(I), b = Tⁿ(F). Then F a b reaches F F a T(b), then a a F T(a) T(b), then F T(a) T(b). This repeats at higher n.
* For `offset_swaps`, F x y →* x y T(y) x. Read F (K F) under a fresh variable v to reach F T(v) (K F). Put a = Tⁿ(v), b = Tⁿ(K F). Then F T(a) b reaches F T(b) T(a) and next F T²(a) T(b). Both uses of the peeling identity end in (K F) v or its one-layer shift.

For #315 (`compose`), write B x y z →* x (y z) and k x y →* x. Let X₀ x → x (B x) k and Xₙ₊₁ = B (B Xₙ) k. The partial applications here may be written as their beta-reduced lambda templates. Then Xₙ₊₁ v reduces to K (Xₙ v), and X₀ (B Xₙ) to Xₙ Xₙ₊₁. Consequently for n ≥ 1,

    Xₘ Xₙ →* K^(m+n−1) (Xₙ Xₙ₊₁).

Indeed X₀ Xₙ reaches Xₙ (B Xₙ) k, and k consumes one of the n wrappers. Initially X₀ X₀ reaches X₀ X₁ k, hence X₁ X₂ k, then K (X₂ X₃). The ensuing growth in required binders proves the claim.

## Reproduction and limitations

Run `python3 frontier42.py --pilot` for #356 and `python3 frontier42.py` for all goal keys. [The recognizer](../nf_families.py) checks the source shapes and the finite path into the base family. It does not verify the universal quantifiers in these lemmas. Their hypotheses, including the precise placement of the constant functions, are essential.
