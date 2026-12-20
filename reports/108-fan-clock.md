# A clock that multiplies by about 54 trillion

*Lambweh note 108 · The timing of the induction in [note 107](107-infinite-fan.md)*

Consider `010001101000010110000001111000011110011101010`. It halts at weak head after 24 call-by-name β-contractions and diverges in full normalization. The infinite tree contains a particularly regular sequence of checkpoints. The time between them has a much smaller description than the proof that they exist.

Count one **round** for each descent from a wide variable head, through its fourth child and along one of the 256 paths of [note 105](105-return-fan.md), to the next suspended target. This count is independent of which path is chosen. We measure neither path length nor β-contractions here.

Let $s_n$ be the accumulated round count at the $n$th checkpoint constructed by the induction, beginning at the first state with node 409 in control. This indexes the chosen subsequence. Other similar heads may occur in between. Put $g_n=s_{n+1}-s_n$.

**Theorem.** For every $n\ge0$,

$$
g_{n+2}=54\,012\,294\,055\,455\,g_{n+1}
       +27\,006\,147\,027\,727\,g_n
       +14\,901\,445\,656\,576.
$$

The three starting numbers are

```text
s_0 = 1235012095547939817433385084742816
g_0 = 66705836466778394766081549201201458204702619264
g_1 = 3602935254458761405137087133454934593847408356020952364292992
```

## Proof by counting the uses of the induction hypotheses

Use the eight stack summaries and context $\mathcal P$ of note 107. Each summary has an exact number of rounds to its stop at the first formal argument. Every wildcard was outside the observations that led to that stop. All choices of the hidden terms therefore give the same cost for the proved segment.

Form a column $x_n$ of ten integers. The first eight are the costs of the eight current summaries, in diagram order. The ninth is the sum of the costs of the unary returns in $\mathcal P$. The tenth is 1. Initially the ninth equals the eighth since the chain has one link.

Count each use of an assumed summary by its coordinate row. A primitive fourth-child selection contributes the last coordinate. A fixed summary contributes its known count times that coordinate. Add these rows along a derivation. At a chain application add the ninth coordinate to the cost of the new inner term. For the next chain cost add the row for the new $Y'$ to the ninth coordinate. These are exact additions by the substitution and chain lemmas. Every coefficient is nonnegative, so positivity tests during the proof have the same outcome for every actual state.

The final pass of the checker computes integer rows giving

$$x_{n+1}=M x_n,\qquad g_n=q x_n.$$

The [complete matrix, row and starting column](../results/fans/clock.json) are short enough to inspect. The checker reconstructs them by running the proof with formal costs. For example, the first row says that the next first summary costs the current sixth summary plus $99\,414\,733\,268\,264\,400$ rounds. The eighth and ninth rows differ by exactly the old chain cost.

Set $A=27\,006\,147\,027\,727$. Multiply the rows to form

$$r=q M^2-(2A+1)qM-Aq.$$

The useful cancellation happens **after one multiplication**. By integer arithmetic on the saved matrix,

$$
(rM)M=rM,\qquad r x_0=(rM)x_0=14\,901\,445\,656\,576.
$$

So $r x_n$ is constant from the beginning. Expanding it proves the recurrence. The two starting gaps are $q x_0$ and $q M x_0$. This also explains why checking a few observed ratios could never have justified the result.

## The limiting multiplier is irrational

Write $b=2A+1$ and $c=14\,901\,445\,656\,576$. Adding $c/(3A)$ to every gap removes the constant term. The resulting recurrence has roots

$$
\rho=\frac{b+\sqrt{b^2+4A}}2,\qquad
\sigma=\frac{b-\sqrt{b^2+4A}}2.
$$

Since $b^2+4A=(b+1)^2-3$, the discriminant lies strictly between consecutive squares. Also $-1/2<\sigma<0$. The coefficient of $\rho^n$ is positive since the first two shifted gaps are positive and $\sigma$ is negative. Thus $g_{n+1}/g_n$ tends to the irrational $\rho$, just below $54\,012\,294\,055\,455.5$. The absolute error in the dominant exponential for the shifted gaps decreases by more than half per checkpoint.

At each individual round the number of selected paths multiplies by 256. At checkpoint $n$ their count is $256^{s_n}$. This is a doubly exponential count in the checkpoint index inside a single divergent program. It is not a finite Busy Beaver output.

## Verification

Run `python3 fan_induction.py` to reconstruct the induction, compare every coefficient with the saved file and verify the two row identities. To check just the arithmetic with the saved proof costs, run

```sh
python3 - <<'PY'
import json
from fan_induction import DATA, Linear, recurrence
d = json.loads((DATA / "clock.json").read_text())
d["gap"] = Linear(d["gap"])
print(recurrence(d))
PY
```

As an experimental cross-check, the first 21 predicted checkpoint counts all appeared among the unusually short head traces with 263 calls of $F$ in an extended finite search. That separate run used the backup compute host. No data from it are needed for the theorem. The timing claim concerns exactly the checkpoints in this proof. It makes no claim that every trace with 263 such calls is one of them.
