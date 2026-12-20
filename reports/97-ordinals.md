# Six ordinal records in 38 bits

John Tromp's [w1CK.lam](https://github.com/tromp/AIT/blob/c134cf1a737b4711ea515e2500d9bcac54ea5d3e/fast_growing_and_conjectures/w1CK.lam) proposes eleven successive records for the ordinals representable in binary lambda calculus. We obtain the first **six** by exhaustive search under the following reading of that proposal. We order by length first, then lexicographically within a length. We use the three-argument constructor interface below, so the four-bit identity can stand for one **inside** a six-bit notation.

| First bits | Value | Program in named notation |
|---:|---|---|
| 6 | 1 | `λl s. s` |
| 18 | 2 | `λl s z. s (s z)` |
| 23 | 3 | `λl s z. s (s (s z))` |
| 27 | ω | `λl s z. l (λn. n s z)` |
| 32 | ω+1 | `λl s z. s (l (λn. n s z))` |
| 37 | ω+2 | `λl s z. s (s (l (λn. n s z)))` |

Each listed program is the only one at its length that can improve on all shorter programs. No other length through 38 gives a new record. The next conjectured record, ω+3 at 42 bits, is **unproved here**. We have the obvious upper bound on its description length.

## What counts as a notation?

Run a closed term `t L S Z` with three distinct rigid variables by call-by-name β reduction. At each node require exactly one of the following heads.

* `Z` with no arguments denotes zero.
* `S u` denotes the successor of the ordinal observed at u.
* `L f` denotes the supremum of the ordinals observed at `f C_i` over **all** i ≥ 0. Here `C_i = λg x. g^i x` is the literal two-binder Church numeral.

The resulting tree must be well-founded. The limit sequence may repeat or decrease. We allow all programs satisfying this observation test, even without a proof that they were built by a typed constructor grammar. Any constructor notation with these β equations passes, by induction. This broadens the exclusion test. The winning witnesses themselves implement the constructor equations on the three arguments. For example the 27-bit tree has branch i equal to i successors of zero. Taking the supremum gives ω. Wrapping a successor **outside** the limit changes the ordinal. Putting it inside every branch would still give ω.

This is an ordinal representation question. It differs from demanding full β-normalization of the unapplied program, or a particular syntax after η expansion. In particular we use neither the existence of a normal form nor just a few terminating branches as a positive test. We make no claim for unrestricted η conversion of arbitrary encodings, different numeral conventions or a literal dictionary order ignoring length.

## The projection lemma

If t is valid, **`t I I I` reaches a lambda**, where `I = λx.x`. This holds for every valid subtree after replacing all three rigid variables by I.

Induct on the well-founded observation tree. A reduction to Z becomes a reduction to I. At a successor the same substitution produces `I u'`, which inherits the child's weak head. At a limit we get `I f'`. The zero branch `f' C_0` has a weak head by induction, so the operator `f'` itself must reach a lambda. This is the forced-operator property of call-by-name evaluation. In each case substitution preserves the finite prefix of β-conversions. Thus even a limit whose branches grow without bound must pass one tiny closed test.

Every left prefix of that application is necessary too. [The Python auditor](../ordinal.py) checks these prefixes, optionally contracting the leading binders first, against [the closed database](76-lookup.md). Longer applications can go to [control-flow analysis](../flow.py) and its [certificate checker](../check_flow.py). The contrapositive excludes **40,768** candidates by lookup and **674** more by flow on this run. A positive result from either test would leave validity open. For instance `I I I I` halts, while `I L S Z` is a malformed two-argument limit.

## Certifying upper bounds without deciding validity

Suppose a program is valid. Every subtree must contain Z somewhere in its remaining syntax, since β reduction and numeral substitution cannot introduce this atom. Without S it has value zero by well-founded induction. Without L the tree is a finite successor chain. These tests are valid on the complete remaining application, including its suspended arguments. After consuming k outer successors one must still add k to any bound.

Here is the less obvious bound. Go down the tree through successor children. At each limit give the branch operator a fresh unknown numeral. Until one of these parameters reaches the head, the path works for **every** assignment of indices. The implementation uses one placeholder tag because it never tests their equality and stops as soon as any tag is demanded.

* A rigid zero at the end gives a constant finite value equal to the number k of successors encountered. Suprema over a constant family preserve it.
* A parameter at the head with no S in its pending arguments gives a remaining value of zero, conditional on validity. Its concrete replacements contain no S either.
* If instead there is no L, each concrete remainder is finite. The first enclosing supremum of finite ordinals is at most ω. Propagating back out gives at most ω+k, even with several limits. Each successor adds one, and taking a supremum of values bounded uniformly by the same ordinal preserves the bound.
* One extra case is `p S (L (λ_.Z))` with p an unknown numeral. Its base has value zero, so each branch is again finite. This accounts for one additional exclusion.

We use ω+k only when a strictly shorter witness of that value already exists. Concrete paths at 0, 1 and 2, followed by zero branches, can separately refute a malformed head. A timeout gives no verdict. One final shortcut covers application trees of copies of the numeral two. Such a tree is a positive numeral by exponentiation. Applied to L, S and Z it exposes L with **two** arguments, so it is invalid.

## What was enumerated?

[The C++ pass](../ordinal.cc) visits every closed BLC program using the [existing prefix grammar](../census.cc). It rejects any source with a single strictly size-decreasing β-contraction anywhere. Capture-free contraction preserves every constructor observation, including all branch tests, so such a source cannot be first. The pass also inspects the rigid head, missing atoms and finite endpoints. The comparison threshold comes from the explicit **shorter** witnesses above. Anything unsettled goes to Python. The generator count at each size must agree with the independent recurrence in [blc.py](../blc.py).

The [ledger](../results/ordinals.csv) counts 82,811,806 programs. C++ screened 82,607,170. Python received 204,636, including the six positive witnesses whose proofs are given above. The open column is zero throughout. These are counts of first applicable checks. Many discarded programs have no assigned ordinal or validity verdict. The computation certifies the record question only.

## Replay

From the repository root with Python 3.10+ and g++ with OpenMP headers installed, run

```sh
python3 -m unittest test_ordinal
python3 ordinal.py > /tmp/ordinals.csv
diff -u results/ordinals.csv /tmp/ordinals.csv
```

The replay depends on the archived weak-head verdicts. It checks enumeration totals, sightings of the exact witnesses and the absence of unresolved competitors. This is a computer-assisted argument with a trusted enumerator, evaluator and proof rules. It has no proof-assistant verification. Larger exploratory runs can use `--through 39` and above. An open competitor blocks certification past that point.
