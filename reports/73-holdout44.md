# The last 44-bit program, from the census to two small tests

*Lambweh note 73 · Reading guide, proof dependencies and experiments on goblin*

**The program halts at weak head in 16 steps. Whether it has a full
β-normal form is still open in this census.** It is row 14 of the
[original frontier](../results/frontier44.csv) and the only entry in
[the current one](../results/open44.csv).

    01000110100001100110000111000000111100111010

    M = (λx.x x) F
    F = λx.x (x (λy.x (λz w.y (z w))))

Start with [What lives inside 44 bits?](inside-44.md) for the story.
For a proof attempt, start with [the three obligations](63-three-questions.md)
or [the six pairs](72-six-pairs.md). The distinction matters. All three
positive answers settle M. All six positive pairs settle just one
necessary subproblem.

This note also recovers two tests from the scratch work on goblin.
[One factor occurs in ten rows](#ten-rows-with-the-same-beginning).
[A single cut in another row](#one-cut-in-row-16) leads to an explicit
pair of calls with no unknown operator left in their operand.

## What counts as an answer?

Use leftmost call-by-name reduction until the first unapplied λ for
weak head. Continuing down the head spine under λ until a variable
appears gives head normal form. For BBλ we ask whether β-reduction
can finish **everywhere**, including under binders and inside arguments.
Write N(t) for existence of that full normal form. We use no η rule.

All binders here are used. In this nonerasing calculus (λI), N implies
strong normalization by [note 34](34-nonerasing.md). Two consequences
will be used below.

* Every subterm of a normalizing term normalizes.
* Replace a subterm by a fresh rigid variable, avoiding capture. An
  infinite reduction of the result would lift by substitution to an
  infinite reduction of the original. Thus normalization survives the
  replacement. Free rigid names can then be identified since that
  changes no redex.

So a **negative** answer after a cut transfers back to M. A positive
answer needs a separate argument to go back.

## Map of the evidence

| Question | Where to read | What to inspect |
|---|---|---|
| Why just this input? | [Census and replay](40-survey44.md), [weak-head completion](50-complete-head44.md), [last two other cases](56-turn-period.md) | [Census script](../replay44.sh), [frontier search](../advance44.py), [results](../results/advance44.json) |
| What happens beneath the first λ? | [Head projection](41-head-projection.md), [81 copies of fourteen arguments](55-sibling-obligations.md) | [Head evaluator](../head_normal.py), [sibling checks](../head_obligations.py) |
| Which children suffice? | [Sixth child](57-rigid-copies.md), [fifth child](58-nested-copies.md), [splitting rigid prefixes](59-rigid-split.md), [nineteen questions to three](63-three-questions.md) | [Splitter](../rigid_split.py), [verification](../split_verify.py), [word comparison](../word_cover.py) |
| Does a branch repeat? | [Return traces](60-return-traces.md), [base-three carries](61-ternary-clock.md), [three scales](62-three-scales.md) | [Branch checker](../branch_clock.py), [C++ implementation](../branch_clock.cc), [carry calculations](../carry_tower.h) |
| How expensive could a finite answer be? | [Early bound](54-forced-size.md), [affine counts](66-affine-counts.md), [marked height](67-marked-height.md), [middle copy](69-middle.md) | [Counter](../word_counts.py), [marked counts](../results/marked44.json), [strongest bounds here](../results/resets44.json) |
| What happens after simplifying a factor? | [Eight copies](65-eight-copies.md), [arbitrary suffixes](68-reset.md) | [Extractor](../fragile.py), [47 cuts](../results/cuts44.json), [uniform proofs](../word_resets.py) |
| Which tempting shortcuts fail? | [Hidden self-call](64-hidden-call.md), [normal input causing divergence](70-counterexample.md), [separating tests](71-tests.md) | [Hidden-call checker](../hidden_call.py), [word prover](../word_cover.cc) |
| What is left to test? | [Six pairs](72-six-pairs.md) and the two reductions below | [Extractor and replay](../word_tests.py), [tests](../test_word_tests.py), [machine record](../results/tests44.json) |

### Two traps when reading older reports

The nearby program with `y (w z)` also takes 16 weak-head steps.
It has a head after 117 contractions and a [proved infinite
period](56-turn-period.md) under full reduction. The [four tree
rules](52-turn-trees.md) concern rows 9 and 13. Our program uses
`y (z w)`. Its head after **1,002,616** contractions from the input is

    λx₁ … x₁₂₉₀₉₈. x₁ T₁ … T₁₅.

Fourteen children again expose x₁ with fifteen arguments. On one
branch, 134 successive blocks share their last 1,474,511 triples of
head cost, arity and child choice. The three-scale comparison even
predicts an extra variable argument three heads from the end of certain
lead-ins. These are finite comparisons. The suspended arguments could
still encode a countdown. An infinite-branch proof needs a relation
on those arguments that survives the return.

Also, the biggest figures in the reports are **conditional**.
[Cutting just the middle copy](69-middle.md) gives a 333-state proof
for a simplified term. If M normalizes, both the unshared variable
count and ordinary leftmost-outermost β cost exceed **2^(10^891)**.
The height exceeds **2^2961** variable heads even with identical
subtrees shared. The 333 states measure the proof of the cut version.
They give no upper bound on the work needed to decide M.

## What a proof would settle

[Note 63](63-three-questions.md) proves the equivalence

    N(M)  ⇔  N(P₁₄) ∧ N(L₄) ∧ N(R).

P₁₄ is the penultimate argument of the original head. L₄ is the fourth
split at a later head. R is node 40 of the [fifth split graph](../results/split44.json).
The [492-bit encoding of R](../results/core44.blc) uses 37 shared
constructors in the graph and is equivalent for normalization to the
[entire fifth split](../results/split44.blc) with 124 constructors.

Inside R, node 27 leads by weakening to the [187-bit test](../results/fragile44.blc).
Both halves normalize. So do all 47 nontrivial single cuts in the
[specified grammar](65-eight-copies.md). The application itself is open.

Farther along the [suffix argument](68-reset.md) we have the following
implication and equivalence. Here ⟨ ⟩ means ordinary application.
In word formulas from here on, juxtaposition means **composition**,
[t] = B⟨t⟩, B x y z = x (y z) in ordinary notation, and X is rigid.

    A = F B B             L(t) = A [t]           m = L(X)
    P = A A [m] B         p = L(P)               W = p m B
    D = m m [m m m]       D₂ = [D] B B           r = X W
    Δ(t) = A⟨A⟨L(X p L(t))⟩⟩

    N(M)  ⇒  N(Δ(r))
    N(Δ(r))  ⇔  N(uᵢ⟨D⟩) ∧ N(uᵢ⟨D₂⟩) for every i in {12,14,17,22,24,27}.

Here uᵢ = Uᵢ(W). The Uᵢ(Q) are the 45 printed words of
[note 72](72-six-pairs.md), numbered from one. Q stands for the
operator W. Extraction took 95,373 completed states. Direct proofs
succeeded for 50 of 90 calls. A separate conditional replay reduced
90 to 16. Weakening row 12 to 16 and row 22 to 26 removed four more
calls. This explains why rows 16 and 26 still make useful experiments
even though neither is in the final six. The set has no minimality proof.

## Ten rows with the same beginning

Rows **18 through 27**, including retained rows **22, 24 and 27**, have
exactly the following form after substitution. Only Sᵢ changes.

    uᵢ = X p L(r) L(X p L(r)) L(Sᵢ)            S₁₈ = X

This is a finite identity on the saved list. In the printed spelling
L(t) is `F[[[t]]]BB` by applying B [t] = [[t]] B twice. The check below
matches the entire last box, including its closing brackets.

**Claim.** Each of the twenty calls for those rows, if normalizing,
implies normalization of both of these words.

    H A          H m           where H = p L(r) L(X p m)

**Proof.** Reassociate composition, which preserves β-convertibility.
In the operand take the factor beginning at p and ending at the A
in L(Sᵢ) = A [Sᵢ]. Replace the second r by X, leaving the first
untouched. This gives H A. Alternatively keep the last box and
replace its contents Sᵢ by X as well. This gives H m. Subterm closure
and weakening prove both implications. In fact replacing only Sᵢ
gives the complete row-18 operand, so either call implies the
corresponding row-18 call with the **same** final argument. ∎

The scratch search on row 26 ended at `XpA[R]A[XpA[X]]AX`, where
scratch `R` means r above, unrelated to node 40. This is X H A X.
The two probes isolate the final A and what happens if it keeps a box.
A divergence proof for either would settle M. They do not replace
the six pairs in a positive proof.

## One cut in row 16

Define the following words locally. T and C in this section are just
abbreviations for the displayed expressions.

    T(y) = X p L(y) B
    C(y) = T(T(X [T(T(y)) B B]))
    J    = r [C(X)] B B
    V    = C(X [[[X]]])

**Claim.** N(M) implies N(J), and

    N(J)  ⇔  N(V⟨D⟩) ∧ N(V⟨D₂⟩).

**Proof.** In the raw row-16 word take the factor at offsets
`[76,720)` and replace `[229,690)` by X. Both intervals are measured
in the original ASCII line, zero-based with the end excluded. They
are balanced nonempty words. These 644 characters shrink to 184.
Substituting W for Q yields J exactly, as checked below. Row 16 is
necessary by the original 90-call equivalence, so the cut is legitimate.

Expand J under its outer composition binder z. Its body reduces to
X⟨W⟨C(X) [[z]]⟩⟩. The head X is rigid. Identify z with X for the
normalization question. To simplify the operand use [a][b] = [a b]
and B [a] = [[a]] B. In particular

    T(y) [a] = T(y [a])
    C(X) [[X]] = T(T(X [T(T(X)) B B [X]]))
               = T(T(X [T(T(X)) [[[X]]] B B]))
               = C(X [[[X]]]).

Thus J normalizes exactly when W⟨V⟩ does. Apply the k = 1 theorem of
[note 71](71-tests.md). Its extra condition N(V) follows from either
call by subterm closure. ∎

This explains why a probe with a single extracted demand still led to
two tests. **The expression for V needs neither Q nor W.** A negative proof for either call
suffices for the original program. As with the row-26 probes, the
reverse transfer from two positive answers to M is unproved.

## What the scratch logs actually show

These are historical observations from
`goblin:~/lambweh.N9pyOtN5/size44/v71/`. The files are outside this
repository. The formulas and checks above do not require access to that
directory. The checks compared the saved `dt` against the published SHA-256 and
the saved single demand in `sub0t` against V. The long searches were
not rerun. The exact build of the scratch executable `new` is unknown.

| Probe | Extraction states | Demands | Logged uniform result |
|---|---:|---:|---|
| H A | 45 | 12 | inconclusive |
| H | 44 | 11 | success in 7,506 states |
| p L(r) m A | 21 | 11 | success in 7,490 states |
| H m | 45 | 12 | inconclusive |
| J | 1 | 1 | inconclusive |

The first two numbers come from extracting with Q in place of W.
The last column used W itself. The twelve demands in the first row
belong to that probe alone. Their count happens to equal the number
of retained calls in note 72. The most useful comparison here is H
versus H A. Appending one letter increases the demand count by one.
The log alone does not identify which demands are shared.

A second experiment sampled the search every five million expanded
words. Here are the pending count and stack depth at selected ticks.

| Ticks | Row 22 | Row 24 | Row 26 |
|---:|---:|---:|---:|
| 5,000,000 | 372 / 289 | 372 / 289 | 372 / 289 |
| 10,000,000 | 431 / 315 | 431 / 315 | 431 / 315 |
| 15,000,000 | 244 / 179 | 244 / 179 | 242 / 177 |
| 25,000,000 | 274 / 177 | 274 / 177 | 278 / 183 |

Even at 25 million the shallow display for 22 and 24 agrees, while
the stored data sizes differ by two. The display truncates nested
words. None of these matches establishes equality of states, a period
or a divergence proof. The shared prefix above is an exact syntactic
fact. Whether it explains the similar search traces is open.

For anyone with access to the archive, `ms16` and `ms26` record the
shrinking attempts. `sub0.py`, `sub0.sh` and `sublog` specify the probes
and results. `c16.py`, `arg0`, `core0` and `core1` concern V and its two
calls. `fast.h`, `fast22.0`, `fast24.0`, `fast26.0` and `fslog` explain
the counters. Scratch files may disappear or be overwritten.

## Reproduction

From the repository root on goblin, with Python 3 and a C++17 compiler,
run this check against freshly extracted words. It uses the public
[record](../results/tests44.json). For the archived check used here,
`u` came from the lines of `dt` after its leading state count.

```python
import hashlib, json, subprocess
from pathlib import Path
u = subprocess.check_output(["python3", "word_tests.py", "--words"],
                            text=True).splitlines()
record = json.loads(Path("results/tests44.json").read_text())["delta"]
assert len(u) == 45
assert hashlib.sha256("\n".join(u).encode("ascii")).hexdigest() == record["sha256"]
from word_tests import letters
def L(t):
    return 'F[[[' + t + ']]]BB'
p = L('FBB' + L(L('X')) + 'B')
h = 'X' + p + L('XQ') + L('X' + p + L('XQ'))
rows = [i for i,w in enumerate(u,1) if w.startswith(h+'F[[[')]
assert rows == list(range(18,28))
for i in rows:
    w = u[i-1]
    s = w[len(h)+4:-5]
    assert letters(s) and w == h + L(s)
assert u[17] == h + L('X')
def T(y):
    return 'X' + p + L(y) + 'B'
def C(y):
    return T(T('X[' + T(T(y)) + 'BB]'))
w = u[15]
assert letters(w[76:720]) and letters(w[229:690])
assert w[76:229] + 'X' + w[690:720] == 'XQ[' + C('X') + ']BB'
```

To replay the conditional proof of the six pairs and its unit tests,
run `python3 word_tests.py` and `python3 -m unittest test_word_tests`.
The slower `python3 word_tests.py --direct` adds individual attempts.
The JSON uses zero-based call indices 2(i−1) and 2(i−1)+1 for row i.
A null result means that search gave no verdict.

To try the five probes in table order with the repository checker,
use the following separate script. The ten serialized graphs (generic
and concrete) were checked against the scratch parser on goblin.
The last column can be expensive and depends on the search budget.

```python
import tempfile
from functools import reduce
import word_cover as wc
from fragile import compose, box, graph
from word_resets import A, X, Y, P, blues, chain, lift
from word_tests import W, demands, prove

def cat(*terms):
    return reduce(compose, terms)

def probes(q):
    p, m, r = lift(P), lift(X), chain(X, q)
    a = cat(p, A, box(r), A)
    h = cat(a, box(cat(X, p, A, box(X))))
    def t(y):
        return blues(cat(X, p, A, box(y)))
    c = t(t(cat(X, box(blues(t(t(X)), 2)))))
    j = blues(cat(r, box(c)), 2)
    return cat(h, A), h, cat(a, box(X), A), cat(h, m), j

with tempfile.TemporaryDirectory() as tmp:
    exe = wc.build(tmp)
    for generic, actual in zip(probes(Y), probes(W)):
        states, words = demands(exe, graph(generic))
        print(states, len(words), prove(exe, actual))
```
