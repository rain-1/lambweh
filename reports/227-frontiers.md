# Five full questions left at 46 bits

*Lambweh note 227 · [Five programs](../results/round219/remaining46_227.csv) · [Decisions including transfers](../results/round219/hits227.csv) · [Read-only replay](../replay227.sh)*

**Case 3 diverges before its first lambda. Case 14 reaches a head normal form with an infinite branch below it.** Of the remaining five, only case 32 is unresolved at weak head. This last statement concerns the full holdouts only.

| Specialist | Original row | Weak head | Full β-normalization |
|---:|---:|---|---|
| 1 | 1 | Lambda | Open, [44-A](../VERIFICATION.md#44-bits) under a binder |
| 3 | 15 | Diverges | [Strict comparison](226-three.md) rules it out |
| 13 | 47 | Lambda | Open |
| 14 | 48 | Lambda | [Binary countdown](225-full.md) rules it out |
| 24 | 77 | Lambda | Open |
| 27 | 80 | Lambda | Open |
| 32 | 108 | [At least 323,076,126 contractions if it returns](224-relay.md) | Open |

With [note 223](223-frontiers.md)'s census assumptions, there are **5,473,058,886 classified normalizers, 22,870,205 full negatives and five open**. Neither new decision earns a score. The [nested square](202-nested-square.md) still wins among the classified normalizers. We use call by name to the first lambda and full β-normalization without η. All new proofs here are mathematical arguments with executable checks.

## Project a return before looking for a loop

The [423-argument law](220-heads.md) suggested two distinct ways to discard information. First, a stack can contain more arguments than a lap needs. Second, even when a lap needs an argument to be present, its value may be irrelevant.

For case 32, [the compiler](224-relay.md) constructs a transfer to the second argument with 846 new operands. With a prefix of 38, we can discard the first argument and the **entire old stack** on every return for 100,000 visits. The limited computation gives a lower bound. We found neither a repeated second operand nor a proof that this prefix will always suffice.

The [general prover](../projection227.py) tries to infer a projection directly from ordinary BLC. Its input is any closed term. Split applications into operator and pending stack, and stop at each lambda before contracting. Suppose two observations with the same operator $f$ have stacks $A$ and $B$ of lengths $m$ and at least $m$. Let $I$ be the positions of $A$ at which $B$ has the identical term. This is only a guess.

1. Rebuild the first call, replacing every operand outside $I$ by its own fresh rigid marker. Supply no extra suffix.
2. Repeat exactly the positive number of head contractions between observations. Reject the candidate if a marker becomes the head, or if the machine needs another operand.
3. Require the exact operator $f$ again, at least $m$ pending operands, and the original terms at every position in $I$. Ignore the rest.

**Proof.** Substitute arbitrary closed operands for the markers. Each checked contraction is still forced and an extra suffix remains untouched. At the end we have another instance of the same assumptions. Thus the original call takes infinitely many forced steps. Since it was reached by head evaluation, so does the source. This test permits a different discarded operand at every visit. For example $d=\lambda x\,y.x\,x\,(x\,y)$ sends $d\,d\,u$ to $d\,d\,(d\,u)$ in two steps for every closed $u$. Keeping only the first operand of the head d suffices. The outer application of an erasing constant to this example is a negative control.

The search tries 80 head steps and the five most recent visits to each operator, with a syntax budget. The [earlier 46-bit sweep](../results/sweep/open46.csv) has four successes, all with at least one changing operand. These are rediscoveries. There were no successes on the later reconciliation panel or the current five and 88 at 46 and 47. The short search cannot reproduce the much longer symbolic instruction of case 32.

| Sweep data row | Steps before loop | Period | Stack length | Positions kept, one-based |
|---:|---:|---:|---:|---|
| 274 | 1 | 6 | 3 | 1, 2 |
| 493 | 2 | 5 | 2 | 1 |
| 1595 | 2 | 9 | 2 | 1 |
| 2160 | 2 | 5 | 2 | 1 |

## Two stronger families

[The panel checker](../round227.py) applies note 226's recognizer for a comparison call on the demanded spine. Such a call never returns, so later operands are harmless. Opening a leading lambda downgrades the conclusion to a full negative. Note 225 requires a different test, since applying arbitrary terms to a full diverger can erase the obstruction.

Use F, $x_i$ and $G$ of note 225 for the following generalization. A permanently free variable with any number of arguments is rigid. At a required full-normalization goal we may accept $F\,F$ with no extra operands or with **rigid first extra operand** $a$ and any further operands. We may also accept $F\,x_n$ for $n\ge1$ with any suffix, where $x_0=G(F,a)$ for rigid $a$. Indeed supply fresh variables if the first two arguments after $F\,F$ are missing, or the first after $F\,x_n$. Passing fresh variables to a normalizable expression preserves normalizability. In the proof of 225 all selected children of $a$ are still present, just shifted right by the number of operands already carried by $a$. Any suffix is appended after those children. In particular the fourth selected child of the initial calculation is still $F\,x_1$. For $F\,x_n$ the first selected child is $F([0,n)K(x_n))$ regardless of the supplied operand. The same countdown then applies. The checker only opens binders at the top of a required goal or follows operands of exposed rigid heads. It never follows an arbitrary operand of a redex.

| Bits | Full questions tested | Comparison | Countdown | Left in panel |
|---:|---:|---:|---:|---:|
| 46 | 7 | 1 | 1 | 5 |
| 47 | 88 | 0 | 0 | 88 |
| 48 | 925 | 1 | 1 | 923 |
| 49 | 586 | 0 | 0 | 586 |
| 50 | 4,069 | 3 | 2 | 4,064 |

The 48- and 50-bit panels are the residuals of [218](218-frontiers.md). At 49 exclude the [copies from 223](../results/round219/copies49.csv). The 48-bit hits and two at 50 are unused binders. At 50 row 1442 introduces the unused binder inside the redex. The two other 50-bit inputs, 1681 and 1924, diverge at weak head by the comparison recognizer. The table counts source strings, including relatives.

## Reproduction

Run `bash replay227.sh` with Python 3 and assertions enabled. It rechecks the symbolic equations and finite witnesses, joins the saved panels, compares both output files byte for byte and runs both versions of the long lower-bound calculation. The induction principles in the reports are handwritten. No timeout or failed projection changes a verdict.
