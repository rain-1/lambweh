# Can we check three billion answers without listing three billion proofs?

*Lambweh note 175 · [Lean sources and replay](../formal/census/README.md) · [Inventory](../results/formal/44/inventory.csv) · [Proof archive](../results/formal/44/packets.tar.gz)*

Take every closed binary lambda term costing at most 44 bits. A bit of arithmetic gives 3,392,860,908 programs. The surprising number for verification is **29,959,598**. That is how many potentially difficult applications we need to visit, even allowing open terms in the middle of a proof. We can check the rest by a structural argument.

## Question and claim

BLC charges two bits for application or abstraction and `i + 2` bits for a zero-based de Bruijn variable `i`. Write WN for existence of a finite β-reduction to a term containing no β-redex. Reduction is allowed anywhere, including beneath lambdas. There is no η rule. Negative answers rule out every β-normal form. A single infinite path would be insufficient.

Our classifier makes one explicit exception, the program

    01000110100001100110000111000000111100111010
    (λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))

Call it M. [FortyFour.lean](../formal/census/FortyFour.lean) checks its bits, closedness and size. It also proves that M reaches a lambda after exactly **16** call-by-name head contractions. [Head uniqueness](../formal/Head.lean) makes that an exact time. We still have no answer for WN(M).

The [classifier](../formal/census/All44.lean) returns `some true` for WN, `some false` for its negation and `none` for M. Invalid, open and out-of-scope encodings can also return `none`. The two claims to check are separate.

* **Correctness.** Every returned answer carries the corresponding fact about the exact source. The proof works with arbitrary candidate data.
* **Coverage.** For every closed term costing at most 44, the function returns `none` exactly when the term equals M. We deliberately exclude M. This says nothing about the impossibility of finding a proof for it.

The mathematical lemmas and the result about 16 steps use ordinary Lean kernel checking. The 45 finite checks for coverage use Lean's `native_decide`. This also trusts compiled evaluation. The [earlier classification through 33](https://github.com/rain-1/lambweh/blob/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/README.md) used kernel reduction throughout. Keep these assurance levels distinct.

## The proof that lets us skip almost everything

Let `d(t)` be the least number of leading lambdas needed to close `t`. It is the maximum free index plus one, with zero for closed terms. Work in the budget

$$
c(t)=|t|+2d(t)\le 44.
$$

This is the key to sharing proofs between apparently unrelated programs. If the same open term occurs beneath six lambdas in one argument and nine in another, we can ask about it once. There is no environment of pending substitutions here. We only open binders when checking the body of an abstraction, or separate arguments when the head is rigid.

The [decision procedure](../formal/census/Coverage.lean) uses induction on the **raw** size of its input.

