# 10 · Two finite orbits cancel an unbounded stack

[Guide](README.md) · [Discovery code](../../orbit.py) · [Family and examples](../30-probe-orbits.md) · [Head-cost lemma](../04-replacing-a-stack.md)

**Result.** An exposed closed prefix F F diverges at weak head. When the prefix was reached by opening a required body, the enclosing program lacks a full normal form. It can still return a lambda immediately.

## What to look for

A term may be building a higher-order stack with no repeating states. Ask what that stack does to **one carefully chosen operand**. Use application associated to the left, and let R, S and E stand for lists of operands, possibly empty. The prover searches for

    F x       →⁺  x B(x) R(x)
    B(x) y    →⁺  x H(y) S
    H(y)       =  y A E(y).

Here x,y are fresh markers. H is independent of x, while A and all of S are closed and fixed. Define T₀ = F and Tₘ₊₁ = B(Tₘ). Expanding the second law m times gives

    Tₘ z  →*  F (Hᵐ z) Sᵐ.

Sᵐ means m copies of the entire list. Substitute z = A and append E(Tₘ). To get H(Tₘ) back to Tₘ we would like F (Hᵐ A) Sᵐ E(y) to return y. There are two occurrences of the same unbounded counter here.

## The trick that makes the search finite

**Strengthen the goal** to all independent m,j ≥ 2.

    F (Hᵐ A) Sʲ E(y)  →*  y.

The stronger rectangle splits into two ordinary deterministic orbit searches.

1. Start with A and repeatedly form H of the previous result, reducing to weak head. Beginning at index two, store exact terms and their first indices. A repeat closes the outer orbit.
2. For every new outer state a at index ≥ 2, reduce F a S² to weak head. Store its operator. Apply S to that operator, reduce to weak head and repeat until the operator recurs.
3. Every new operator in step 2 must reduce to the **bare fresh y** when applied to E(y). A lambda or a variable with arguments would fail the test. Record reduction lengths and repeat indices.

These are ordinary reductions stable under substitution. Equal terms at two indices have identical future orbits. Thus the finite tests cover the rectangle, including its diagonal. For H(y) = y A y, A = K² I, K z = λu.z and I = λx.x, the outer orbit visits K² I, I, K I, K I, … . The stack may keep changing while its answer to the probe settles.

## Why this proves divergence

Suppose F Tₙ returns in a finite number of head contractions. Spend at least one contraction by the first law. Discard its trailing R(Tₙ) and use the expansion above.

    Tₙ Tₙ₊₁  →*  F (Hⁿ Tₙ₊₁) Sⁿ.

For n = 0 the argument already is T₁. Otherwise n+1 ≥ 2, so the diagonal test proves H(Tₙ₊₁) →* Tₙ₊₁. Apply that identity inside the argument n times. Dropping the trailing Sⁿ now leaves F Tₙ₊₁.

For a finite head computation, deleting trailing operands can only shorten the necessary prefix. The head-cost lemma also bounds the remaining head cost after internal β-reductions by the old cost. It follows that **F Tₙ₊₁ would halt strictly sooner than F Tₙ**. Starting at F F would give an infinite descent in the natural numbers. The same suffix principle rules out convergence with extra operands.

## Discovery, replay and scope

`search` admits at most free index 0 and opens it with a rigid marker. At up to ten cuts it follows the head, descending under a leading lambda only in full mode. It requires a closed operator identical to its first operand. Trace F x and then the candidate B(x) y for up to twelve contractions each, splitting the spines and checking marker dependencies. The orbit loops inspect up to 32 outer indices and 24 inner indices, allowing up to 48 head contractions per reduction. The induction dispatcher in [tactics.py](../../tactics.py) reconstructs the witness from the goal. The recorded numbers describe these deterministic checks.

```python
import blc, orbit

t = blc.parse("0000010001101000011000011100101100000001010")
assert orbit.search(t) is None
p = orbit.search(t, full=True)
assert p and p["rule"] == "orbit"
print(p)
```

Failure can mean that the desired diagonal is true while the rectangle is false. It can also mean the orbit never repeats syntactically. This proof method had five sole full-mode wins in the [specialist comparison](../87-reach.md). The transferable idea is to look for a finite sequence of **observations** when the machine itself has infinitely many configurations.
