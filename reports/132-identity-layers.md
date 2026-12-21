# A 259-digit wait, a six-state proof

*Lambweh note 132 · Three identities found in the [48-bit sweep](130-sweep.md)*

```text
010001011001011000101010000001110011001100110110
```

This closed term takes a **259-digit** number of call-by-name β-contractions to expose its first lambda. Its entire β-normal form is the four-bit identity. The [application table](100-call-table.md) proved full termination with 37 calls. What information could we discard and still predict the answer?

[Automatic prover](../identity_layers.py) · [Tests](../test_identity_layers.py) · [Exact count](../results/sweep/times48.json)

## The program

Write $a^p b$ for $p$ nested applications of $a$ to $b$. Use capture-avoiding β-reduction without η. Let

$$
I=\lambda z.z,\quad B_p=\lambda x y.x(y^p x),\quad
H=\lambda b.b\,(b\,I\,b)\,b.
$$

**Claim.** For every integer $p\ge1$, the $(36+4p)$-bit program $H B_p$ fully normalizes to $I$. The displayed term is $p=3$. The proof will use early reductions inside arguments, so it establishes existence of a normal form. Normal order reaches it by standardization. The separate timing calculation below follows the ordinary weak-head strategy.

## Layers with arbitrary exponents

Start with $I$ at depth zero. Given any layer $A$, form $B_p A$ at depth one greater, choosing any positive $p$ independently at each level. Call layers of nonzero depth positive.

**Cancellation lemma.** For every positive layer $X$ and every layer $Y$, including $I$, we have $X Y\to^* I$.

Write $X=B_p A$ with depths $i$ for $X$ and $j$ for $Y$. Induct in lexicographic order on $(\max(i,j), i+j)$. The first two contractions give

$$
X Y \to^2 A\,(Y^p A).
$$

* If $j=0$, the argument reduces to $A$. Now $A A$ gives $I$ directly at depth zero, or by induction since both depths are $i-1$.
* Otherwise the innermost $Y A$ gives $I$ by induction. Its depths are $(j,i-1)$, with no larger maximum and smaller sum. Each of the remaining $p-1$ copies asks for $Y I$, also earlier. Finally $A I$ returns $I$, directly or by induction.

This proof discards the entire list of exponents. But the lemma has a boundary. A bare $B_q$ is a constructor. What happens when we put it in the argument position?

$$
(B_p A) B_q\to^2 A\,(B_q^p A).
$$

If $A$ is positive, cancellation gives $I$. If $A=I$, the result is $B_q^p I$, a positive layer of depth exactly $p$ in our construction. This is the one place we need to remember whether $p=1$.

## Six states suffice

The states describe terms that reduce to representatives. `I` denotes the identity, `B1` and `B+` the constructors at exponent one and above one, `S1` and `S+` their applications to $I$, and `D` all layers built with at least two constructors. State membership is a sufficient description. We do not assume unique representations.

| Operator applied to argument | I | B1 | B+ | S1 | S+ | D |
|---|---|---|---|---|---|---|
| I | I | B1 | B+ | S1 | S+ | D |
| B1 | S1 | ? | ? | D | D | D |
| B+ | S+ | ? | ? | D | D | D |
| S1 | I | S1 | S+ | I | I | I |
| S+ | I | D | D | I | I | I |
| D | I | I | I | I | I | I |

Each entry follows by construction, cancellation, or the boundary calculation. A question mark stops the inference. The implementation recognizes the two kinds of constructor directly in de Bruijn syntax. On a literal redex with an ordinary lambda, it infers a class for the argument and analyzes the body with that class pushed onto the environment. This is sound by induction on syntax under substitutions satisfying the environment. Each occurrence may use the same class because every rule holds for all its representatives. The prover issues a four-bit result only when the root receives `I`.

For $H B_p$, put $E=B_p I B_p$. The boundary calculation gives $E\to^* B_p^p I$. Thus $B_p E$ is at least two layers deep, and the final argument $B_p$ forces the answer $I$. At $p=3$ the table reads

```text
b       B+
b I     S+
b I b   D
b E     D
b E b   I
```

The same argument permits an independently chosen positive exponent on each occurrence of $b$ after expansion. In particular $B_r (B_p I B_q) B_s\to^* I$ for every positive $p,q,r,s$.

## Two missed timings

We ran the new rule over the reduced goals from all four sizes. Two 48-bit goals had defeated the independent head search. Both had been recovered by transferring a full normalization proof. That meant our original timing pass had skipped them. In both of these programs put $b=B_4$ by an outer lambda application.

| Body | States after binding $b$ | Digits of head time | Affine maps | DAG rows |
|---|---|---:|---:|---:|
| $b\,I\,b\,b$ | `S+`, `D`, `I` | 5,100 | 40 | 62,556 |
| $b\,(b\,I)\,b$ | `S+`, `D`, `I` | 480 | 25 | 4,986 |

The first applies the single layer to a constructor. The second applies a constructor to the single layer. Both arrive in `D` before the final application. We checked both exact counts by closure evaluation, substitution graphs and affine evaluation. The [expanded timing pass](../results/sweep/extra48.json) includes both intervals. A list of hard weak-head programs selected only by the method that proved them would have hidden both examples.

## Proof size and running time

Here are separate computations on $H B_p$. The third column counts decimal digits in the number of weak-head steps. The last two columns count affine maps for timing and distinct calls in the full termination proof. Only the first three source sizes are within the census. The apparent linearity of the last columns is an observation.

| $p$ | Source bits | Digits | Maps | Calls |
|---:|---:|---:|---:|---:|
| 1 | 40 | 2 | 11 | 13 |
| 2 | 44 | 10 | 23 | 25 |
| 3 | 48 | 259 | 35 | 37 |
| 4 | 52 | 16,819 | 47 | 49 |
| 5 | 56 | 2,163,992 | 59 | 61 |
| 6 | 60 | 449,237,796 | 71 | 73 |
| 7 | 64 | 135,035,542,922 | 83 | 85 |
| 8 | 68 | 55,071,135,957,911 | 95 | 97 |
| 9 | 72 | 29,156,510,601,336,936 | 107 | 109 |

At $p=3$ the exact value agrees across a checked 3,700-row substitution graph, 3,702 closure judgments and 35 affine maps. The larger digit counts use [outward rounding](../digits.py). This six-state proof does not compute time, assert minimality, or settle cases where the table fails. Like the [47-bit parity law](131-reversed-parity.md), it explains a halter already proved during the sweep. The arguments here have not been formalized in a proof assistant.

```sh
python3 identity_layers.py
python3 -m unittest test_identity_layers
python3 survey.py full --term 010001011001011000101010000001110011001100110110
```
