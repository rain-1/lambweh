# Constant resets turn application into arithmetic

*Lambweh note 234 · [Recognizer and size calculator](../full234.py) · [47-bit panel](../results/round219/remaining47_232.csv)*

**Rows 162, 167 and 262 normalize.** The same arithmetic evaluates both operators even though their output sizes differ by hundreds of millions of binary orders of magnitude. Use full β-normalization without η and count unshared BLC bits.

| Row | BLC | Parameters (i,j) | Opening | Floor of log₂ output bits |
|---|---|---|---|---:|
| 162 | `01000101101010000001110010101110001110100111010` | (1,1) | F F F | 181,512,396 |
| 167 | `01000101101010000001110011100101011100011101010` | (2,0) | F F F | 402,653,108 |
| 262 | `01000110011010000001110011100101011100011101010` | (2,0) | F (F F) | 1,513 |

Each opening takes one contraction. The same results with two extra bits cover filtered 49-bit rows 166, 171 and 275. Even the largest answer here falls below a tower of six twos and hence below [the 47-bit benchmark](206-benchmark49.md).

## The algebra

Use fresh binders and let bracketed powers count iteration by application. For integers i ≥ 1 and j ≥ 0 take

    K(x) = λw.x
    F    = λx y. x^[i] (x K(x) y (x^[j] y))
    d    = i + 1 + j
    A₀   = F
    Aₙ₊₁ = F Aₙ

The key is an **exact reset**. F K(u) reduces to K(u) under its binder because the outermost copy of K(u) discards everything below it. The restriction i ≥ 1 matters.

For every term y we have

    Aₙ y →* F^[d^n] y.

At zero this is syntax. Given the claim at n, put x = Aₙ in the body of F. Then x K(x) reduces to K(x) by the claim and repeated resets. Applying this to y gives x. Thus the whole body reduces to

    x^[i] (x (x^[j] y)) = x^[d] y.

Apply the induction hypothesis d times. All these reductions are valid under a fresh binder, giving Aₙ₊₁ →* λy.F^[d^(n+1)] y. No η-expansion is involved.

Consequently any application tree over this particular F can be priced by replacing every leaf by zero and application by

    (a,b) ↦ b + d^a.

Indeed Aₐ Aᵦ reduces to that indexed A. The openings above have indices 3, 3 and 2, yielding 27, 27 and 9 iterations on a fresh variable. Each application tree uses just one of the operators.

## Why this always normalizes

Let Tₖ = F^[k] z for a fresh rigid z. A context Cₖ(v) gives the normal form of Tₖ v whenever v is normal. Its head is z and all holes are passive (never operators) at depth zero, even when there are other binders in the context. Start with C₀(v) = z v. For k positive the normal form of Tₖ itself is λv.Cₖ(v), obtained by reducing the body under its actual lambda. For zero use z directly.

Inductively let U be the normal form of Tₖ and set

    Cₖ₊₁(v) = Cₖ^[i] ( Cₖ(K(U)) v (Cₖ^[j](v)) ).

This is exactly the defining body, using the previous context on each call. Cₖ(K(U)) is neutral, so both new applications are normal. All occurrences of v are in argument positions outside binders. Substitution of any normal v therefore works uniformly. This proves the claimed invariant and totality for every application tree.

## Pricing the holes

For Cₖ record the triple (s,a,b) of bit cost, free occurrences of z and holes. Charge two bits at depth zero for both z and a hole. Each extra binder adds one bit per external occurrence it covers. The seed is (6,1,1). These rules evaluate the context recurrence exactly.

* Plugging a triple (t,c,e) into Cₖ gives (s+b(t−2), a+bc, be).
* Application adds triples componentwise and charges two more bits.
* A fresh hole costs (2,0,1). The constant K(U) costs (5,1,0) at zero and (s+2a+4,a,0) otherwise. Its two new binders cover z, and the hole becomes bound at index zero.

For a positive iteration count k, the final term λz.λv.Cₖ(v) costs s+a+4 bits. In particular b starts at one and becomes b^i(1+b^j) at each step. For (2,0) it equals 2^(2^k−1). For (1,1) it follows the slower sequence 1, 2, 6, 42, 1806, … . The arithmetic on application trees forgets the split between i and j, but readback remembers it.

## Reproduction

Run `python3 -B full234.py`. The checker compares small instances with direct β-normalization. It computes the three intervals twice using integers with directed rounding, retaining 80 significant bits at each arithmetic step. To ensure monotonicity it stores s−2 in place of s, so plugging uses only addition and multiplication. Each application then adds four. Aligning the smaller operand in addition uses floor for the lower run and ceiling for the upper. Rounding after addition and multiplication does likewise. Both endpoints yield the same integer logarithm for each answer.

The recognizer uses bounded head reduction and binder opening, then recognizes a homogeneous application tree with i+j at most five. It counts only the unpadded cores for the displayed comparisons. Proofs of the general formulas are handwritten. Unmatched terms receive no verdict.
