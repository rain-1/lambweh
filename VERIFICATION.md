# Formal verification at 44 and 45 bits

**45-A and 45-B have no full β-normal forms. Two questions remain through 45 bits.** Both individual results are checked in Lean. The open cases retain their original labels **44-A and 45-C**.

| Exact size | Closed terms | Classified | Full normalization open |
|---|---:|---:|---:|
| 44 bits | 1,573,331,752 | 1,573,331,751 | 1 |
| 45 bits | 2,933,097,201 | 2,933,097,200 | 1 |

The census covers closed binary lambda calculus (BLC) terms. A term has a **full β-normal form** if some finite sequence of β-reductions removes every redex, including those under lambdas. There is no η rule. All smaller sizes are classified. The table combines the earlier coverage proof and both individual theorems. The population counts come from a separate [counting recurrence](formal/census/inventory.py).

## Why 45-A diverges

```text
010001100110100001100000011110000101110101110
(λd. d (d d)) (λx. x (λy. λz. x (λw. z w y)))
```

45-A reaches weak head in **26 steps**. Under the lambdas we can follow calls whose arguments grow. Every argument on this path is built by one of four rules. In every case there is a further call after at least one contraction. Every binder in 45-A is used, so a normal form would give a uniform bound on the length of every reduction. This contradicts the path.

[Read the argument](reports/189-reachable.md) or inspect the [Lean proof](formal/census/Reachable.lean) and [general nonerasing lemma](formal/census/Nonerase.lean). With Lean 4.37.1 on the path and the pinned `lean43` history available, check both individual decisions and their classifier extensions from the repository root.

```bash
bash formal/census/replay-reachable.sh
```

[The automatic search](reports/190-trees.md) also found a classification of all application trees of the right-hand abstraction. The larger family uses computational proofs. The Lean result here is for the displayed source.

## Why 45-B diverges

```text
010001101000010110000001111001111000111000110
(λd. d d) (λx. x (λy. λz. x (x (λw. y))) (λu. x))
```

Weak-head evaluation stops at the first exposed lambda. Continuing underneath it reveals a repeating pattern. The program reaches a term $S_1$ and, for every $r \ge 1$, one round gives

$$
S_r \longrightarrow^{*}_{\beta} \lambda u. S_{r+1}.
$$

Each round leaves one more unused lambda at the front. Those lambdas survive every further reduction. By confluence, a finite normal form would have to begin with arbitrarily many lambdas. The [Lean proof](formal/census/InfinitePrefix.lean) rules out even a head normal form, where a variable appears after finitely many leading lambdas.

[Read the derivation](reports/184-infinite-prefix.md) or [replay the proof](formal/census/replay-prefix.sh) from the repository root with Lean 4.37.1 and a full clone that includes the `lean43` branch history.

```bash
bash formal/census/replay-prefix.sh
```

## Remaining holdouts

The step counts below are Lean-checked weak-head costs. The linked research notes give mathematical reformulations on paper. Full normalization remains open for both.

Each pair of lines gives the original BLC string and the same term with named variables. Application associates to the left, so `z w y` means `(z w) y`. A lambda's body extends as far right as its enclosing parentheses allow.

### 44 bits

**44-A** reaches weak-head normal form in 16 steps. [Does a population of 86,355 letters eventually disappear?](reports/185-ternary-extinction.md)

```text
01000110100001100110000111000000111100111010
(λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))
```

### 45 bits

**45-C** reaches weak-head normal form in 16 steps. [At least five unused lambdas can be exposed.](reports/187-delayed-composition.md) Whether the process continues indefinitely is open.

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
| The earlier classifier leaves four exceptions through 45 bits, three of size 45 | [Eight.lean](formal/census/Eight.lean#L85-L118) · `Scan.Next.Eight.partition`, `all` and `exact45` |
| The three original 45-bit exceptions have the displayed weak-head costs | [Frontier.lean](formal/census/Frontier.lean#L6-L32) · `Scan.Next.panel` and `Scan.Next.heads` |
| 45-B has the displayed encoding and cannot normalize. At this stage 45-A and 45-C remained at size 45 | [InfinitePrefix.lean](formal/census/InfinitePrefix.lean) · `Scan.InfinitePrefix.result`, `sound` and `exact45` |
| 45-A has the displayed encoding and cannot normalize. Adding both decisions leaves only 45-C at size 45 | [Reachable.lean](formal/census/Reachable.lean) · `Scan.Reachable.result`, `soundBoth`, `through45` and `exact45` |

[All45.lean](formal/census/All45.lean) is an intermediate theorem with eleven exceptions at 45 bits. [Eight.lean](formal/census/Eight.lean) settles six of those by divergence and two by normalization. Its [three remaining sources](results/formal/45/eight/remaining.csv) are preserved as the input to the new step. The new decision procedure is `Scan.Reachable.both Scan.Next.Eight.classify`. Its checked extension lemmas take the previous theorems as parameters. [Note 189](reports/189-reachable.md#kernel-check-and-coverage) gives the specialization and the scope of the replay.

### Replaying the proofs

The short 45-A replay above checks both individual results and the extension lemmas independently of the native census. It does not rerun the earlier enumeration.

The soundness proofs use ordinary Lean axioms. The exhaustive coverage proofs additionally use `native_decide` for finite checks, so they trust the Lean compiler, runtime and linked code. The [44-bit](results/formal/44/axioms.txt) and [45-bit](results/formal/45/eight/axioms.txt) axiom lists record these dependencies. The proofs concern existence of normal forms. They leave the maximum normal-form sizes BBλ(44) and BBλ(45) undetermined.

Follow the [44-bit replay](formal/census/README.md#replay-the-archive), the [45-bit extension](formal/census/README.md#extending-the-replay-to-45-bits) and the [final eight checks](formal/census/README.md#checking-the-eight), in that order. The replay uses Lambweh's [BLC formalization](https://github.com/rain-1/lambweh/tree/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC) and David Beteta's [Limb](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd/lean).
