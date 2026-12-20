# 8 · Normal forms as templates with holes

[Guide](README.md) · [Exact implementation](../../neutral.py) · [Numerical cross-check](../../sample_size.py) · [Original theorem and experiments](../10-bblambda.md)

**Question.** Can we prove a full normal form exists and count all its bits even when writing it would dwarf the input? The useful regularity is in what a function does to any neutral argument of the same shape.

A neutral is a rigid variable with zero or more already normal arguments. Its operator will never turn into a lambda. A neutral can therefore be passed around without inspecting its interior. In contrast, a suspended lambda must retain its body because a later operand could activate it.

## What to remember

Give each neutral a profile (b,r). Here b is its BLC bit length and r counts occurrences referring outside that neutral. A new surrounding binder raises the de Bruijn index of each such occurrence by one, adding r bits. Internal bound occurrences do not move. For instance u (λx.x) has size eight at index zero for u, then nine one level deeper.

An abstract value is a shape and a row per neutral hole. The neutral shape has width one. A closure shape consists of a body plus a sorted list of free-variable indices and captured shapes. Its width is the sum of their widths. Separate slots remain independent even if a particular input uses the same neutral twice.

For input profiles (bᵢ,rᵢ), an output row represents

    B = c + Σ (mᵢ bᵢ + hᵢ rᵢ)
    R =     Σ  mᵢ rᵢ.

Here m counts copies and h sums the intervening binder depths of those copies. The constant c accounts for introduced syntax. Ordinary size alone cannot recover h.

## Compile the two operations

Intern shapes and memoize completed rules by shape IDs. Construct each new rule with formal basis rows, one identity row for each input hole. A later call instantiates those rows with its actual input coefficients.

**Evaluating syntax.** A variable selects its environment entry. A lambda captures only its free entries and concatenates their rows. An application evaluates the operator and operand to abstract values, requests the application rule for their shapes and composes its result with the concatenated inputs.

**Applying a closure.** Reconstruct captured entries by splitting the formal rows according to widths. Move captured indices up one and bind index zero to the argument shape and its rows. Visit the body. The result can itself be another closure.

**Applying a neutral.** Read back the operand. The output remains neutral. Add the operator row, the operand's readback row and two bits for application.

**Reading back.** A neutral already has a normal form. For a closure, introduce a fresh neutral hole ★ at index zero. Visit the body, read back its result, and close the binder. For the resulting single row use

    c′ = 2 + c + 2m★ + h★
    m′ᵢ = mᵢ
    h′ᵢ = hᵢ + mᵢ     for each old hole.

The fresh variable starts at two bits. Its internal shifts contribute h★. Remove that slot because it is now bound. Each old copy passes under one more binder.

## Composition is the critical arithmetic

Suppose outer hole i is filled with an inner row with constant cᵢ and coefficients mᵢⱼ,hᵢⱼ. Then

    c′   = c + Σᵢ mᵢ cᵢ
    m′ⱼ = Σᵢ mᵢ mᵢⱼ
    h′ⱼ = Σᵢ (mᵢ hᵢⱼ + hᵢ mᵢⱼ).

The two terms in the final line add the depths traveled inside and outside the inserted expression. All coefficients are nonnegative. Evaluating a closed root leaves only a constant.

Induct on completed shape calls. Every branch depends on syntax and shapes alone. Each closure application witnesses capture-avoiding substitution, neutral application preserves a rigid head, and readback proves the body normal under a fresh binder. Thus a completed root derivation gives a real reduction to normal form. The coefficient arithmetic counts its unshared tree. Evaluating an operand early can get stuck on an erased diverger, so failure says nothing about normalizability.

## What constitutes evidence?

`calculate` defaults to 4,000 shapes. Width above 120 before introducing a fresh slot or an oversized integer row during composition can interrupt the calculation. The survey closes a full goal under an extra lambda and uses bounded arithmetic for its normalization recipe. For an exact bit length of the original closed input call `calculate` directly with integer arithmetic.

```python
import blc, neutral

t = blc.parse("0000110")  # λx.λy.x
bits, shapes, rules, width = neutral.calculate(t)
assert bits == 7
assert neutral.calculate(((0,), (0,)))[0] == 4  # I I
```

The small first example already needs a shift. In [pilot case 251](../10-bblambda.md) outward-rounded arithmetic established that the size integer has 535,167,167 decimal digits. A separate modular run checked trailing digits. An interval proving a digit count is different evidence from an exact integer. The central benefit here is that the **existence proof** can finish without expanding either one.

For two later examples see [chapter 17](17-closure.md). Its fixed iterates count shifts of unapplied copies, and its swap calculation composes reusable summaries of two neutral payloads.
