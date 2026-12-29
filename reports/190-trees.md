# Three survivors among infinitely many trees

*Lambweh note 190 · [Discovery](../reachable.py) · [Independent replay](../reachable_audit.py) · [Finite table search](../reachable_closure.py) · [Seven certificates](../results/reachable/trees.json)*

Take the 31-bit closed term

    0001100000011110000101110101110
    F = λx. x (λy z. x (λw. z w y))

Build **any nonempty finite binary application tree** with every leaf equal to $F$. **Exactly three trees have full β-normal forms.** Use ordinary β-reduction under lambdas, without η. The table gives unshared BLC output sizes and leftmost-outermost costs of the literal trees.

| Tree | Normal form in bits | Contractions |
|---|---:|---:|
| $F$ | 31 | 0 |
| $F\,F$ | 189 | 14 |
| $(F\,F)\,F$ | $\approx 2.531\times10^{95}$ | $\approx 1.373\times10^{93}$ |

The opposite parenthesization $F\,(F\,F)$ has **no** full normal form. It is the first contractum of 45-A. Even the enormous finite value in row three disappears from the list as soon as we apply it to any further tree.

This is a computer-assisted classification. [Note 189](189-reachable.md) gives a separate Lean proof for 45-A. The full family here uses two Python implementations for the negative witnesses and the [weighted evaluator](188-weighted.md) for positive costs. Run `python3 -BO reachable_audit.py` to see the exact integers. The statements below concern full normalization only.

## Why seven negative answers suffice

Write $X_1=F$, $X_2=F\,F$ and $X_3=(F\,F)\,F$. The table entry in row $i$, column $j$ describes $X_i\,X_j$.

| Operator | $X_1$ | $X_2$ | $X_3$ |
|---|---|---|---|
| $X_1$ | $X_2$ | diverges (45-A) | diverges |
| $X_2$ | $X_3$ | diverges | diverges |
| $X_3$ | diverges | diverges | diverges |

Every term in this family is nonerasing. Consequently every subtree of a normalizing tree normalizes, by the [nonerasing theorem](../formal/census/Nonerase.lean). Induct on the tree. At an application, a divergent child forces divergence. Otherwise both children are on the list by induction, and the nine entries suffice. Every surviving entry is itself on the list. This proves exhaustiveness, including the very uneven trees that might never contain a four-leaf subtree.

The [algorithm](../reachable_closure.py) **discovers** the list. Start with one pending leaf. For each pending tree try the divergence prover. On failure try the weighted normalizer. Whenever a new normalizing tree arrives, enqueue its square and both orders of pairing with every earlier survivor. There is no merging by observed sizes or behavior. The $k$th survivor adds $2k-1$ products. At closure we must have processed exactly $1+k^2$ trees. Here the queue runs dry after ten decisions. A resource limit or an unproved product leaves the classification unknown. There is no guarantee this works for an arbitrary nonerasing leaf, for instance the identity has infinitely many normalizing trees.

To encode a tree with $n$ copies compactly, use $(\lambda d.\,\text{tree of }d)\,F$, of size $33+4n$ bits. One head contraction gives the literal tree. Normalization is equivalent by confluence. This encoding accounts for one **extra** contraction on the positive side. The table of costs above omits it.

## Discovering the certificates

Here is the search rule, with no built-in names for $F$, $T$ or the other combinators of note 189. Use $b\star a=\lambda w.b\,w\,a$. Label two independent symbolic inputs $a,b$ by fresh, distinct names.

**One walk.** Decompose the expression as a head and a list of operands. Contract the head redex if there is one. Otherwise open an unapplied abstraction with a fresh name, or at a variable head descend into its last operand. A bare name stops the walk. Each of these moves costs one position. At every position inspect prefixes of the spine. For example $h\,k\,x$ is a literal subterm of $h\,k\,x\,r$.

**One successful stage.** Find a prefix $h\,k\,\vec x$ with a lambda $k$. On a separate walk from $k\,a\,b$ require the prefix

$$
 h\,(b\star a)\,\vec x .
$$

Equality here is structural up to bound variable names, with the **same** head and the **same** retained operands. The callback walk must consume a real β step. It starts with a lambda and two arguments. This is a universal test because the names are fresh. Any substitution for them preserves the witnessed contractions and subterm inclusions, even if a symbolic variable head becomes a redex. The witness chooses a legal reduction path and has no obligation to contract a new redex before descending.

**Successive stages.** The first input is the source. When a stage finds the prefix, its $k$ becomes a new kind of argument. In the next stage replace $k$ by a new formal parameter. Keep earlier parameters distinct. There are two ways to store them.

* In the explicit version $h$ is closed, and $\vec x$ is the list of previous parameters, newest first. The next input is $h\,y\,\vec x$ for a fresh parameter $y$.
* In the capture version $h$ can retain earlier parameters and names introduced by opening binders. The prefix is just $h\,k$ and the next input is $h\,y$. The same $h$ must be obtained by the callback walk, including its captured environment. Fresh rigid names do not become parameters.

In either version a terminal stage has $h$ itself equal to an earlier parameter and exactly one retained operand, another parameter or the same one. All prefixes in the proof refer to the displayed number of operands. Any additional operands remain outside the selected subterm.

