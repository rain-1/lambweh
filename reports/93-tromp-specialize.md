# The two inner normal forms and the shared call

*Lambweh note 93 · Specializing the twelve tests to β*

In ordinary application take X rigid and

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X.

Work in λI under full β-reduction without η. Write N for existence
of a β-normal form. In what follows juxtaposition is **composition**
and only angle brackets denote application.

    [u] = B⟨u⟩                   P = S [X]                       L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B                               J = J(P)
    O(t,v) = t L(t) L(t) L(v)    K_t(v) = L(t) L(O(t,v))
    α = X (C⟨P B⟩)              β = S⟨α⟩
    Z = O(P,J X) β              V = C⟨Z⟩.

**Z and V both normalize.** The smallest fixed test is
N(F⟨X⟩⟨β⟩) ⇔ N(C⟨P V⟩) by [note 87](87-tromp-nine.md). This
leaves the composition P V and its use by the outer C to understand.
The successful calculation in note 90 concerned O(P,J X)⟨β⟩.
Here β enters by composition inside Z.

## Two direct proofs

The [literal check](../tromp_binary.py) uses the C word rules of
[note 79](79-tromp-r.md) and checks the identity for the smallest
test with its side conditions. It does not treat the inner β as a
black box. No partially evaluated calls are assumed. The proof
heights use one plus the maximum of the child heights.

| Word | Distinct judgments | Height |
|---|---:|---:|
| Z | 16,674 | 1,145 |
| V | 23,543 | 1,149 |

Both are necessary subterms. These counts are for the two individual
derivations, which overlap. They do not measure reduction lengths
or normal-form sizes.

## One level of the actual β test

For arbitrary t,u we have

    N(β⟨t⟩⟨u⟩)  ⇔  N(J(α)⟨t⟨u⟨X⟩⟩⟩).

Indeed [note 81](81-tromp-transfer.md) gives the left-hand term as
K_α(J(α) t u). Put w = J(α) t u. This starts with X, so w X is
interchangeable with X given N(w). N(K_α(w)) is equivalent to N(w).
For necessity use the subterm before fusion. For sufficiency probe
K_α(w) on X to get C⟨α C⟨O(α,w) X⟩⟩. The word O(α,w) starts with
X. Its normalization follows by probing it on a fresh variable,
since L(w)⟨X⟩ = C⟨w X⟩ can be replaced by C⟨X⟩. This reduces both
questions to the fixed normalizing K_α(X) and its subterm O(α,X),
checked in [note 90](90-tromp-common.md). Probe w to finish.

## What repeats?

The [specialization checker](../tromp_twelve.py) opens the twelve
calls of [note 92](92-tromp-twelve.md) by that equivalence. Any
further β inside the arguments retains its exact two-input test.
For each pair (t,u) the proof separately retains the necessary
judgments for N(t) and N(u) before comparing the additional calls.

For each of the three first operands t of volume 4,803, each of its
three tests adds just one call beyond its own operand obligations.
The two tests with second operands of volumes 58,029 and 96,099
add **the very same call**, by structural equality. The test with
the common second operand of volume 996 adds a different call.
The two new calls for a given t have the same first operand, one of
the three singly occurring first operands from the twelve. The
additional second operand volumes are 37,779 and 39,804.

This accounts for six distinct additional calls. Each singly
occurring first operand contributes 76 more, giving 234 in all.
The two large tests in a row still have different operand obligations.
Equality of the additional calls alone does not establish equivalence
of the original tests.

Merging the 1,314 operand calls and 234 additional calls, then applying
the implication check of note 92, gives a frontier of 33. The twelve
remain the shorter specification. This expansion indicates where a
new proof rule could save work, especially if it can handle the 76
related calls as a family.

    python3 tromp_binary.py
    python3 tromp_twelve.py
    python3 -m unittest test_tromp_binary

The proof of either termination or divergence of the full smallest
test remains open. Its divergence would suffice for the original
44-bit question by [note 82](82-tromp-self.md).
