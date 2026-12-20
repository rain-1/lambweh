# The 68 holdouts and a strict hierarchy of probes

A single change deep inside a lambda forces a third test, however large we make the table. The two examples differ by only five bits. They helped uncover two independent ways a proof can be hard.

We use closed untyped terms, weak head, call by name, stopping at an unapplied lambda. We measure proofs directly at the root, without preliminary reduction. In the [finite chains of note 79](79-probe-order.md), application A is monotone in each argument, with constant rows 0 and ⊤ there. Every lambda has a positive label f satisfying B(q)≤A(f,q) for every argument label q, with the least such label chosen. This bounds each instantiated body. Induction on a finite return derivation bounds its positive result by the starting label, so zero proves divergence. Other labels give no verdict. A probe is the last position of a constant run below ⊤ in any positive row. Count the union of those positions.

## What the 68 were

Of 12,000 ledger divergers, the seven tables in [note 77](77-mix.md) proved 3,653. Exactly 68 of these have no proof in the [entire one-probe family](78-single-probe.md). Their divergence was already known. The open question was the cost of proving it.

| Minimum probes | Minimum labels | Programs |
|---:|---:|---:|
| 2 | 4 | 66 |
| 2 | 5 | 1 |
| 3 | 5 | 1 |

[Every input and its certificate](../results/probes/holdouts.csv). A column lists outputs in increasing operator order. The first 66 use the default height-two table. We tested the smaller label budgets even with every argument available as a probe. Each displayed pair of minima can be attained simultaneously.

## The two last terms

Write D = λx.x x, K(U) = λz.U for fresh z and

    T(M) = (λx.x (x K(M) x)) D.

Read applications left-associatively. Compare

    010001100101100000000110101000011010       M = λb c.c c
    01000110010110000000011001110101000011010  M = λb c.c (b c).

Both require five labels. The second requires three probes. The following proof uses only inequalities, so it covers every finite size at once.

Write juxtaposition of labels for A. Let δ,m,p be the labels of D,M,K(M). All three are positive. Put y=δp and z=yδ. A zero proof of T forces δz=0 by the outer lambda bound. The three inner lambda shapes give

    δq ≥ qq          pq ≥ m          mq > 0    for every q.

The last inequality holds because M returns a lambda after one argument. Consequently

* y≥pp≥m, so z≥mδ>0.
* δm≥mm>0 while δz=0, hence z<m.
* pδ≥m>z=yδ implies p>y.
* If p=⊤ then y≥pp=⊤, impossible.

We have forced **0 < z < m ≤ y < p < ⊤**, at least five distinct labels.

For the second M there is one more inequality. Applying M to p and then δ gives

    (mp)δ ≥ δ(pδ) ≥ δm.

Since m≤p, we have mp≤pp≤y. Therefore δm≤(mp)δ≤yδ=z. In the single positive row δ we now see

    δz = 0 < δm ≤ z < m ≤ δp = y < ⊤.

Three distinct finite outputs force three different run ends. Adding labels while retaining two probes cannot work.

Here are matching upper bounds. Both tables use labels 0,1,2,3,⊤ with ⊤=4. For f in 1,2,3 and q≤3 use A(f,q)=max(f−1,s(q)), and put A(f,4)=4. Use the usual absorbing rows.

| Term | s(0),s(1),s(2),s(3) | Probes | δ,m,p,y,z |
|---|---|---|---|
| First | 0,0,2,2 | 1,3 | 1,2,3,2,1 |
| Second | 0,0,1,2 | 1,2,3 | 1,2,3,2,1 |

In each case the outer lambda has label 1 and applying it to D gives zero. The first term fails every one-probe proof by the counter criterion. At counter d the argument D costs d. To get zero the outer lambda must cost 1. Its body needs x to accept the result of x K(M) x, but K(M) costs d+2, already exceeding d at the first inner application. The [replay](../probe_bench.py) evaluates every argument column on both terms and on the other 66.

## Every level is necessary

For k≥1 let P be D wrapped in k−1 unused lambdas. Put

    Tₖ = (λx.x (x (… (x P)…))) D         with k occurrences of x.

**Exactly k probes and k+2 labels are necessary and sufficient.** Let p be P's label, δ the label of D, and R(q)=δq. A zero proof implies Rᵏ(p)=0 by the outer lambda bound. Since R(q)≥qq, each application to an unused wrapper yields at least the label inside the wrapper. Monotonicity then gives Rⁱ(p)>0 for i<k. Also p<⊤ since R(⊤)≥⊤⊤=⊤.

The entire sequence from p to zero must strictly decrease. Any nondecreasing adjacent pair would remain nondecreasing under iteration and prevent the first zero. The k outputs are distinct finite entries in row δ. The starting label adds one more distinct finite label, and ⊤ gives the last.

For sufficiency use the default height-k table A(f,q)=max(f−1,q−1) on intermediate f and finite q, with ⊤ on a top argument. D has label 1 and P has label k. Starting at k, applying any finite positive q as operator k times yields q−1. For q=0 the result is 0. Thus the outer lambda qualifies for 1, and its application to D gets zero. The terms have length 6k+18 bits. For instance, the 36-bit witness `010001100110011000000001101000011010` requires three probes.