## Why those finite checks force divergence

Describe an argument by its producing stage, the earlier argument descriptions in scope then, and any rigid names retained there. Also admit $s\star t$ for any two described arguments. The descriptions are finite. A stage can be entered with arbitrary described arguments, including ones different from its first witnesses.

Start at the first successful prefix. Following a nonterminal stage gives an instance of the next stage, with the freshly produced argument in the first position. A terminal stage gives a described argument applied to two described arguments. For such a call inspect the operator's description.

* If the operator came from a stage, use that stage's callback with the original captured parameters. Its new argument $b\star a$ again has a description. This enters the next stage or gives another call to a described argument.
* If the operator is $s\star t$, the contraction $(s\star t)\,a\,b\to s\,a\,t\,b$ contains $s\,a\,t$. Continue there.

There are only finitely many consecutive forward stages before the terminal call, and processing an argument as operator always spends a contraction. Therefore there are infinitely many contractions. The proof never needs all members of some larger class of normalizing terms to behave alike.

There is one important restriction on dropping context. Before the first selected prefix the source walk follows only demanded positions. A head contraction preserves existence of a normal form by confluence, a lambda requires its body, and a rigid spine requires all operands. The implementation then checks that the **entire spine**, including any trailing arguments, is nonerasing before selecting a prefix. Hence a normal form for the source would imply strong normalization there. After this point, nonerasure is preserved by reduction and descent into subterms. All actual calls come from such subterms. A discarded erasing context could invalidate this argument. The tests include an ignored divergent operand.

## What was found

For each product the row gives the three pairs of walk positions. Each pair counts moves to the prefix and then moves on its callback. These are coordinates for replay, not execution times. The fourth row uses a 53-bit source, and the last uses 57 bits.

| Product | First | Second | Terminal | Parameters |
|---|---:|---:|---:|---|
| $X_1 X_2$ | 194, 4 | 110, 7 | 84, 8 | explicit |
| $X_1 X_3$ | 141, 2 | 125, 6 | 218, 7 | explicit |
| $X_2 X_2$ | 166, 5 | 81, 8 | 99, 9 | explicit |
| $X_2 X_3$ | 148, 2 | 125, 6 | 219, 7 | explicit |
| $X_3 X_1$ | 31, 3 | 34, 2 | 125, 6 | captured |
| $X_3 X_2$ | 76, 2 | 55, 6 | 72, 7 | explicit |
| $X_3 X_3$ | 166, 2 | 125, 6 | 219, 7 | explicit |

The most instructive case was the left-associated four-copy term $X_3 X_1$. The search expecting a closed head with all earlier arguments visible on its spine missed it. Allowing an earlier argument to survive **inside** the returned operator closed the table. Removing the capture flag from this witness makes replay fail.

The [search](../reachable.py) interns de Bruijn syntax with fresh external marks. The [independent audit](../reachable_audit.py) starts from the BLC string, assigns bound variables lexical names, substitutes with a capture check and replays the positions without calling the search. For example, 45-A's first coordinate 194 includes 188 contractions and six descents or binder openings. The automated path differs from the algebraic one in note 189.

### Two checks outside the multiplication table

1. **Every parenthesization through eight copies.** [Direct search](../results/reachable/trees.csv) found 617 of the 623 divergent trees. It missed one of 132 at seven copies and five of 429 at eight. The multiplication table resolves all six immediately. There were no false positives on the three survivors. These are related tests of generalization inside one family.
2. **The archived frontier.** On the same [8,207 sources as note 188](188-weighted.md) the two implementations agreed on [nine full divergence certificates](../results/reachable/hits.json). These are 45-A, three variants with additional lambdas, and all five four-copy trees at 49 bits. They are closely related. The search did not settle 44-A or 45-C. It produced no false positives on the 177 earlier normalizers or the 6,060 small normalizations of note 188.

One more source in that archive has an immediate **positive** answer.

    01000001011101101100001100000011110000101110101110
    (λd w. d d d) F

Its first contraction gives $\lambda w.(F\,F)\,F$. The weighted calculation therefore gives two more output bits and one more step than row three of the size table. The other 50-bit wrapper $(\lambda d\,w.d\,(d\,d))F$ diverges. Both have an unused outer binder. Their bodies are required for full normalization. The old CSV files remain historical snapshots.

## Reproduction

Run from the root with Python 3.15.3. The default search uses 240 moves per main walk, ten per callback, up to four stages with explicit parameters or three with capture, and separate limits of 60,000 entries for interned syntax and substitution. Resource failures return unknown.

~~~sh
python3 -BO -m unittest -v test_reachable test_reachable_closure test_weighted_size
python3 -BO reachable.py 010001100110100001100000011110000101110101110
python3 -BO reachable_closure.py
python3 -BO reachable_closure.py --basis | diff -u results/reachable/trees.json -
python3 -BO reachable_audit.py
python3 -BO reachable_trees.py | diff -u results/reachable/trees.csv -
python3 -BO reachable_screen.py | diff -u results/reachable/hits.json -
~~~

The family search stops if the pending queue cannot be completed. Only a completed table justifies the induction. Neither an individual timeout nor failure to find a finite table decides divergence.
