# 2 · Guarded weight

[Guide](README.md) · [Implementation](../../weight.py) · [Original five divergers](../01-five-divergers.md)

**Question.** Can we exclude a weak-head lambda by inspecting one finite term? This test needs neither repeated machine states nor guessed semantic tables. It contributed 553 sole-family wins in the [independent matrix](../87-reach.md). That complementarity is the reason to keep it even alongside much larger flow searches.

## The two tests

Set a variable's weight to zero. A lambda adds one to the body's weight. An application removes one from the larger child weight, flooring at zero.

    w(x)   = 0
    w(λx.B) = 1 + w(B)
    w(M N) = max(0, w(M) − 1, w(N) − 1)

Check **every occurrence** of every bound variable. From the root of its own binder's body to the occurrence, there must be strictly more application nodes than intervening lambdas. The binder itself is excluded. We call such an occurrence guarded.

A successful proof requires both global guardedness and root weight zero. I I for I = λx.x has weight zero and halts in one step. Both variable occurrences fail guardedness.

## One traversal

Carry a signed path value p, initially zero, and an environment of saved path values in nearest-binder order.

    visit(variable i, p, env)
        require p < env[i]
        return 0
    visit(lambda B, p, env)
        return 1 + visit(B, p+1, prepend(p+1, env))
    visit(application M N, p, env)
        a = visit(M, p−1, env)
        b = visit(N, p−1, env)
        return max(0, a−1, b−1)

The difference between p and the saved value measures lambdas minus applications since entering this binder. Both child calls are mandatory even if the weight of the larger one is already known. There is one visit per occurrence. Building tuple environments can add copying cost.

## Why zero persists

Consider (λx.B) A. Its weight is max(w(B), w(A)−1). Expand the max expression for B. There is one contribution for each leaf and another for every application floor. Moving upward adds one at each lambda and subtracts one at each application. After substitution the floors outside inserted copies stay the same. Each inserted root contributes at most w(A)−1 by the strict path inequality. Hence the contractum's weight is bounded by the redex weight.

Under head reduction any trailing applications preserve this inequality. The operand is closed, so its internal binding paths are unchanged. Paths to every surviving variable keep the same segment below their own binder. Guardedness therefore persists. A closed term of weight zero cannot be a lambda, and closure rules out a free head. It must take another head step. Induction excludes every finite return.

## Worked case and replay

In D = λx.x x both uses cross one application. Its body weighs zero and the lambda weighs one. In D D the root removes that final unit. The same calculation works for λx.x x x even as the operational argument stack grows indefinitely.

`weight.prove` checks the original syntax and up to eight successive closed head reducts by default. The trace stops on an exposed lambda or an oversized term. A success names the prefix length and encodes the target. Reproduce the contractions and rerun the two tests there. A failed guard, positive weight or exhausted prefix leaves other proof methods available.

```python
import blc, weight

I, D = (0,), ((0, 0),)
assert weight.weight((I, I)) is None
assert weight.weight((D, D)) == 0
p = weight.prove(blc.encode((I, (D, D))))
assert p["steps"] == 1 and p["target"] == blc.encode((D, D))
```

An independent preprocessing pass can expose still more proofs. Keep its contribution separate when comparing the root test with another invariant.
