# The smallest divergence proof in an infinite family of tables

Take the 39-bit term `010001010110101010000000010101101011010`,

    (λx.x x x x) (λa b c.c c b c).

In our ledger sample it was the only success requiring counter 3. Counter 1 fails, counter 2 fails, and every counter from 4 on fails. Five labels are necessary and sufficient in the family below. Its unusual proof is a clue to a general phenomenon. **Every finite subset of the positive integers is the exact set of successful counters for some closed term.**

The [specialization experiment](77-mix.md) found application tables for which every binder needs just one test. We can decide whether **any** such finite table proves divergence, and find the minimum number of labels. The [search](../single_probe.py) uses one bit per candidate counter and a single traversal after reading the head spine. The [checker](../survey.py) replays one integer. Neither enumerates tables.

## Scope and convention

Use closed untyped lambda terms, weak head, call by name. A return is an unapplied lambda after finitely many head contractions. Write 0,…,H,⊤ for a chain with H+2 labels. Applications use a table A monotone in both arguments with constant rows 0 and ⊤ at those two labels. Variables read their environment. A lambda gets the least positive f bounding its body B at every input, so B(q) ≤ A(f,q). A finite return would have a positive label bounded by the initial one, by induction on the return derivation as in [note 74](74-head42.md). Only zero proves divergence.

A **one-probe table** has exactly one distinct endpoint c across the non-top runs of all positive rows, in the sense of [note 77](77-mix.md). Equivalently, for some monotone r with r(0)=0 and r(⊤)=⊤,

    A(0,q) = 0
    A(f,q) = r(f) if f>0 and q≤c, otherwise ⊤ for f>0.

At least one intermediate row must take a value below ⊤. For any positive row only the last point c of its finite plateau matters since B is monotone. Thus variables all read c and a lambda with body value v gets the least positive f with r(f)≥v. This is the entire family under consideration. It excludes general multi-probe chains and other kinds of finite models.

## Replacing the table by one number

For integer d≥1 define a counter C on the syntax, allowing ∞. No environments are needed.

    C(variable) = d
    C(λx.U)     = 1 + C(U)
    C(U V)      = 0                    if C(U)=0
                = C(U)−1               if C(U)>0 and C(V)≤d
                = ∞                    otherwise.

Infinity survives increments and decrements. **Theorem.** A one-probe table proves a closed term divergent iff some d gives zero. At fixed successful d the peak finite value P visited by this short-circuit evaluation yields a table with P+2 labels. No smaller table with the corresponding d suffices.

**From a table to a counter.** Let ρ(v) be the number of iterations of r needed to reach 0 from v, or ∞ if it never happens. This is monotone since r is monotone and 0 is fixed. Finite ranks are at most H, since the nonzero labels visited before zero are distinct and never ⊤.

The case c=0 gives no closed proofs. Closed lambdas are positive and an application of positive closed children gives ⊤. If ρ(c)=∞ every subterm evaluated in the uniform environment has infinite rank. Variables start there, an application cannot leave it, and r(f)≥v for a lambda prevents a finite-rank f from bounding an infinite-rank body.

Otherwise take d=ρ(c). Whenever the table output has finite rank k, the counter is finite and at most k. Furthermore every node visited by the counter on that computation has value at most H. Prove these statements together by induction.

* A variable has rank d.
* A lambda of finite rank k≥1 satisfies ρ(v)≤ρ(r(f))=k−1 for its body value v. Apply induction and increment.
* An application with operator label zero needs only the operator. Otherwise a finite-rank result forces an argument label at most c and operator rank k+1. The counter sees an operator at most k+1. If positive, it sees an operand at most d and decrements. If zero, it skips the operand.

Hence a zero proof gives a successful counter with peak at most H.

**Back to a finite table.** For a successful d take H=P and c=d. The leftmost variable is necessarily visited, so P≥d. Choose r(f)=f−1 on the intermediate rows and keep the endpoints fixed. Each demanded lambda adds one, each demanded application of a positive operator decrements, and every skipped operand is behind an absorbing zero. Induction on the visited tree gives the counter values exactly. No demanded lambda exceeds P. This realizes the proof at the lower bound. Larger H also works.

In particular, at H=d=1 this is `pair`. Allowing arbitrary peaks already makes d=1 strictly stronger. For example D (λx.x ((λa b c.c) x x x)), with D=λx.x x, has counter 1 and peak 4. The three inner lambdas raise 1 to 4, the three arguments bring it back to 1, and x applied to that result gives zero. The enclosing lambda therefore costs 1. D has cost d and cannot reach zero with just one argument for d>1. **This term needs six labels** in the whole family. Its BLC is `010001101000011001010100000010101010`.