## An extra probe can save arbitrarily many labels

Four ledger cases already provable with one probe fell from five labels to four with a second probe. One of them is `010001101000010101000011001100110101010`. Their common four-label model inspired the following family.

Let Ω=D D, L=λa b.a, and Uₙ be D wrapped in n unused lambdas, then applied to n copies of D. Take

    (L Ω Ω) Uₙ      for n≥2.

Under [the one-probe counter](78-single-probe.md), D costs d and Ω costs d−1. L costs d+2, so L Ω Ω costs d. Uₙ rises to d+n and falls back to d. The whole term costs d−1. Only d=1 succeeds, with peak n+1 and exact minimum n+3 labels.

Now use probes 0,1 with columns (0,0,1,3) and (0,0,2,3). Higher arguments give ⊤=3 on positive rows. D has label 1 and Ω gets zero. L has label 2, which drops to 1 and then 0 on the two zero arguments. The absorbing operator skips Uₙ entirely. Four labels suffice for every n.

Three cannot suffice. With labels 0,1,⊤ the only intermediate row can have two finite runs only by taking values 0 then 1. If its zero run ends at argument 0, no application of positive closed children gets zero. If it ends at 1, the last entry must be 1. In the all-top environment every variable and application then gets top, and a lambda also gets top since the body at top exceeds 1. The remaining possibilities have at most one probe and are already excluded. Thus the gap is unbounded, even among programs already provable at one probe.

## Measured coverage

[Panel summaries and selected tables](../results/probes/bench.json). Columns are cumulative except for the last, which counts additional cases beyond one probe using only six tables chosen on the ledger.

| Panel | One probe | At most two | Additional from six |
|---|---:|---:|---:|
| [12,000 ledger divergers](../results/probes/ledger.csv) | 5,877 | 7,998 | 1,714 |
| [4,751 diverging 42-bit filter survivors](../results/probes/42.csv) | 553 | 1,326 | 452 |
| [2,110 mixed spines over 46 bits](../results/probes/mixed.csv) | 943 | 1,290 | 288 |

Among the 2,121 additional ledger proofs the exact label minima at two probes are 1,338 at four labels, 676 at five, 103 at six and four at seven. The 42-bit additions split 456, 297 and 20 at four, five and six. Mixed inputs have unknown total divergence count. No method contradicted the 1,232 ledger halts, 148 filter halts or 225 observed mixed halts.

### Can more probes buy a smaller table?

For **every success in the at-most-two column**, we also [minimized the label count without a probe cap](../results/probes/unrestricted.json). At size n we can allow n probes, so this is a finite sequence of queries. On three labels there is only one intermediate row with at most two finite runs. That observation already rules out a third probe saving anything at size three.

We found eight improvements on the ledger, one at 42 bits and two on the mixed panel. All eleven attain their absolute label minimum with three probes. The standout is `01000101000101001010110001001101000011010`. It has no one-probe proof. Its two incomparable optima are **two probes with six labels** and **three probes with four labels**. No number of probes gets it down to three labels. Conversely all four seven-label ledger cases still need seven after the cap is removed.

This last experiment concerns only terms with an existing proof at one or two probes. It leaves open how many of the remaining programs a higher probe budget would admit.

### Reusing the tables

We selected six tables greedily, maximizing additional coverage among two-probe tables with at most five labels on the ledger alone. Their first-match gains on the ledger were 747, 437, 240, 124, 85 and 81. On the 42-bit panel the second table added zero, while the third added 346. These measurements depend on order. We make no claim of an optimal schedule.

[Scheme Specialization Lab](77-mix.md) generated [the executable six-table policy](../results/probes/policy.scm). On a closed tree it returns the first successful table number starting at 1, or false. It agreed with Python on all 20,241 inputs including controls. [The Python portfolio](../tactics.py) uses the six tables after one probe. The optional SMT stage can synthesize new tables at two and three probes. Its operational limits can leave a goal unknown.

## Reproduction and limits

```sh
python3 probe_bench.py                      # replay archived positive proofs
python3 -m unittest test_probe_order
python3 probe_bench.py --discover           # recompute coverage and minimum sizes
python3 probe_bench.py --audit              # also solve small winners independently
python3 probe_sizes.py                      # remove probe cap when minimizing labels
python3 specialize/probes.py ../scheme-specialization-lab
```

Discovery, the extra size checks and the solver tests use Z3. For the last command use the lab revision and Chez setup in [note 77](77-mix.md#replay). The CSV certificate field indexes the corresponding JSON array from zero. Blank minima mean no proof in the indicated family. A blank certificate with a one-probe minimum uses [counter replay](../single_probe.py).

The general [order theorem](79-probe-order.md) gives a finite search for any fixed probe budget. Negative and minimum claims in the measurements rely on the solver and the small-table enumeration. Replaying a positive certificate alone establishes divergence. The mathematical arguments here have no machine formalization. All lower bounds concern this particular family of interpretations on the original syntax. Taking even a short reduction prefix or changing proof systems can change the difficulty.
