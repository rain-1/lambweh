# A skipped argument forces an infinite branch

*Lambweh note 98 · Row 1 of the [45-bit grammar frontier](../results/grammars/remaining45.csv)*

`000100011010000110000101011100011001110101110` is already a lambda. Does it have a full β-normal form? **No.** The proof needs to follow the arguments that survive erasure. Merely finding an infinite reduction inside a discarded argument would prove nothing.

Write application left associatively. After opening the outer binder on a rigid variable $r$ and contracting $(\lambda x.xx)F$, we have $F F$ with

$$
F x=x(H x),\qquad H x y=x(\lambda a.y)(x y)r.
$$

A term is rigid here if it reduces to a variable applied to zero or more arguments. We never substitute for this head variable again. Any further arguments survive, and a full normal form must contain their full normal forms as proper subtrees. A rigid prefix must also normalize if the whole spine does.

## The family

Allow $H x y$ to reduce to $x\,K(x,y)\,(x y)\,R_1\cdots R_s$ for fixed $s\ge1$. Require $K(x,y)z\to^* y$ for an arbitrary fresh $z$, and each $R_i$ to reduce to a rigid head independently of $x,y$. The arguments of those heads may depend on both. Allow the copy of $x y$ to need reduction too. Equalities in these rules are witnessed by finite β-reductions on placeholders. Any $F F$ with these rules, even with arbitrary trailing arguments, is rigid and lacks a full normal form.

Set $X_0=F$ and $X_{i+1}=H X_i$. There is a list of arguments $W_i(v)$ such that $X_i v\to^* v\,W_i(v)$, where juxtaposing a list applies its entries one at a time. Indeed,

$$
W_0(v)=[H v],\qquad
W_{i+1}(v)=\operatorname{tail}(W_i(K(X_i,v)))\mathbin{+\!\!+}
[X_i v,R_1,\ldots,R_s].
$$

The canceller eats exactly one argument. The list always has $1+si$ entries. Each $X_i$ therefore sends rigid inputs to rigid outputs.

**Where did the first surviving argument come from?** For $i\ge2$ suppose $v$ sends rigid inputs to rigid outputs. Trace the first entry of $W_i(v)$ back to its insertion. The original seed vanished at the first step. A padding entry is rigid by hypothesis. Otherwise it was inserted in $W_{j+1}$ at zero-based position $sj$, as a copy of $X_j$ applied to the then-current parameter. Since it is now first, exactly $i-1-j=sj$ deletions occurred, and $j\ge1$. Each later step wrapped the parameter in one more canceller. Expanding $X_j$ supplies $1+sj$ arguments. The nested cancellers consume exactly $sj$ of them, leaving $v$ applied to the **last pad**. This too is rigid.

## Descent

For $i\ge2$, $X_i X_m$ reaches $X_m$ applied to a rigid first entry and hence becomes rigid for every $m$. The initial segment from the tail of $W_{i-1}$ has $s(i-1)\ge1$ entries. Rigidity is therefore achieved before the appended $X_{i-1} X_m$ is supplied. If a normal form exists, the normal form of $X_{i-1} X_m$ must be strictly smaller.

For $m\ge2$, $F X_m\to^* X_m X_{m+1}$ is rigid. Also $X_1 X_m$ reduces to $X_m(F X_m)$ followed by the pads. Expanding $X_m$ gives a spine with rigid prefix $F X_m$. Thus the latter's normal form is required and can be no larger.

Finally $F F\to^* F X_1\to^* X_1 X_2$. Starting with $F X_n$ for $n\ge1$, expand to $X_n X_{n+1}$, descend to $X_1 X_{n+1}$, then pass to $F X_{n+1}$. These sizes would decrease strictly at every round from $n=2$ on. This is impossible. The rigid root also proves the trailing-argument claim.

[Matcher](../branch_words.py) · [Certificate](../results/branches/proofs.json). Run `python3 branch_frontier.py` and `python3 -m unittest test_branches`. The prefix search is bounded. An unrecognized pad or a failed symbolic reduction leaves the question open.
