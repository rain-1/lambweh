# One copy suffices for the countdown

*Lambweh note 229 · [Recognizer](../full229.py) · [Earlier countdown](212b-external.md)*

**47-bit row 25 reaches a lambda but has no full β-normal form.** The same proof applies to filtered 49-bit rows 25 and 202. The first is a padded copy. The second applies the same obstruction to an additional operand. Use full β-normalization without η and let application associate left.

    00010001101000010110000101110001100111010001110
    λa.(λu.u u) (λx.x (λy.x (λd.y) (x y)) (λc.a))

Write K(y) for a constant abstraction returning y. Let a be any rigid head with any operands, and take u equal to a or K(a). For positive r and s put

    L(x) = λy.x K(y) (x^[r] y)
    F    = λx.x (L^[s](x)) u
    P₀   = F
    Pᵢ₊₁ = L(Pᵢ)

Brackets count iteration. The claim is that F F followed by any further operands has no full normal form. Row 25 takes r=s=1 and u=K(a). Note 212b used r=2 and u=a.

## Why an extra constant can be tolerated

For all t the head computation of Pᵢ t exposes t with pending arguments. More precisely, for positive i,

    Pᵢ t →* t Rᵢ(t) (Pᵢ₋₁^[r] t)
    R₁(t) = u
    Rᵢ(t) = Pᵢ₋₂^[r] K(t)    for i ≥ 2.

Indeed F K(t) gives t u. For positive i, expanding Pᵢ K(t) gives t (Pᵢ₋₁^[r] K(t)) by the preceding case of this cancellation, proving both statements by induction.

For positive i,j, Pᵢ Pⱼ reaches a with its last operand Pᵢ₋₁^[r] Pⱼ intact. To see this, work on Pⱼ Rᵢ(Pⱼ). At i=1 this is Pⱼ u. If u=a we expose a immediately after the prefix. If u=K(a), one of the arguments newly supplied by Pⱼ is consumed before exposing a. For i≥2 peel the outer r−1 copies of Pᵢ₋₂, each of which exposes its input with more operands. The innermost Pᵢ₋₂ K(Pⱼ) gives Pⱼ u if i=2, and Pⱼ Rᵢ₋₁(Pⱼ) otherwise. This completes the countdown.

## An infinite descent

Start at F F, which reaches Pₛ P₂ₛ u u with any previous suffix untouched. At a rigid head every operand must normalize. The countdown gives the obligation Pₛ₋₁^[r] P₂ₛ. For any positive i,j, peeling r−1 copies in Pᵢ^[r] Pⱼ exposes Pᵢ Pⱼ with trailing operands, so the same reasoning decreases i until the obligation is F^[r] Pⱼ.

Now F^[r] Pⱼ exposes Pⱼ Pⱼ₊ₛ u with more operands. The descent therefore repeats with j increased by s. In a finite normal form every selected rigid operand would have a strictly smaller normal form than its parent, by head standardization. The infinite chain contradicts finiteness. No arbitrary erased argument is used in this argument.

Run `python3 -B full229.py` for direct equation tests on small indices and the two panel scans. The recognizer opens initial lambdas, advances along the head spine and checks for F F with rigid payload or one constant around it. Its finite search uses r in {1,2} and s through three. The induction is handwritten.
