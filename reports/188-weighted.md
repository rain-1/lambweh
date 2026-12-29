# Counting binder crossings and sharing head reductions

*Lambweh note 188 · [Evaluator](../weighted_size.py) · [Replay](../weighted_replay.py) · [Exact counts](../results/halting/weighted.csv) · [Tests](../test_weighted_size.py)*

[Note 164](164-lazy-halt.md) proved that 177 closed programs have full β-normal forms. The [original ledger](../results/halting/normal.csv) gives exact lengths and reduction counts for 82. The method below supplies **all 95 missing pairs**. For example, take the 50-bit source in data row 96.

    01000101100110100011000000111001100110011100111010

Its normal form has approximately $4.59135 \times 10^{685}$ BLC bits. Getting there takes approximately $3.92966 \times 10^{683}$ normal-order β contractions. The CSV gives both integers in full. These are measurements of an already established halt.

## Why the same variable can have two prices

Count full leftmost-outermost reduction, including under lambdas, without η. Measure the unshared output tree and count every contraction in the unshared run. In Lambweh's zero-based de Bruijn syntax a variable $i$ costs $2+i$ bits. Pay two bits per node, then one per binder strictly between each variable and its binding lambda.

The evaluator in note 164 can forget which free variable it sees. For sizes, $\lambda x.\lambda y.x$ and $\lambda x.\lambda y.y$ show what goes wrong. Opening the two binders leaves the identical rigid symbol, but the terms cost seven and six bits. [Church Growth note 476](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/476-weights.md) showed how to pay for each crossing by following surviving occurrences backwards. Here we also share the work of exposing a head and count the contractions that sharing skips.

## Claim and algorithm

On a closed source, if `weighted` returns a pair, it is the exact normal-form bit length and normal-order β count. A limit gives no verdict.

Intern identical syntax. Internally, unopened bound variables use positive indices and all free rigid variables use 0. For the proof only, distinguish each rigid occurrence **by its position in the input of the current call**. Copy its label when substituting. Changing rigid labels cannot change the next redex, since a rigid variable can never become an abstraction. We open a lambda with a rigid variable only when reading it back with no pending argument. A later call applying that lambda uses its original body.

For a term $v$, `profile(v)` returns $(b,n,w)$ with three invariants.

* $b$ counts bits in the full normal form. Charge each free occurrence two bits plus its depth in lambdas inside this result.
* $n$ counts normal-order contractions.
* $w$ assigns each rigid position of $v$ the number of copies of its label surviving in that normal form. Missing weights are zero.

**Exposing a head.** Cache `head(v)` as a pair $(h,k)$ consisting of an abstraction or rigid spine with its operands still pending, and the number of contractions to get there. Variables and lambdas cost zero contractions. For $f\,a$, expose $f$. If its head is rigid, append $a$ and keep the count. If it is $\lambda u$, substitute the unevaluated $a$ into $u$ and expose the result. Add the two counts and one for the contraction. These are precisely the initial steps of full normal order. A cache hit contributes the full count each time.

**Tracing a substitution backwards.** Given weights on $u[a/d]$, `pull` splits them between $u$ and $a$. At a replaced occurrence of index $d$, transfer the entire local weight tree to $a$. Keep unaffected rigid positions with $u$. Under a lambda increment $d$. At an application preserve the two body branches and add the two contributions to $a$ pointwise. By induction on $u$ this counts every surviving copy once, including zero copies of erased arguments. The argument has no free positive indices, so inserting it beneath binders cannot capture anything.

**Sharing a head calculation.** Cache `back(v,w)` by both the original term and the weights requested on its exposed head. If the head did no work, return the weights unchanged. For an application with a rigid operator, pass the left weights back through the operator and keep the right weights. In the contracting case, first trace back through the computation on $u[a/1]$. Split that result with `pull`. Put the body weights under a lambda and trace back through the operator. Put the argument weights on the right. Induction on the completed head computation shows that each returned weight is the sum over its descendants. Different uses of the same head may ask for different descendants, which explains the second cache key.

**Reading back.** After exposing $h$, compute weights on $h$ as follows, then send them through `back` to the input.

1. For a rigid variable take two bits, weight one and $k$ steps.
2. For a rigid-headed application recursively profile its two children. Add their bit lengths plus two, add their counts plus $k$, and pair their weights. The operator is already a rigid spine, so reading it cannot contract a head redex a second time.
3. For an abstraction with body $u$, profile $u[0/1]$ to get $(b,n,w)$. Split $w$ by `pull` into old rigid occurrences and those supplied by the new binder. If the old weights total $W$, return

$$
   \text{bits}=2+b+W,\qquad \text{steps}=k+n .
$$

Only old occurrences cross the new binder. Fresh occurrences now refer to it, and all intervening lambdas deeper in the body have already been paid for. Discard the fresh weights and keep the old ones under the lambda.

This proves the three invariants by induction on completed readbacks. At the closed root there are no external charges left. In particular the proof never needs a normal form with distinct names or a materialized sequence of all the contractions.

## Replay and limits

| Successful method in replay order | Previously measured | Newly measured |
|---|---:|---:|
| Weighted, 35,000 syntax slots and 200,000 weight branches | 80 | 88 |
| Weighted, 260,000 syntax slots and 700,000 weight branches | 1 | 7 |
| Existing stack evaluator, 400,000 entries | 1 | 0 |

The weighted evaluator alone gives 176 pairs. The fallback handles the known 84-bit output with a 541-digit step count from note 164. All 82 old pairs agree. The [older tree evaluator](../normal_size.py) independently completes 98 cases at 35,000 syntax slots, including 20 newly measured pairs, with no disagreements. Storage and time budgets differ between methods. This comparison measures coverage. The proof above is a mathematical argument and the runs are computational checks, without Lean verification.

~~~sh
python3 -BO -m unittest -v test_weighted_size
python3 -BO weighted_replay.py > /tmp/weighted.csv
diff -u results/halting/weighted.csv /tmp/weighted.csv
~~~

On Python 3.15.3 the tests compared both quantities with 6,060 literal small-step normalizations through 22 bits that finished in fewer than 80 steps. They also cover erasure, binder depths, resource failure and the 47-bit example from note 164. The replay uses recursion limit 10,000. In the new CSV `previous` indicates an existing pair in the original ledger and `tree_check` records the separate tree comparison.

**Does this settle any open programs?** The [pilot](../weighted_screen.py) screened 44-A and the original full-unknown inputs from the [archived frontier](../results/rankings/) from the earlier multiset search, excluding [45-B](184-infinite-prefix.md). With four workers and a requested 15 ms of CPU time per input it returned **zero new halts on 8,207 distinct sources**. With the six `results/rankings/remaining45.csv` through `remaining50.csv` files present, run `python3 -BO weighted_screen.py` on Linux. Timed results depend on the machine. The pilot supplies no evidence of divergence for an individual cutoff. The technique saves work when the same computations recur. It does not by itself prove that an ever-changing family of calls terminates.
