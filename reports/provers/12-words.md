# 12 · Synthesizing a grammar of infinite normalization branches

[Guide](README.md) · [Implementation](../../word_grammar.py) · [Classification proof](../94-word-grammar.md) · [Saved automata](../../results/grammars/proofs.json)

**Result.** Infer a language of programs with no full β-normal form. In the example below, six states separate every diverging word from every normalizing word, at all lengths and all nesting depths. Two 45-bit holdouts land in this language.

## Read the program as a word

    F     = λx y.y (x H[y])
    H[y]  = λz.y (z y)
    A₀    = F
    Aᵢ₊₁  = H[Aᵢ]

A word denotes a left-associated application of letters Aᵢ. Thus 001 means F F H[F]. A suffix of H iterations on rigid variables is called passive. Write Pᵢ for the descending operand list i−1,…,0. It is empty at zero. Peeling H layers gives

    H[y] x   →  y (x y)
    Aᵢ x y   →* y (x Pᵢ H[y]).

Start with a,b,c,… . The first letter begins an accumulator at b with Pₐ appended. Every following c contributes H[A_c] and, once it takes the operator position, appends P_c. The next passive operand exposes a rigid head. If needed, supply a fresh variable to open the pending lambda. The active word in its required argument becomes

    a b c₁ … cₛ    ↦    b Pₐ B(c₁) … B(cₛ)
    B(c)            =    (c+1) P_c.

For example, 12 goes to 20, then to 010. The word can grow. Yet **if a finite normal form exists**, the normal form of the selected argument is a proper subtree of it. Peeling a passive operand just adds passive arguments to the inner word and leaves any further operands at the rigid head. Opening a lambda with a fresh name preserves the body. Thus continuing rounds forever would give an infinite descent in a finite tree.

## How the machine finds the alphabet

Enumerate distinct lambda subterms F, retaining closed ones. Trace F X Y with fresh distinct symbols for a shape Y (X C₁[Y] … Cₛ[Y]). Try each nontrivial C as the context H. Check that every Cⱼ is an iterate Hᵈʲ[Y], and that H[Y] X reduces to Y (X Y … Y) with r copies of Y. Each list has length 1 through 6, each offset at most 6. The general round repeats each descending letter r times and emits c+dⱼ in order before P_c.

To match a context under binders, subtract the crossed depth from free indices of a proposed filling. Reject any index that would refer to a crossed binder. All occurrences must recover the same filling. Read the spine as active letters followed by passive letters, peeling up to 16 layers per letter. Try up to 16 prefix moves including required full-normalization descents for negative proofs.

## Synthesize an invariant by removing unsafe words

Try caps 3, 2, 4, 1. With cap 3 use 0,1,2,★ where ★ means any index ≥ 3. P★ can now emit any number of stars followed by 2,1,0 in the example. **Every** possible output must be safe.

Start with a one-state deterministic automaton accepting everything. Construct the next language by keeping only old members with at least two letters whose possible successors all belong to the old language.

* Explore reachable triples of old input state, pending first letter or phase, and set of output states. Each input symbol advances the input state.
* Save a. On reading b send b then Pₐ through the old machine from its initial state. For each later c send its offset block and P_c through all current output states.
* For a capped descending block close the state set under zero or more groups of r star transitions by reachability. Then read the fixed descending tail.
* Accept a product state exactly when the old input accepts, b has arrived, and all output states accept. Partition by acceptance. Repeatedly split classes by the vector of successor classes until stable. Rebuild the minimized table in first-encounter order and repeat the construction until unchanged.

The code bounds each product at 4,096 states and tries 24 passes. In this example seven strict refinements give the following table. Start at 0 and accept only 5.

| State | 0 | 1 | 2 | ★ |
|---:|---:|---:|---:|---:|
| 0 | 1 | 2 | 3 | 4 |
| 1 | 3 | 3 | 4 | 4 |
| 2 | 4 | 4 | 4 | 5 |
| 3 | 4 | 5 | 5 | 5 |
| 4 | 5 | 5 | 5 | 5 |
| 5 | 5 | 5 | 5 | 5 |

A transition i to j on a is the production Qᵢ → a Qⱼ, with Q₅ → ε also allowed. Replay checks dimensions, laws, membership and that no reachable old accepting state violates safety. Even a smaller invariant would suffice for a term it accepts.

## What about rejected words?

For this particular transducer, every singleton normalizes with a passive suffix. Peeling passive heads reduces the leading heights until a rigid head appears. For a singleton Aᵢ supply two passive arguments, using fresh variables if needed. Peeling them exposes only passive obligations or active letters of strictly smaller index, giving induction on i. [Note 94](../94-word-grammar.md) details both inductions.

Read the complement for nonempty words. Apart from singletons, (0,b) goes to (b), 000 goes to 01, and the remaining cases lie on

    12 → 20 → 010 → 11 → 10 → 00 → 0.

This proves exactness here. Six states are necessary since 0,1,5 have shortest accepting suffix lengths 3,2,0 and the other three have distinct one-letter accepting sets. For other laws, rejection can be inconclusive. The separate positive search requires one copy and offset one, head-only entry, and at most six concrete rounds to a singleton, bounding nonsingletons at length 3 and height 64. Selecting one argument of a rigid head could discard another divergent obligation.

```python
import blc, word_grammar as words

t = blc.parse("010001010110101010000001100111000011100110110")
p = words.search(t)
assert p and words.validate(t, p) and len(p["rows"]) == 6
assert words.singleton([1, 2]) == 6
assert words.accepts(p["rows"], p["final"], [0, 0, 1])
```