## Finding all counters and minimizing the proof

Follow the left child of every application and the body of every lambda to the first variable. With a applications and l lambdas on this path the root is at least d+l−a, since each application removes at most one. Only d=1,…,a−l need consideration.

For each subtree store a mask of the d where it is finite. On that mask its value has the form max(d+s,m) with m≥0.

* A variable has (s,m)=(0,0) everywhere. A lambda increases both by one.
* An application keeps the finite operator bits where either the operator is zero or the operand is finite and at most d. Zero means m=0 and d≤−s. For operand parameters (t,n), the bound means t≤0 and d≥n. On surviving bits the new parameters are (s−1,max(0,m−1)).

These are Boolean operations on masks and simple threshold cuts. The traversal can skip a whole right subtree if every finite operator bit is zero. Wide masks still cost multiple machine words.

**The smallest successful d minimizes the peak.** Compare two successful evaluations with d<e. At any node visited by both, the displayed formula makes the value at e at least the value at d. Every right child demanded at d therefore remains demanded at e. Starting at the root, all visits at d are included among those at e. Hence the smallest successful bit and one scalar replay give the exact minimum table size. This measures a restricted proof system. It gives no lower bound for unrelated proofs of the same term.

## A program for every pattern of successes

Fix b≥1. Let J be λx.x x … x with b applications. At counter d it costs 1+max(0,d−b). For any subset S of {1,…,b}, define

    Tᵢ = J wrapped in i unused lambdas if i ∉ S, and J itself if i ∈ S
    M  = (λx.x T₁ T₂ … Tᵦ) J.

For d≤b the final J costs 1. In the body the operator starts at d and consumes the first d operands unless a check fails. For i<d even the wrapped cost i+1 fits. At i=d precisely the unwanted case costs d+1, so that single check tests membership in S. Later operands are skipped on success. For d>b the b applications cannot exhaust d. This proves the claim, including the empty set, for which the method gives no verdict.

For the opening example, the left function is J with b=3, and the argument has counter value 3+max(0,d−3). This requires d≥3 while the left function needs d≤3 to finish at zero in one application. Its peak is 3. The [unit test](../test_single_probe.py) also realizes all 256 subsets for b=8, comparing scalar and bitset results.

## Evidence and limits

[Measurements](../results/mix/bench.json) use the panels of [note 75](75-chain.md). The last four columns partition successes by the minimum number of labels including zero and top.

| Panel | pair | All one-probe | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| 12,000 ledger divergers | 3,456 | 5,877 | 3,456 | 2,284 | 131 | 6 |
| 4,751 filter survivors known divergent at 42 bits | 113 | 553 | 113 | 374 | 66 | 0 |
| 2,110 mixed spines over 46 bits | 633 | 943 | 633 | 299 | 10 | 1 |

The ledger's least successful d was 1 for 5,678 proofs, 2 for 198 and 3 for one. The filter sample reverses that preference with 142 at 1 and 411 at 2. No flag contradicted the 1,232 ledger halts, 148 filter halts or 225 observed mixed halts. Mixed terms have unknown total divergence count. These are improvements over one method on the same inputs, not new census settlements. In particular 68 ledger successes of the seven-model trial were missed by this family. Conversely it added 2,292 beyond their union.

The Python mask search on the ledger panel including controls took 62.035 ms versus 15.244 ms for Python pair, medians of five CPU trials excluding parsing and proof replay. [The portfolio](../tactics.py) keeps the cheap test first. Search timeout or an empty mask gives no verdict.

As an independent check on the minimum, we used the self-generated Scheme compiler to enumerate every one-probe table on three through six labels, choosing every c and every monotone sequence of intermediate r values except the all-top sequence. There were 6, 36, 170 and 750 tables respectively. For each of 15,219 inputs, and separately for each size, existence of a generated proof agreed with the predicted minimum being at most that size. Every individual zero also had the predicted counter bit. This checks finite instances of the argument. The general theorems above are mathematical proofs without machine formalization.

Follow [note 77](77-mix.md#replay) for the full sweep. For a quick check with Python alone run

```sh
python3 -m unittest test_single_probe
python3 - <<'PY'
from blc import parse
from single_probe import minimum_labels, prove, spectrum
t = parse("010001010110101010000000010101101011010")
print(bin(spectrum(t)), prove(t), minimum_labels(t))  # 0b100, d=3, 5 labels
PY
```