1. Contract any one redex selected by `shrink` that strictly reduces raw BLC size, wherever it occurs. β-reduction cannot introduce a fresh free index. The [shrink theorem](https://github.com/rain-1/lambweh/blob/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC/Decide.lean) checks both inequalities. If `t → u`, a normalizing path from `u` works for `t`. Conversely, confluence joins `u` to any normal form reached by `t`. Thus this discretionary step preserves WN in both directions.
2. A variable is normal. An abstraction has a normal form precisely when its body does. Removing a binder saves two bits and can increase `d` by at most one.
3. For an application `f a` with variable head, WN is the conjunction of WN for `f` and `a`. No reductions in the arguments can change that head into a lambda. Each part is smaller and its free-index bound is no larger.
4. Only an application with a head redex and no strictly shrinking redex anywhere needs an external decision. Call such an application a core.

Every recursive call strictly decreases raw size even when `c` stays the same. In particular no recursive call starting at a different in-scope term can reach the 44-bit exception. An exception below the size bound would need more care. An enclosing term could depend on it.

Why is the core list complete? At each length `n` the [generator](../formal/census/Scan.lean) starts at depth `⌊(44−n)/2⌋`. At an application it tries all splits of the remaining bits into two lengths of at least two. The argument may have any shape. On the operator side it rules out a variable head, allowing a lambda only after crossing at least one application. It skips pairs whose root shrinks. By induction on the generator fuel every required term survives these filters. `Scan.complete` proves this directly for a Boolean fold. The accumulator only changes from true to false. A successful fold therefore certifies every required callback, regardless of iteration order. Duplicates could cost time but cannot hide a missing proof.

## What an external decision means

A core `t` can be checked as `λᵈ.t` for **any** `d ≥ d(t)`. The equivalence follows by applying the abstraction case repeatedly. The longest affordable closure has length 43 for odd `|t|` and 44 for even `|t|`. This parity distinction is why a 44-bit verification still needs 43-bit evidence. It is also why this trick would be unsound for weak head, where a single new lambda immediately terminates.

[Bridge.lean](../formal/census/Bridge.lean) maps the de Bruijn syntax from Lambweh's Lean branch to David Beteta's [Limb](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd). The map commutes with lifting, then substitution. Induction sends a single β-step forward and recovers a source step from any target step, including steps under binders. Apply these facts to finite paths and to absence of outgoing steps. This proves `BLC.WN t ↔ Limb.Trap.HasNormalForm (castTerm t)`.

[Packets.lean](../formal/census/Packets.lean) stores a term, a Boolean and a proof that the Boolean is true precisely when the term has a normal form. A hash lookup can suggest a theorem. Transport requires equality of the entire parsed tree with the requested closure. Even a bad index cannot substitute a theorem about a different term. The [negative controls](../formal/census/Controls.lean) deliberately misfile one theorem and remove a required divergence proof.

The search first tries a bounded normalization, then looks for a certificate at minimum closure, tries a longer bounded normalization, and finally checks the parity-padded closure. A limit hit never gives a negative result. [Binary.lean](../formal/census/Binary.lean) and [Codec.lean](../formal/census/Codec.lean) check the encoder length, decoding with arbitrary suffix, closed input round trip and the meaning of returned answers.

## Measured work

| Outcome in the generated core set | Count |
|---|---:|
| Short normalization check | 28,310,723 |
| Longer normalization check | 109,556 |
| Normalization using a certificate | 6,985 |
| Divergence using a certificate | 1,532,333 |
| Explicit exception | 1 |
| Total | 29,959,598 |

The [per-size inventory](../results/formal/44/inventory.csv) combines generation counts with the final proof files. The first budget is 32 recursive levels with a 160-node guard after head steps. The second uses depth 500, 4,096 total visits and a 1,024-node guard. Those numbers tune throughput. Coverage is checked again after search and does not assume these counts or the legacy database.

For a separate census comparison, the number of terms `C(n,d)` allowed at depth `d` is zero for `n < 2`. Otherwise it is the sum of the indicator `2 ≤ n < d+2`, `C(n−2,d+1)` and all products `C(i,d) C(n−2−i,d)` for `2 ≤ i ≤ n−4`. This counts the three disjoint syntax constructors. [inventory.py](../formal/census/inventory.py) uses that recurrence. These totals describe the run. The Lean theorem quantifies over syntax directly and does not prove this arithmetic table.

| Exact length | Closed | Has a normal form | No normal form | Open |
|---|---:|---:|---:|---:|
| [43](../results/formal/44/summary43.json) | 840,914,719 | 837,753,659 | 3,161,060 | 0 |
| [44](../results/formal/44/summary44.json) | 1,573,331,752 | 1,567,074,167 | 6,257,584 | 1 |

## Where independent replay mattered

David's [43-bit report](https://github.com/bVidDa/Limb/blob/master/docs/BLC43.md) and [holdout dossier](https://github.com/bVidDa/Limb/blob/master/docs/HOLDOUT_44.md) describe the same frontier. We reused the proved checkers. Our addition is the link from search results to a single classifier with a quantified coverage theorem, covering the positive side as well.

* In a fresh run at exactly 44 bits, the first census gave 6,257,582 negative certificates and **three** open programs. [Two short certificates](../results/formal/44/two.certs) close the extras. On the first, contract at the root and then the operator, and run control-flow analysis with depth three, one stack frame and forwarding disabled. The second uses Limb's counter-loop proof. All negative source keys were checked against the earlier Lambweh index.
* At 43 bits that search left four. The [extra proofs](../results/formal/44/four.certs) include two [composition programs](25-composition.md) for which the older [Limb v1.1.0](https://github.com/bVidDa/Limb/tree/adc934cf3c4ca15b0e317de266de85fe8b658e6f) succeeded after the newer search failed. One uses an ordinary safe table and one an indexed marking after a root step. Both pass the newer verifier. This is a reason to preserve regression inputs and witnesses when improving search. We have not isolated which change in search lost them.
* One accepted proof in the original 43-bit batch was for a **41-bit** term. Counting accepted lines missed the discrepancy. Checking the actual keys caught it. The [replacement](../results/formal/44/wrapper.cert) retains the outer lambda and requires its body. A separate path-format issue in relay certificates was caught by Lean. [Two small changes for Limb](../formal/census/limb-serialization.patch) address the observed cases without changing its trusted definitions.

## Proof size and replay time can disagree

For the 43-bit program `0100010110101000000110010101011101101010110`, a [candidate with counter rules](../results/formal/44/slow.cert) took longer than 20 seconds in an isolated replay. We stopped it without obtaining a verdict. A [safe marking table for the same term](../results/formal/44/quick.cert) passed the same verifier in about 3 milliseconds including process startup on kbld.uk. This is a single timing observation. The short check supplies the proof. The timeout says nothing about validity. The archive uses the faster census witness. Keeping multiple proofs for a term can make the difference between a practical replay and a stalled batch.

The last difficult positive case led to a different kind of compression. [Fourteen contractions expose five twos](176-five-twos.md) explains how to prove a result of size exponential in 65,536 without constructing its body.

The 44-bit mystery remains mathematically open. This verification makes it possible to work on that one program while keeping a replayable proof of the scope of the remaining question.
