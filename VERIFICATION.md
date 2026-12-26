# Formal verification at 44 and 45 bits

**We have Lean 4 proofs classifying every closed binary lambda calculus (BLC) term through 45 bits except the four listed below.** One holdout has 44 bits and three have 45 bits. There are no exceptions at smaller sizes.

The question is whether a term has a **full β-normal form**. A positive answer proves that some finite sequence of β-reductions removes every redex, including those under lambdas. A negative answer rules out every such sequence. There is no η rule.

All four holdouts reach a lambda under call-by-name evaluation. Lean proves the exact number of weak-head steps for each. What remains open is whether reduction can finish inside that lambda.

| Exact size | Closed terms | Classified | Full normalization open |
|---|---:|---:|---:|
| 44 bits | 1,573,331,752 | 1,573,331,751 | 1 |
| 45 bits | 2,933,097,201 | 2,933,097,198 | 3 |

Lean proves the coverage and the exact exception sets. The population counts come from a separate [counting recurrence](formal/census/inventory.py).

## The complete holdout sets

Each pair of lines gives the original BLC string and the same term with named variables. Application associates to the left, so `z w y` means `(z w) y`. A lambda's body extends as far right as its enclosing parentheses allow.

### 44 bits

**44-A** reaches weak-head normal form in 16 steps.

```text
01000110100001100110000111000000111100111010
(λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))
```

### 45 bits

**45-A** reaches weak-head normal form in 26 steps.

```text
010001100110100001100000011110000101110101110
(λd. d (d d)) (λx. x (λy. λz. x (λw. z w y)))
```

**45-B** reaches weak-head normal form in 217 steps.

```text
010001101000010110000001111001111000111000110
(λd. d d) (λx. x (λy. λz. x (x (λw. y))) (λu. x))
```

**45-C** reaches weak-head normal form in 16 steps.

```text
010001101000011001011000000001111100111101010
(λd. d d) (λx. x (x (λy. λz. λw. x (y w)) x))
```

## Lean proofs

The classifier returns `some true` for a term with a full β-normal form, `some false` for a term with none, and `none` for an exception. The coverage theorems assume a valid closed term within the stated size bound.

| Claim | Lean file and theorem |
|---|---|
| Every answer through 44 bits is correct, and 44-A is the only exception | [All44.lean](formal/census/All44.lean#L192-L206) · `Scan.correct` and `Scan.only_exception` |
| The 44-bit term has the displayed encoding and weak-head cost | [FortyFour.lean](formal/census/FortyFour.lean#L7-L22) · `Scan.input` and `Scan.head16` |
| Every answer through 45 bits is correct | [Eight.lean](formal/census/Eight.lean#L62-L83) · `Scan.Next.Eight.sound` |
| Exactly these four terms remain through 45 bits, of which exactly three have size 45 | [Eight.lean](formal/census/Eight.lean#L85-L118) · `Scan.Next.Eight.partition`, `all` and `exact45` |
| The three 45-bit sources have the displayed weak-head costs | [Frontier.lean](formal/census/Frontier.lean#L6-L32) · `Scan.Next.panel` and `Scan.Next.heads` |

[All45.lean](formal/census/All45.lean) is an intermediate theorem with eleven exceptions at 45 bits. [Eight.lean](formal/census/Eight.lean) settles six of those by divergence and two by normalization. Its [three remaining sources](results/formal/45/eight/remaining.csv) are the current 45-bit list.

### Replaying the proofs

The soundness proofs use ordinary Lean axioms. The exhaustive coverage proofs additionally use `native_decide` for finite checks, so they trust the Lean compiler, runtime and linked code. The [44-bit](results/formal/44/axioms.txt) and [45-bit](results/formal/45/eight/axioms.txt) axiom lists record these dependencies. The proofs concern existence of normal forms. They leave the maximum normal-form sizes BBλ(44) and BBλ(45) undetermined.

Follow the [44-bit replay](formal/census/README.md#replay-the-archive), the [45-bit extension](formal/census/README.md#extending-the-replay-to-45-bits) and the [final eight checks](formal/census/README.md#checking-the-eight), in that order. The replay uses Lambweh's [BLC formalization](https://github.com/rain-1/lambweh/tree/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC) and David Beteta's [Limb](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd/lean).
