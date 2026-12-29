# The largest outputs in the 47–49-bit normalization archives

*Lambweh note 207 · [Bounds by source](../results/archive47/bounds.csv) · [131 additional decisions](../results/archive47/decisions.csv) · [Replay](#replay)*

**We found another 47-bit program that beats the listed 48-bit spine.** It has a four-way branching output tree, and its normal form is larger than two raised to the length of the entire spine output. It still loses to the 46-bit nested square. At 49 bits we found no improvement on Gustavo Melo's program.

The most important correction to our own archive is that **both the listed 47-bit and 49-bit programs were marked unknown**. Each takes first place at its exact length once restored. The interesting new tree was first in the original 47-bit archive.

## What we ranked

For a closed BLC program $t$ let $N(t)$ count bits of the full unshared β-normal form, without η. A normal order evaluator would reach that form, although our arguments can use any β-conversions by confluence. A weak-head answer by itself earns no score. Widths below are **exact**. In the table, open means the full question is open in this specific dataset.

| Bits | Classified normalizers through rankings | Added normalizers | Added full divergences | Now classified normalizers | Full open before → after | Unique largest in the enlarged positive set |
|---:|---:|---:|---:|---:|---:|---|
| 47 | 10,231,985,479 | 18 | 19 | 10,231,985,497 | 484 → 447 | 50_ft_lock |
| 48 | 19,198,738,323 | 27 | 0 | 19,198,738,350 | 1,050 → 1,023 | 46-bit square under one unused binder |
| 49 | 35,980,634,652 | 37 | 30 | 35,980,634,689 | 2,078 → 2,011 | Melo |

These are computer-assisted comparisons conditional on the [sweep](135-through50.md), subsequent classifications through the [rankings snapshot](../results/rankings/remaining47.csv), the proofs cited below and the explicitly merged updates. We reused the saved enumeration and replayed filters on its residuals. The totals exclude unresolved cases and other later work. No unrestricted maximum follows. The [Lean proof comparing the square and spine](203-square-lean.md) is separate. The archive comparison uses handwritten arguments.

Here are all six benchmarks, including the three [listed programs](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions) used in this comparison.

~~~text
P  46  0100011010000101100001011000000111001110101010   nested square
T  47  01000110100001100001011100110000001110011101010  four-copy tree
W  47  01000101101010000001011001101100000011100111010  50_ft_lock
Q  48  010001010101101010101000010110000001110011101010 five-copy spine
U  48  000100011010000101100001011000000111001110101010 padded square
M  49  0100011010000110011000000101101100000011100111010 Melo
~~~

For $E(x)=2^x$ let $J(x)=E^{[x]}(x)$, where brackets count iterations. In order of increasing output,

$$
 N(Q)<2^{N(Q)}<N(T)<N(P)<N(U)=N(P)+2<J(N(P))<N(W)<J(N(W))<N(M).
$$

The first strict comparison with $T$ and its upper bound are [note 205](205-archive48.md). The last two tower gaps are [note 206](206-benchmark49.md). At an *at most* budget of 48 bits, $W$ beats the exact 48-bit winner. A two-bit unused binder cannot carry $W$ from 47 to 48.

### What escaped the old provers?

Put $C_n=\lambda fz.f^{[n]}z$ and $D=C_2$. The new $T$ is

$$
 (\lambda u.u\,u)\ (\lambda x.x(\lambda y.x(yD)y)).
$$

On a neutral argument, its repeated operator writes four copies, one under a new binder. At level $i$ there are $4^i$ occurrences to shift in that copy, so the body length satisfies $b_{i+1}=4b_i+124+4^i$ with $b_0=2$. This gives the unusual correction term $w4^{w-1}$ in the [exact score at depth $w$](205-archive48.md#row-139-at-47-bits). Its update is larger than the square's at the same argument. The square wins because it gets far more rounds.

Another discovery is [a 48-bit variation of mxdys's 43-bit program](205b-odd.md). Replace just the literal two with three. Parity changes the final answer from a branching tree to a numeral. Thirteen groups of calls produce a larger output than the **88-bit** version of $Q$ containing fifteen copies instead of five. We could prove its normalization automatically before we understood why.

## How to cover the archive

[Note 204](204-archive47.md) reconstructs the positive sources and applies the earlier size filters to 89,302 residual sources at 47 bits and 192,138 at 48. A bound on a common goal can cover several original programs. We return to exact sources for the last [170](../results/archive47/47.csv) and [329](../results/archive47/48.csv). [The checker](../archive_bounds.py) records one sufficient argument per source in [bounds.csv](../results/archive47/bounds.csv). Rows in each file are numbered from one after the header.

| First sufficient argument on the historical shortlists | 47 | 48 |
|---|---:|---:|
| Positive iteration with at most two nested inductions | 84 | 211 |
| Explicit deep calculation in note 205 | 3 | 1 |
| Intersection proof, explicit or compressed | 11 | 19 |
| Multiset ranking | 1 | 13 |
| Forwarding expansion | 6 | 6 |
| Orbit with at most two nested inductions | 46 | 33 |
| Lazy or eager proof replay | 15 | 45 |
| Ordered semantic type | 2 | 0 |
| Previously scored term with an unused binder | 2 | 1 |
| **Total** | **170** | **329** |

For a common ceiling put $H_i=E^{[i]}(1)$ and use [note 205](205-archive48.md)'s $K=2^{100000}$ and
$$
 f(x)=x^{2^x},\quad R(x)=f^{[x]}(x),\quad h(x)=x R^{[x]}(2),\quad a_i=h^{[i]}(1).
$$
The shallow ceiling $a_{3K+1}$ beats $H_{2^{4096}+8}$ since $a_i\ge H_i$. It lies far below $N(T)$, since $w>a_v$ for $v>3K+2$ in note 205.

* The early, finite, weighted, hoisted, power and simple type estimates of [197](197-audit.md) and [204](204-archive47.md) fit below $H_{2000}$, with the increased hoisting allowances of [206](206-benchmark49.md). Shorter cases and forwarding expansions use the 43- and 44-bit bounds. By [Church Growth 461](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md) both are smaller than $N(Q)<a_5$. Even multiplying nodes by four up to eight times for η lifting as in 206, restoring the context and encoding quadratically stays below $a_7$.
* Rows 1 and 12 at 47 and row 24 at 48 are [earlier rows](../results/reconcile46/candidates.csv) 1, 10 and 42 respectively, with one extra binder. See 197. The first is mxdys's program padded twice in total. The others have scores below the 44-bit winner even with the new binder.
* The [lazy and eager cost bound](200-bounds.md) works with 24 source nodes since closing three pieces of syntax still uses fewer than 1,000 child calls per entry. [Note 206](206-benchmark49.md) derives the intersection bound $H_{d+8}$ for $d<2^{4096}$, including erasure. The remaining automatic bounds are proved below.
* This leaves rows 50, 138 and 139 at 47 and row 45 at 48. Note 205 shows $T$ wins the first group and $U$ is the only one at 48. Both beat the shallow ceiling.

At 49 bits [the separate audit](206-benchmark49.md) bounds all historical positives strictly below $M$. Its two independent joins agree on all 7,564 added positives after the sweep, accounting also for the 16,421 negative decisions and the exact 2,078 remaining full questions.

## Bounding iterations when the exact count is gone

[Actions](../archive_bounds.py) extends the [Church Growth 393](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/393-literal.md) idea. Represent a positive count $n$ by $n$ below four, and by $4+(n\bmod 4)$ otherwise. Multiplication and positive exponentiation respect these classes. For powers, an even base vanishes modulo four from exponent two on and an odd base needs just parity. The exceptional small powers and base one are exact.

Interpret each description as a family of terms up to β-conversion.

1. A rigid value is a normal form headed by a variable. It accepts a normalized operand and returns a rigid value. A second marker, `ANY`, represents **any normal tree**, so we may return it in a normal form but may never assume it is callable.
2. A closure holds its lambda body and realizations of the free variables. Invoking it reads this body in the extended environment. To quote a lambda, open it with a genuinely fresh rigid variable, normalize its body and close the binder. A shortcut for $\lambda z.Vz$ with $z$ absent in $V$ requires that the description guarantees an abstraction. In that case this equality is β alone.
3. $C_i C_j$ represents $C_{j^i}$. An iteration stores $C_i g$. Further applying $C_j$ to it gives $C_{ij}g$. On an operand it must run $g$ exactly $i$ times. Iterating $g=\lambda x.\lambda^k.x$ gives $ki$ unused binders. Store a lower bound on that many, discard one on application, and stop inconclusively if we cannot guarantee even one will remain.
4. For other iterations, unroll counts below four. Otherwise follow up to eight transitions from the operand. If the description after $j$ calls equals that after $j-d$ with $d\in\{1,2,4\}$ and $0\le j-d\le c$ for stored count $c$, the desired index in the recorded sequence is
$$
 (j-d)+((c-j)\bmod d).
$$
Indeed $c$ is the **minimum** count in its class and all represented counts are congruent modulo $d$. Every checked transition is uniform over its source description by induction on the call derivation. We can reuse that transition on the current realization. Two occurrences of the description can hide completely different terms.
5. Without a short return, try quoting the initial operand and proving that $g$ on `ANY` can itself be quoted. By induction on the true iteration count the result is normalizable, so return `ANY`. A failed premise or exhausted budget gives no verdict.

These rules prove full normalization whenever the final quotation succeeds. For size, keep the actual counts, actual padding lengths and quoted tree sizes in the concrete replay. Use the same $x\ge K$ bound as in note 205. Each arithmetic or tree size update costs at most one $f$ step. Padding is charged by adding the actual length. A call of the fallback rule charges its quotation **every time** the generator is invoked. Loop depth measures nesting of all large iterations except the direct padding formula, including premises of the fallback. Under 1,000 syntax nodes and at most 3,000 paid visits, the static program has fewer than $K$ instructions. Probe transitions used for a cycle become alternative bodies of one loop. Skipped probes need no computation in the replay. The estimate in note 205 now applies unchanged. At depth at most two every such score is below $a_{3K+1}$.

## A finite bound from a multiset ranking

[The rechecker](../multiset_rank.py) labels each lambda occurrence in a reduct after a chosen prefix. Standard inclusion constraints send possible operator labels to calls, operands to formal parameters and body results to call results. For every possible supplier of a binder, collect **all** lambda labels in its argument, closing transitively through free variables of the argument. By induction on substitutions, the labels of every actual argument are covered. In detail the labels initially inside a supplied template are counted directly. An inserted piece comes from the supplier of one of its free names, so is counted by the closure. Flow covers the supplying call by the same induction, since a contracted application inherits the flow of the body and every substituted variable inherits that of its operand.

Every binder with two or more uses must have strictly higher rank than all these labels. Use normal order. A lambda whose body is being reduced under its binder is already in a permanent normal-form position. Every lambda later contracted as an operator therefore still has its original number of uses, since substitutions from outside cannot capture new occurrences. Contracting rank $r$ removes one such binder and copies only lower ranks if the argument is duplicated.

Let $s$ bound the starting number of nodes, with $s\ge2$. Each contraction of higher rank can multiply the population of rank $r$ by at most $s$. Same-rank steps decrease it by at least one, lower steps cannot increase it. With $n$ higher contractions there are at most $s^{n+1}$ contractions of rank $r$. To see this, count both live binders of that rank and rank-$r$ contractions already spent. This sum is initially at most $s$, never increases on a step of rank at most $r$, and grows by a factor at most $s$ otherwise.

Here the verified prefixes have length at most 40, so $s\le 24^{2^{40}}<H_6$ by the squaring bound on a β-step. Ranks run from zero to at most 1,000. For $x=s+n+2$, the new bound $x+s^{n+1}$ is below $E^{[3]}(x)$. Thus all steps after the prefix total less than $H_{3015}$. Squaring the size at every step gives at most $s^{2^{H_{3015}}}$ nodes. Restoring the encoding leaves the score below $H_{4000}$.

## Allowing recursive results while bounding the order of arguments

This is a way to get a quantitative bound even when a type mentions itself. [The order checker](../order_archive.py) first replays a [Church Growth 432](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/432-semantic.md) derivation. For each arrow $(x,y)$ in slot $i$ impose

$$
 r(i)\ge 1+r(x),\qquad r(i)\ge r(y).
$$

Take the least nonnegative solution by propagating maxima on the finite graph. Equivalently, count domain edges on a longest path. A cycle through even one domain edge prevents this argument. Cycles entirely through results are allowed. The implementation stops also at order 1,000.

**Substitution and grades.** Keep the original rows fixed. A lambda has a label and a nonempty family of branch derivations for its body, one for each supported pair of parameter and result slots. An application has premises for both children. A variable uses the slot of its binder. We allow explicit weakening $i\le j$ with the inclusion direction given below. A syntax position can occur in many derivations because of the lambda branches.

* In a **join** proof a row contains possible lambda labels, and $\le$ is inclusion. The arrows in that row are all the branch pairs of these labels. Each lambda injects its own label. A call with operator, operand and result slots $f,a,b$ requires for **each** label in $f$ a branch $(x,y)$ with $a\le x$ and $y\le b$. Grade a redex by the maximum of $1+r(x),r(y)$ over all branches of the actual lambda label. This is at most $r(f)$.
* In a **meet** proof a row contains demanded pairs, and $\le$ is reverse inclusion. The call demands $(a,b)$ in $f$. A lambda must support every demand in its row by a branch $(x,y)$ with $a\le x$ and $y\le b$. Grade the redex by $\max(1+r(a),r(b))$ using this call's demand.

In either case select such a branch, insert a copy of the argument derivation weakened to $x$ at each parameter use and weaken the body result to $b$. Do this at every typed copy. All syntactic children remain covered. A surviving lambda still has proofs for its original branches. Copies of old redexes keep their grades.

A redex **created inside** by replacing a function variable with a lambda has strictly lower grade. In a join its actual label belongs to $x$. In a meet the new call's demand belongs to $x$ and hence to $a$. A redex **exposed above** by returning a lambda to an enclosing application can have equal grade. In a join its label is in $y$, and in a meet the next demand is in $b$. This distinguishes the two kinds of creation even with result cycles.

**Pay for the entire left spine.** At the current maximum grade $d$, mark each redex application attaining $d$ in any of its derivation copies. From each such node also mark every successive enclosing application reached by going up from its operator. Choose an innermost redex attaining $d$. Its body and operand contain no grade-$d$ redex. The substitution cannot create one inside or copy one there. If a grade-$d$ redex appears immediately above the contracted node, its whole enclosing chain was already marked. All other surviving chains only lose marks or stay unchanged. Thus at least the contracted application disappears from the marked set, and no new marks are needed.

With $s$ nodes at the start of a grade, at most $s$ contractions at that grade suffice. They leave at most $s^{2^s}<E^{[3]}(s+2)$ nodes. There are fewer than 1,000 positive grades and the checked starting terms have at most 1,000 nodes, so even after encoding the result is shorter than $H_{4000}$. Unlike the order of a simple type, this measure does not require the result part of an arrow to get smaller.

This covers 17 sources. In the ledger, `join/j/k/c/d` or `meet/j/k/c/d` means $j$ simultaneous developments of old redexes, $k$ passes of the semantic checker's bottom-up simplifier, search context $c$ and maximum order $d$. The first two transformations are β reductions. Transfer rows 6 and 43 give instructive examples. The first is a join with a self-loop, the second a meet with a two-vertex cycle. Both admit order four. Row 41 admits order 17 after four simultaneous developments. Transfer row 5 instead uses the [two-frame stack proof](204-archive47.md#a-recursive-type-with-two-negative-edges).

## Closing the comparison after adding the new proofs

The [47/48 transfer](../results/archive47/transfers.csv) adds 37 decisions at 47. [Note 204](204-archive47.md) proves the unique victory of $W$ among all 6,070,339 closed 47-bit sources containing a literal Church numeral $C_j$ for $j\ge2$. This handles 34 decisions including $W$. Two further normalizers use ordered semantic types and one uses the stack lemma. At 48 the transfer adds 16 normalizers, covered by 13 type orders, two lazy replays and one shallow orbit.

We tried the orbit prover on every remaining full question at both sizes, starting with the original input, then trying non-growing contraction and up to six simplifications on misses. There were no further hits at 47. The **11 additional normalizers at 48** all worked directly on the original input. Seven fit the shallow bound. The four others required explicit size calculations. Rows refer to the unfiltered [48-bit CSV](../results/rankings/remaining48.csv).

| Row | Depth | Mathematical reason | Score bound |
|---:|---:|---|---|
| 797 | 5 | [Three calls erase two layers of appenders](204b-three.md) | Between three and four copies of the spine generator |
| 799 | 6 | [Two changes of seed](206b-square.md) | Below $a_{29}$ |
| 899 | 4 | [An odd count consumes the next argument](205b-odd.md) | Beats fifteen copies, below $a_{16}$ |
| 914 | 4 | [Pairs change meaning after one pass](205c-blocks.md) | Between three and four copies |

All four are smaller than $T$, hence smaller than $U$. Depth is a property of the proof we found. Row 899 has a lower recorded depth than 797 despite beating it by a huge margin.

At 49, [the transfer checker](../transfer49.py) imports the [67 remaining literal cases](../results/archive47/literal49.csv) from [Church Growth 403](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/403-boundary.md). This includes $M$ and 36 smaller normalizers. All 28 orbit hits here overlap this transfer. We check agreement by original bitstring and count each decision once. Together the three widths give **82 full normalizers, 49 full divergences and 36 previously unknown weak-head halts**. No weak-head conclusion is drawn from full divergence. The [merged decisions](../results/archive47/decisions.csv) preserve existing head verdicts.

The distinction for the next search is sharp. **Every remaining 49-bit full question avoids every literal numeral of index at least two.** Any equal-size rival to Melo must generate its iterators another way. For instance, a program can still construct numerals during reduction.

## Replay

From the repository root, use Python 3.11 or newer with [Church Growth at 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1) in the sibling directory. The cross-project scripts use that repository's code and result tables. No search of billions of sources is needed. The Python scripts reject inconsistencies even with optimizations enabled.

~~~sh
set -eu
tmp=$(mktemp -d)
cg=../church-growth
python3 -BO archive47.py 47 > "$tmp/47.csv"
python3 -BO archive47.py 48 > "$tmp/48.csv"
python3 -BO archive47.py --church "$cg" 47 48 > "$tmp/transfers.csv"
python3 -BO archive48.py
python3 -BO benchmark49.py --archive
python3 -BO transfer49.py "$cg" > "$tmp/literal49.csv"
python3 -BO archive_bounds.py "$cg" > "$tmp/bounds.csv"
python3 -BO archive_update.py > "$tmp/decisions.csv"
for name in 47 48 transfers literal49 bounds decisions; do
    cmp "$tmp/$name.csv" "results/archive47/$name.csv"
done
for file in odd_appender check716 odd48 blocks48; do
    python3 -BO "$file.py"
done
PYTHONPATH="$cg" python3 -BO -m unittest test_archive_bounds test_iterate_classes
~~~

[The join](../archive_update.py) uses the committed inputs, checking for duplicates, missing rows and conflicting verdicts. In the bounds ledger, archive and transfer row numbers point into the corresponding shortlists or transfers. Orbit rows refer to the original rankings CSV, with the induction depth followed by the index of the successful version, zero for the original. The finite checks test identities and proof accounting. The unbounded inductions and size inequalities above remain mathematical dependencies.
