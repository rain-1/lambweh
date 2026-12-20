# Six states decide a language of nested lambdas

Two 45-bit programs return lambdas. Neither has a full β-normal form. The same six-state grammar proves both results.

```
010001010110101010000001100111000011100110110    (λx. x x x x) F
010001011001101010000001100111000011100110110    (λx. x (x x) x) F

H[y] = λz. y (z y)
F    = λx. λy. y (x H[y])
```

All substitutions avoid capture. Application associates to the left. The question here is whether normal order reaches a finite β-normal form, including under lambdas and in arguments of neutral heads.

## The exact classification

Write A₀ = F and Aᵢ₊₁ = H[Aᵢ]. A nonempty word of natural numbers denotes the left-associated application of those letters. For example, 001 denotes F F H[F]. A letter can be exponentially large as an unshared term.

**Theorem.** A word has a full normal form exactly in the following cases.

| Length | Normalizing words |
|---:|---|
| 1 | Every letter |
| 2 | (0,b) for arbitrary b, and (1,0), (1,1), (1,2), (2,0) |
| 3 | (0,0,0) and (0,1,0) |
| ≥ 4 | None |

The first program reaches 0000 in one step. The second reaches F (F F) F, then F (F F H[F]). Reducing once more and entering the lambda produces the neutral head y with argument F F H[F] H[y]. Its active word is 001. Both lie on the divergent side.

## From head reduction to a word transducer

Allow a suffix of passive letters H iterated any number of times on rigid variables. Write Pᵢ for the descending sequence i−1, …, 0, with P₀ empty. Direct symbolic reduction gives

```
H[y] x   → y (x y)
F x y    →² y (x H[y])
Aᵢ x y   →* y (x Pᵢ H[y])
```

In term equations a sequence denotes successive operands. The third law follows by stripping i layers with the first law, then applying the second.

For a word with first two letters a,b and remaining letters c₁,…,cₛ, one round produces

```
b Pₐ B(c₁) … B(cₛ)        where B(c) = (c+1) P(c).
```

Indeed Aₐ starts an accumulator at Aᵦ. Each subsequent A(c) first contributes H[A(c)] and then, as the new operator, appends P(c) to that same accumulator. The next passive letter takes the operator position. With no passive suffix, supply a fresh variable. Peeling the passive layers exposes a rigid variable with the new word as its first argument, followed within that argument by passive operands. Any additional arguments of the rigid variable are passive too.

**One round preserves normalizability, and strictly decreases normal-form size if a normal form exists.** All passive letters normalize by induction on their heights. The selected argument is therefore the only remaining obligation at the rigid head. Supplying a fresh variable at the end of the word corresponds to opening a lambda. More explicitly, the operator before supplying it reduces to a lambda by the two displayed laws. Opening it replaces its parameter by a fresh name. The selected argument's normal form is a proper subtree of the old normal form. This gives a well-founded measure even when the unreduced word grows.

Here are the base cases needed for the converse. Applying a passive letter of height j to an operand U produces its rigid base applied to U followed *inside that argument* by the descending list of passive heights j−1 through zero. Any later operands stay outside. Thus all-passive words normalize. For two leading heights j,k with j positive, the nested word now starts with k,j−1. The sum of the leading heights drops. A rigid head has only separate passive arguments, and a single passive letter normalizes by opening its outer lambda with a fresh variable and using the same peeling law.

A singleton Aᵢ with any passive suffix also normalizes. Supply fresh variables for missing arguments, which suffices since a term normalizes if its application to a fresh variable normalizes. Call the first two passive operands R and S. The result is S (R Pᵢ H[S]) with any remaining passive suffix. Peeling S adds only passive operands to the accumulator headed by R. At i = 0 this is all passive. Otherwise peeling R exposes Aᵢ₋₁ applied only to passive operands. The other active letters appear separately at the rigid head, all of smaller index. Induct on i.

## Discovering the grammar

[The prover](../word_grammar.py) traces a closed subterm F on two distinct arbitrary arguments. It extracts a candidate context H from the resulting operands and tests its action on another arbitrary argument. It can handle multiple appended powers of H and multiple copies of the previous letter per peeling step. The search infers both lists before constructing the word machine. Matching repeated holes checks the binders crossed by each occurrence.

Collapse indices at or above three into one letter ★. P★ can now be any number of stars followed by 2,1,0. A safe language must contain only words of length at least two and must accept **every** possible output of a round. Start with all words. Intersect the current language with this requirement and minimize the deterministic automaton after each pass.

The finite construction runs two machines in parallel. One reads the input. The other stores the first letter until it reads b, then feeds b and Pₐ to the old automaton. Each subsequent letter emits its block. A star loop computes a finite set of possible output states by reachability. Keep a word only if its old state accepts and every output state accepts. This computes a universal inverse image of a regular language.

After seven strict refinements the following table is stable. Start at 0. Only state 5 accepts.

| State | 0 | 1 | 2 | ★ |
|---:|---:|---:|---:|---:|
| 0 | 1 | 2 | 3 | 4 |
| 1 | 3 | 3 | 4 | 4 |
| 2 | 4 | 4 | 4 | 5 |
| 3 | 4 | 5 | 5 | 5 |
| 4 | 5 | 5 | 5 | 5 |
| 5 | 5 | 5 | 5 | 5 |

This is a right-linear grammar. A transition from i to j on a contributes the production Qᵢ → a Qⱼ, and Q₅ can also produce the empty word. Replay checks the initial word and closure directly by finite product reachability. No minimization or iteration to a fixed point is needed to verify the result.

Every accepted word now forces an infinite descent in the size of a hypothetical normal form. Reading the table leaves precisely the exceptions in the theorem. To verify the converse, (0,b) goes to (b), 000 goes to 01, and the longest remaining chain is

```
12 → 20 → 010 → 11 → 10 → 00 → 0 .
```

All remaining exceptions occur on these paths. Thus the abstract overestimate is exact for this particular language. The positive rule `word_halt` checks up to six exact rounds to a singleton for this single-copy, offset-one transducer. It only permits head β-contractions on the way into the grammar. Choosing a single argument of a neutral head would leave other normalization obligations unchecked.

**Six states are necessary** for the exact deterministic language over these four symbols. All six states are reachable. States 0 and 1 have shortest accepting suffixes of lengths three and two. State 5 accepts the empty suffix. Among states 2, 3 and 4 the one-letter accepting sets are respectively {★}, {1,2,★} and the whole alphabet. Hence the six right languages are pairwise distinct. Even the distinction between 2 and 3 matters, since 12 normalizes and 13 does not.

## Reproduction and limits

```sh
python3 -m unittest test_grammars.Grammars.test_word_synthesis test_grammars.Grammars.test_word_instances
python3 grammar_frontier.py
```

The tests also compare the concrete word recurrence with the grammar for indices 0 through 5 and lengths through five. The proof of the unbounded theorem uses closure and the exception paths. Other inferred transducers may exceed the finite search budget or admit no useful invariant at the tried caps. The implementation bounds the prefix search and parses up to 16 layers per letter. The classification theorem itself has no height bound. See [the ledger](../results/grammars/proofs.json) and [the other two grammars](96-grammar-frontier.md).
