# More than a thousand decimal digits of compulsory head work

*Lambweh note 213f · [Word machine](../word28.py) · [Specialist 28, broad row 85](../results/reconcile46/full46.csv)*

**If this 46-bit term reaches a lambda, it takes at least $2^{4096}$ weak-head β-contractions to do so.** It remains open. This is a lower bound on the time before the first answer, even if the answer never comes. It gives no lower bound on normal-form size.

~~~text
0100011010000110000101110011000011100011000110
(λu.u u) (λx.x (λy.x (y (λz.y (λw.z))) (λz.y)))
~~~

Use call by name without η, stopping at the first exposed lambda. The compressed calculation uses compatible β steps as well. If a term has finite weak-head cost, contracting anywhere cannot increase it, by the [residual argument](212a-reverse.md). A contraction on the head spine reduces a finite cost by one. This lets us count a subset of the forced contractions in any such calculation.

## A word that regenerates itself

Define the following templates. All binders are fresh. I here denotes an operation on terms.

$$
\begin{aligned}
 K(x)&=\lambda z.x,& I(x)&=\lambda z.x(K(z)),\\
 R(x)&=x(I(x)),& H(x)&=\lambda y.x(R(y))(K(y)),\\
 F&=\lambda x.x(H(x)).
\end{aligned}
$$

The source takes one step to $F F$. Letter strings denote nested templates, outermost first. An empty word means F, so `IHH` means $I(H(H(F)))$. A word acts on a stack of words, nearest argument first. When a word has no letters left its base F acts.

| Current head | Stack before | New head | Stack after |
|---|---|---|---|
| `Rx` | S | x | `Ix`, S |
| `Kx` | y, S | x | S |
| `Ix` | y, S | x | `Ky`, S |
| `Hx` | y, S | x | `Ry`, `Ky`, S |
| F | y, S | y | `Hy`, S |

The first row only exposes an application. Every other row contracts exactly one head redex. In the new operands we may simplify `RK` to the empty string, `IK` to `K` and `HK` to `I`. Each deletion is a β-reduction in the templates, including under binders. For instance $H(K(x))\,y$ opens with a body $(K(x))(R(y))(K(y))$ reducing to $x(K(y))$. We can do the contraction in that body before applying the abstraction. Reducing inside R performs the reductions in both copies.

Define a four-argument stack and a word

~~~text
P = [RIIHH, KIIHH, KKIIHH, IRIHH]
U = RRIHH
~~~

There are three finite identities. For arbitrary tails S,

1. Starting on F with one F argument, 13 transitions reach F with P followed by `HU`, `KRIHH`, `KIHH`, `HRHH`, `KHH`.
2. Starting on F with P followed by an **arbitrary** X and S, 90 transitions give X on the stack `HX`, `KKX`, `KKKX`, S. The symbolic run stops before inspecting X.
3. Starting on U with S, the five letters expose F with P followed by S, without consuming any of S.

These are checked literally by `controls`. In particular P and U are two descriptions of the same calling context. Combining the last two gives the useful recursive law

$$
 U\,x\ \longrightarrow^*\ x\,(H(x))\,(K^2(x))\,(K^3(x)).
$$

Every use saves at least one unit of a putative finite weak-head cost because the five opening letters expose F with operands and its next step is compulsory. This remains true with any trailing arguments. The first identity, or a run started just after the five-letter expansion, allows us to begin at U with operand $H(U)$ and the four unused trailing arguments. In the reverse direction of this description we count only the steps starting at **F with P**, without charging anything for the already expanded U.

## Compressing the computation

Now let the empty word stand for U. All the letter rules are unchanged. The new base rule is the recursive law above. We count just these base rules. Memoize the following partial function on a pair of finite strings $(x,y)$.

Start with head x and the single argument y. Execute until the very first time the machine would have to inspect an external argument. Return the residual head word and the number of base actions so far. A leading R can still be processed even with no arguments, so only stop at an empty local stack when the head is not R.

To compute a summary, take its first action. For each later request with a local argument available, call the summary for the current head and the top local argument. The remaining arguments are its external suffix. Restore them untouched with the returned head and add its count. A leading R instead uses the free application rule. Store a result only when completed. Thus reuse is justified by induction on completion order, uniformly in any external suffix. In particular there is no assumption that a recursive request will ever return.

The [replay](../word28.py) starts with the empty word and `H` as sole argument. Its explicit stack of pending requests lets it stop deep inside an unfinished computation. It has a running count of all base actions used, including the cost of each memoized expansion. Completing a request stores the difference from its starting count, so returning from a new computation never charges that cost twice.

~~~sh
python3 -BO word28.py
# (500828, 1672, 4097)
~~~

There are 500,828 completed table entries and 1,672 pending frames at the stopping point. The count has 4,097 binary digits. It never needed the initial external suffix. The first base action can be counted directly at F with P present, and every later one costs at least one head contraction by the recursive law. This proves the claimed finite lower bound.

The analysis exposes a different question from the usual search for repeated configurations. Can one order the unfinished pairs of words so that a later request necessarily contains a fresh instance of an earlier one? The finite summaries alone leave open both that possibility and the possibility that the computation eventually unwinds.
