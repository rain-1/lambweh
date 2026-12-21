# Three programs, sixteen steps, three different answers

*Lambweh note 141 · A small benchmark drawn from the closed and Church Growth censuses*

Take the [44-bit holdout](inside-44.md). Keep everything except the innermost expression fixed.

$$
(\lambda x.x\,x)\,(\lambda x.x\,(x\,(\lambda y.x\,(\lambda z\,w.\ \square))))
$$

All three of these fillings give 44 bits. Count call-by-name β contractions to the first lambda, then count full leftmost-outermost β contractions from the original source, including those initial steps. No η steps.

| Filling | Flipped bits from the original, one-based | To first lambda | Full normalization |
|---|---|---:|---|
| $y\,(\lambda v.y)$ | 39, 42 | 16 | 22 steps, 23 output bits |
| $y\,(w\,z)$ | 41, 42 | 16 | Diverges |
| $y\,(z\,w)$ | None | 16 | Open |

The first result is $\lambda a\,b\,c\,d\,e.c\,(\lambda f.c)$. The second reverses a single application in the mystery. The two measured head costs match the original exactly. These are comparison cases for a prover that claims to understand this program. Guessing from either neighbour would be unsafe.

## Why two flips?

Every BLC syntax tree has an odd number of zero bits. A variable contributes one, a lambda contributes two, and an application contributes one in addition to those of its two children. Structural induction gives the parity. A single bit flip changes it. Two flips are therefore the minimum possible at fixed length, whenever valid distance-two terms exist. This statement concerns the raw encoding. A small edit can change the whole parse.

[The 51 neighbours](../results/near44.csv) exhaust the closed terms among all $\binom{44}{2}=946$ pairs of flips. All 51 have both closed answers in the archived index.

| Weak head | Full | Count | Always returns a Church numeral on Church inputs |
|---|---|---:|---:|
| Diverges | Diverges | 16 | 0 |
| Halts | Diverges | 9 | 0 |
| Halts | Halts | 26 | 4 |

The four numerical programs normalize to the identity twice, Church two and Church one, respectively, in file order. They are four encodings with only three distinct β-normal forms. The Church column asks for a literal numeral on **every** Church numeral input including zero. A negative answer need not indicate divergence.

## Keep the parse fixed instead

In [a second panel](../results/cores44.csv), keep the filling of the form $a\,(b\,c)$ with $a,b,c$ chosen among $w,z,y,x$ at indices 0,1,2,3. Each variable costs its index plus two bits. Holding size fixed forces the three indices to sum to three, giving exactly ten ordered triples. The `variant` column spells the three variables in order.

Five diverge at weak head. Of the five that return a lambda, three diverge under full normalization, the original remains open, and just **one** normalizes. That one is $z\,(w\,y)$. It takes 12 steps to weak head and **6,138** to produce a **52,326-bit** normal form. All ten fail universal numericality.

## How to reuse the panels

Run every technique independently on all variants within a fixed budget. Count solved cases and record which changes break each technique. Keep an entire related family together when splitting training and evaluation inputs. Otherwise a single proof learned from one source can show up repeatedly on the evaluation side.

[The generator](../neighbours.py) accepts any closed source through 44 bits. It joins the [closed and optional Church indexes](76-lookup.md), with separate bounded counters for head cost, normal-order cost and unshared output size. Each blank cost means unavailable or inapplicable. The checker compares completed measurements here against direct head evaluation and a second substitution-based normalizer. Divergence and universal numericality are inherited from the project ledgers. This is an experimental dataset with no independent formal verification.

    python3 build_church.py ../church-growth
    python3 neighbours.py > /tmp/near44.csv
    python3 neighbours.py --cores > /tmp/cores44.csv
    cmp /tmp/near44.csv results/near44.csv
    cmp /tmp/cores44.csv results/cores44.csv
    python3 -m unittest test_neighbours

Without the Church companion, use the same generator for closed answers alone. The tests then skip comparison of the two Church fields. Preserve the leading zeros when importing BLC strings. The published panels were generated on tiamat when goblin was unreachable.
