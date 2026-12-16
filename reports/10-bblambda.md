# Counting normal forms without writing them down

*Lambweh note 10 · 16 December 2026 · BBλ(42) pilot*

The public [BBλ holdout sheet, 42-bit tab](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit#gid=1544675322) gave us an external test. Our snapshot had 435 entries, 93 marked halting, 229 marked divergent, 109 blank, three under investigation and one marked “Gave up”. We selected the latter 113 by status. We obtained **36 full normalizations and 36 proofs of non-normalization**. The other 41 are unclassified by this pilot.

These are proposed results for review. The snapshot is a record of a public collaboration. Entries may already have solutions elsewhere or may change after our download. The list alone does not prove exhaustive coverage or the value of BBλ(42). We make no priority claim. No entries were edited.

## Why the score changes

[BusyBeaverWiki](https://wiki.bbchallenge.org/w/index.php?title=Lambda_Calculus&oldid=12604) uses the **bit length of the entire beta-normal form** of a closed input of exactly n bits. Our earlier census counted call-by-name beta steps to the first unapplied lambda. The two experiments share the same input encoding. Write index zero as 10, index one as 110 and so on. A lambda costs two bits in addition to its body. An application costs two in addition to both children. No eta contraction and no discount for shared occurrences.

Weak-head divergence precludes a beta-normal form by standardization. A weak-head halt still leaves work. For example λx.Ω halts immediately by the old convention and has no normal form. Conversely a finite beta reduction to a redex-free term suffices to score an input, even if some other reduction order diverges. Confluence makes the resulting size unique.

The [41-bit sheet](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit) credits 2014MELO03 for #78, our 41-bit time champion. We checked it independently. It takes 19,945,032,665,873 head steps and returns **I**, just four bits. The 40-bit champion agrees with the term on the wiki credited to mxdys and racheline. Three subjects of [note 9](09-seven.md) also appear with earlier community proofs by 2014MELO03 at 41-bit IDs 39, 57 and 79. The last is the triangular recurrence.

## A small review set

IDs hereafter refer to the 42-bit sheet and are the numbers in column A, not worksheet row numbers. The [JSON file](../results/bb42.json) contains every encoding, original status, exact integer or enclosure, and proof data. Null means open in this pilot.

| ID | Result | Check |
|---:|---|---|
| 86, 214 | No normal form | One common induction below |
| 123 | 363,368,718 bits | 23,002,960 leftmost-outermost steps |
| 131 | 352 bits | 24,888,722,867 leftmost-outermost steps |
| 239 | 654,560,128 bits | 25,706,927 leftmost-outermost steps |
| 74 | Size has 467 decimal digits | 168 cached maps |
| 250 | Size has 683 decimal digits | 105 cached maps |
| 251 | Size has 535,167,167 decimal digits | 322 cached maps |

The [sheet README](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit) requests more evidence for #214 and #239. Their rows already contain suggestions attributed to Wayne Linnen and discussion by Δ⁵. The following gives a compact argument for the former and reproducible calculations for the latter.

## A hand proof for #86 and #214

Let I = λz.z, K t = λz.t with fresh z, P(t) = λy.y I t and F = λx.x x P(x). Here P(t) and K t are syntax abbreviations, with the parameter filled in. Set A = K F. After their first step #86 is F A F and #214 is F (F A). Both must first expose a lambda from F A. In the second case the next step puts F A at the head.

Write X₀ = A and Xₙ₊₁ = P(Xₙ). Two little identities hold for any closed t.

    P(t) P(t) → P(t) I t → I I t t → I t t → t t
    X₀ X₀ → F

Consequently Xₙ Xₙ reaches F in 4n+1 head steps with any suffix unchanged. Each round

    F Xₙ → Xₙ Xₙ Xₙ₊₁ →* F Xₙ₊₁

costs exactly 4n+2 steps. This proves infinite head reduction. It also shows why checking for a literal cycle alone can miss the proof.

## Why #239 is small enough to check

Take T = λa b.a ((a (a b)) (λc.b)). The input is (λa.a (a a)) T, encoded as `010001100110100000011100101110011101000110`. The two initial beta steps only expose a lambda. What remains determines its entire score.

[normal_size.py](../normal_size.py) implements two full normal-order calculations. The first interns de Bruijn trees. The second uses closures, environments of suspensions, and variable levels. Neither needs the unrolled output. Both run for #123, #131 and #239 in the default replay.

For the tree calculation, head-reduce the operator before contracting any application. When the head is a variable, stop head reduction and normalize its arguments. For a lambda, normalize the body. The call at a variable i returns (i+2,0). At a lambda or a neutral application add two bits to the sum of child sizes. The step count is the number of head contractions just performed plus all remaining child costs. For a neutral application the reduced operator spine is already head-stable, so its head cost cannot be counted twice. A memoized result contributes its **whole** size and cost on each use.

In the closure calculation, looking up a bound parameter forces its suspension. To normalize under a lambda in a context of depth d, introduce a rigid variable at level d. A rigid variable of level j seen at depth e has zero-based index e−1−j, hence costs e−j+1 bits. Charge two for each argument on its spine plus the cost of normalizing that argument. The two recurrences follow the leftmost-outermost reduction by induction on successful calls. The first uses explicit index lifting. The second never substitutes a syntax tree.

## A general size theorem for much larger outputs

The key observation is that once a variable is rigid, its applications can never create a beta redex at their head. A **neutral** is a variable applied to zero or more normal arguments. We can forget its syntax provided we remember two integers.

* b is its BLC size in the current context.
* r is the number of variable occurrences referring outside the neutral, counting multiplicity. Variables bound by lambdas internal to its arguments are excluded.

Moving a neutral under one new binder, without capture, sends (b,r) to (b+r,r). For example u (λx.x) costs eight bits with u at index zero. Under one new binder it costs nine. Counting every variable in the term as free would give ten.

A value is either such a neutral or a lambda body with an environment of values for its free variables. Replace each neutral leaf by an independent hole. This gives a **shape**. There are two operations on shapes, application and readback. Readback means obtaining the whole normal form. Each operation is partial.

**Claim.** On every successful finite derivation the output shape depends only on the input shapes. For every resulting neutral slot, or for the entire readback, the size and free count are

    B = c + Σ (mᵢ bᵢ + hᵢ rᵢ)
    R =     Σ  mᵢ rᵢ.

All coefficients are nonnegative integers. In a template for the output, mᵢ counts copies of hole i and hᵢ sums the numbers of additional binders above these copies. The constant c accounts for syntax introduced within the template.

**Proof.** Work by induction over the completed calls. A variable selects an environment entry. A lambda captures entries. Applying a closure evaluates its body in the extended environment. Each operation selects, copies, drops or composes templates. A neutral applied to an argument first reads back that argument and then forms a neutral application. This adds two bits and sums the two profiles. It cannot branch on the identity of the rigid head.

For composition, if hole i of an outer template contains an inner template with coefficients cᵢ, mᵢⱼ and hᵢⱼ, the new coefficients are

    c′  = c + Σᵢ mᵢ cᵢ
    m′ⱼ = Σᵢ mᵢ mᵢⱼ
    h′ⱼ = Σᵢ (mᵢ hᵢⱼ + hᵢ mᵢⱼ).

The last line counts binders on both portions of the path to a copy. For readback of a closure use one additional hole * for the fresh variable in the body. On closing the binder, set

    c′ = 2 + c + 2m_* + h_*
    m′ᵢ = mᵢ,    h′ᵢ = hᵢ + mᵢ    for each old hole i.

The new variable starts at size two and becomes bound. All old holes move one level deeper. These rules also establish R because the only free occurrences left in a finished template come from its input holes. This completes the induction.

To see that the derivation witnesses normalization, interpret closures by simultaneous capture-avoiding substitution. Evaluating the function and operand to values is a permitted sequence of beta contractions, including contractions inside arguments. An application to a closure then contracts a beta redex. An application to a neutral remains neutral after readback of its argument. Closing a fresh variable normalizes the body of a lambda. By induction a successful root readback therefore constructs a finite reduction to a normal form. Compiling any one shape rule using formal holes works for every coherent instantiation because no branch consults b or r. Memoization uses only completed rules. A divergent argument that might have been erased can make this procedure fail. Such failure is always inconclusive. ∎

### Two implementations and a large integer

[neutral.py](../neutral.py) implements the coefficient equations. [sample_size.py](../sample_size.py) implements a separate numerical calculation. It evaluates operations on zero and the coordinate basis and obtains the affine map by differences. Under a binder it probes the fresh variable with sizes two and three, both with free count one. The change in body size is the number of occurrences bound here. Subtract this from the body free count. The fictitious input three is an arithmetic probe, with correctness supplied by the affine theorem.

For 35 cases both implementations return the same exact integer. For #251 the program is

    (λa.a (a a)) (λa.a (λb c.a (b (b c)))).

The integer giving its size would take over half a billion decimal characters. The first implementation evaluates the nonnegative operations with outward rounding, using [digits.py](../digits.py). If the stored lower and upper significands are L and U, the size lies in

    [L × 10^535167107, U × 10^535167107].

Both endpoints have 535,167,167 digits. The replay also checks that the 90-digit enclosure is inside the 60-digit one. The last 20 decimal places are `00920925041742482254`, independently reproduced by the numerical implementation modulo 10²⁰. The residue checks arithmetic, not the digit count. No full expansion is claimed.

## Other non-normalization proofs

The remaining 34 divergence claims are sufficient conditions for weak-head divergence. Standardization then gives the desired conclusion. The checker uses the following hypotheses.

* **15 finite algebras.** The stored tables give positive labels to lambdas, possibly depending on their free variables, and make application monotone in its first operand. Substituting the operand label into a lambda body yields a label below the application label. Induct on a hypothetical finite call-by-name evaluation in an environment of suspensions. The function returns a lambda below the function label. Bind the operand with its suspended label, apply induction to the body, then use the table inequality and monotonicity. A positive return label below the root zero is forbidden. [algebra.py](../algebra.py) checks the tables exhaustively.
* **13 weight proofs.** Each bound occurrence must have more applications than intervening lambdas on its path from its binder's body. Variables weigh zero. A lambda adds one. Application subtracts one from the larger child weight with a floor of zero. In (λx.M) A each inserted copy contributes at most w(A)−1 to the maximum at the root of M. Unchanged leaves and zero floors contribute at most w(M). Thus weight cannot increase, even with trailing arguments. Closed substitution preserves the path condition. A closed zero-weight term cannot be a lambda.
* **5 flow proofs.** [flow.py](../flow.py) computes a finite overestimate of the closures that can return at each site. [check_flow.py](../check_flow.py) checks that lambdas are included, variable sites include their addresses, and every possible call propagates its argument to the binding and its body result to the call site. Induction on a finite return derivation puts the return value in these sets. An empty root set after closure rules out a return.
* **1 productive prefix.** Mark variables good, applications of good terms good, and lambdas good if the body begins with two good terms applied to one another, allowing arbitrary trailing arguments. Substitution of a good term preserves goodness by structural induction. A good closed function applied to a good argument exposes another such application prefix after one step. Earlier simplifications are beta contractions. A reduct with no normal form rules out a normal form of the original by confluence.

## Reproduction and review

Use Python 3.10+ with no third-party packages. Run from the project root. All research computations in this pilot ran on goblin.

    python3 bb42.py 86 123 131 214 239 251
    python3 bb42.py
    python3 -m unittest test_bb42

To compare term identities, download the [42-bit CSV](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/export?format=csv&gid=1544675322) and run `python3 bb42.py --csv bb42.csv`. We checked both notation columns independently for all 435 inputs. The snapshot digest in the JSON is for the original CSV bytes. The public sheet can change. Replay does not require network access. A new input can be tried with `python3 bb42.py --term BITS`, adding `--interval` for very large sizes.

**One discrepancy outside the pilot.** In the snapshot, 42-bit #2 is marked divergent while the adjacent note identifies a normalizing example. The term is λa.(λb.b b b a) T where T = λb c.b (b (c b)). The four calculations give 4,186,155,666 bits, and both direct normalizers give 113,299,035 normal-order steps. This looks like a status inconsistency. We used beta reduction throughout. Eta equivalence alone would not justify an exact size. This row contributes nothing to the 72. Its encoding and the 41-bit time champion are regression tests in [test_bb42.py](../test_bb42.py).

### Where to invest next

Among the 41 remaining entries, 33 already returned a lambda in our initial head run. Start with a proof of divergence **under** a binder or inside a rigid argument. Record a path consisting of weak-head steps, descents into a returned lambda with a fresh rigid variable, and descents into arguments of a rigid head. Each step preserves the necessity of a full normal form. A certified head divergence at the endpoint then suffices. Substituting an arbitrary closed function for the rigid variable would be unsound.

A useful next milestone is a small independently checked proof language for neutral templates. The cost of finding a proof and the cost of checking it should be measured separately. The [blam project](https://github.com/a9lim/blam) already has Lean infrastructure for BLC certificates and an independently implemented census. Compatibility is worth investigating before building another formal theory. Our proofs currently rely on mathematical arguments and Python implementations. Neither community acceptance nor proof-assistant verification is implied.
