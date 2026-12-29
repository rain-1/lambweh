# A computation longer than $2^{4096}$ that never returns

*Lambweh note 217 · [Automatic prover](../word_pump.py) · [Counters](217a-counters.md) · [Algebra](217b-algebra.md) · [Two parameters](217c-family.md) · [Previous lower bound](213f-words.md)*

**46-bit specialist 28, broad row 85, diverges at weak head.** In particular it has no full β-normal form. The term is

~~~text
0100011010000110000101110011000011100011000110
(λu.u u) (λx.x (λy.x (y (λz.y (λw.z))) (λz.y)))
~~~

Call by name stops as soon as the closed term exposes its first lambda. We use β alone. A finite run, however long, leaves room for a halt on the next step. What settles this case is a proof that the current call **must request a larger instance of itself before returning**. The unbounded stack lengths that obstructed a direct proof can be summarized by nine small integers and two facts about the length.

## What was hiding in the long computation?

Use the templates of [note 213f](213f-words.md), with fresh binders. Compose letters from the outside in, so $HI(x)=H(I(x))$.

$$
\begin{aligned}
 K(x)&=\lambda z.x,& I(x)&=\lambda z.x(K(z)),\\
 R(x)&=x(I(x)),& H(x)&=\lambda y.x(R(y))(K(y)),\\
 F&=\lambda x.x(H(x)),& U&=RRIHH(F).
\end{aligned}
$$

The source takes one step to $F F$. The finite word calculation of note 213f gives the base law

$$
 U x\to^* x(H(x))(K^2(x))(K^3(x))
$$

uniformly for x, with arbitrary further arguments. We can use compatible reductions, including inside operands.

The old computation stopped with 1,672 requests still unfinished. Inspecting **the arguments of the unfinished U calls** suggested a repeated HR block, interrupted initially by a few HH blocks. The key was to reduce the R occurrences inside operands, starting at the innermost. The growing part then takes the form HI, and a second copy of HI has a particularly simple effect on the arguments made by the first.

Define a sequence of closed words

~~~text
B   = HHII HHII HIHIHIHI HH
W_n = (HI)^n B U
C_n = U (I(W_n))
~~~

In particular $W_{n+1}=H(I(W_n))$. The central fact is

$$
 \boxed{R(W_n)=W_n(I(W_n))\ \to^*\ I(W_n)\qquad(n\ge1).}
$$

This is a finite reduction for **each** n. It is the expensive returning subcomputation within the computation that never returns.

## Closing the infinite chain

Assume the boxed identity for a moment. We need only the following stack fact for $W_n$. For any y, put $s=R(y)$ and $t=R(s)$. The word $W_n$ applied to y reaches $U\,t$ with trailing arguments. In particular with $y=K(z)$ we get $U(R(z))$ with trailing arguments, since $R(K(z))\to^*z$.

Use dots below only for trailing operands. Put $z=H(I(W_n))=W_{n+1}$. Then

$$
\begin{aligned}
 C_n
 &\to^* I(W_n)\,z\ \cdots\\
 &\to W_n(K(z))\ \cdots\\
 &\to^* U(R(z))\ \cdots\\
 &\to^* U(I(z))\ \cdots = C_{n+1}\ \cdots.
\end{aligned}
$$

The single step on the second line contracts the **head redex**. No trailing arguments are needed to force it. This matters because compatible β-reduction alone could keep working in irrelevant arguments forever.

If $C_n$ had finite call-by-name cost to its first lambda, compatible contractions could not increase that cost. For the [residual proof](212a-reverse.md#why-this-grammar-proves-divergence), contract a set of disjoint marks simultaneously and induct on the original cost. A marked head step has already been paid. Otherwise the same head step survives and all residual marks after it are disjoint, even if copied. At cost zero an outer lambda persists. Iterating proves the assertion. A head contraction strictly decreases finite cost, and a successful application requires its operator to have finite cost no larger than the whole.

It follows that $C_{n+1}$ would have strictly smaller finite cost than $C_n$. This is impossible for all successive n. Thus every $C_n$ at positive n diverges at weak head, with **any** remaining argument stack. By normal-order standardization this excludes a full β-normal form as well.

## Why the boxed identity holds

Here is the structure of the proof. [The counter argument](217a-counters.md) and [the β-reductions](217b-algebra.md) give the full details.

1. Insert three I operations before $W_n$. The resulting $P=I^3(W_n)$ acts on x by putting x at the head and supplying a list of copies of x under constant binders. The numbers of binders are $3,4,3,4,4,4,4,4,3,4,3$ followed by $n+1$ fours. The length grows, but only two distinct binder counts occur.
2. When P acts on a copy wrapped in j constants, the first j operands vanish. Each subsequent operand either decrements the remaining binder count or initiates a call with **more** constant binders. Once there are enough binders the entire list is erased. This gives descending induction from the length of the list. The argument works with one or two of the three I operations removed, using the corresponding shift in the counter.
3. For the varying part of the list only its last run of fours matters. The three shifted calculations need windows of four, three and two successive counter values. Their deterministic update uses $n\bmod 12$ and $\min(n,3)$. The states at 5 and 17 agree. Verifying the sixteen preceding positive indices proves the law for all positive indices.
4. The counters show that $R(I^2(W_n))$ becomes P for odd n and $K(P)$ for even n. The next level absorbs this difference, giving $R(I(W_n))\to^* I^2(W_n)$. The final level gives the boxed $R(W_n)\to^* I(W_n)$.

It is the **proof calculation** that cycles. The actual calls can continue growing forever.

## Getting there automatically from the bits

The [prover](../word_pump.py) recognizes a small language of terms after bounded head reduction. It checks reconstructed words against the actual de Bruijn syntax. It accepts both the literal operator $\lambda x.x(H(x))(K^2(x))(K^3(x))$ and a derived operator found by the following search.

* Starting on F with one word as operand, run the [original word machine](213f-words.md). When the head is F, try splitting its stack into a prefix, a distinguished next word and an unused tail.
* Look for a suffix z of that distinguished word which, run on an empty stack over F, exposes F with **exactly** the prefix. This permits naming the new operator $U=z(F)$. Require a second run from F with the prefix and an opaque new symbol X to stop at X with just $H(X),K^2(X),K^3(X)$. The search cannot inspect X or borrow arguments from outside the prefix and the one supplied X. This proves the base law. The first use starts with the prefix already present.
* Reinterpret the distinguished word above z as the argument of U. At each call to U, simplify its operand from the inside out. To reduce $R(v)=v(I(v))$, compute the effect of this pair up to the first demand for an external argument. Summaries are memoized only after completion, with the same justification as in [note 213f](213f-words.md#compressing-the-computation). Reaching a cutoff supplies no proof.

Here is the complete entrance trace on the given input. The first head step produces $F F$. The search finds the split at word transition 13, with `z=RRIHH`. The symbolic run on X takes 90 transitions. The next table shows the top operand before and after each inside-out simplification, omitting the common base U.

~~~text
H                      H
RHH                    IHH
RHIHH                  IHIHH
RHIHIHH                IHIHIHH
RHIHIHIHH              IHIHIHIHH
RHIHIHIHIHH            IIHIHIHIHIHH
HIIHIHIHIHIHH          HIIHIHIHIHIHH
RHHIIHIHIHIHIHH        IIHHIIHIHIHIHIHH
HIIHHIIHIHIHIHIHH      HIIHHIIHIHIHIHIHH
RHHIIHHIIHIHIHIHIHH    IHHIIHHIIHIHIHIHIHH
RHIHHIIHHIIHIHIHIHIHH  IHIHHIIHHIIHIHIHIHIHH
~~~

Each row except the last is followed by the base action and the letters of the resulting head, up to the next U call. The last operand is $I(W_1)$. The finite check needs **12,589** pair entries. It never uses the unexamined tail. Thus the original computation reaches $C_1$ with extra operands. The infinite chain now rules out any weak head.

## Which parts generalize?

For any word of the form $I(HI)^n B$ at a U call, try every split with $n\ge1$ and B over H and I. The checker feeds B the formal operand $K(R(y))$. Require the stack at U to be

$$
 R^2(y),\quad [J:R^2(y)],\quad K(R(y)),\quad K^2(R(y)),
$$

where $[J:x]$ lists the terms $K^j(x)$ for successive j in J, and J has at least two entries in $\{2,3\}$ and no others. One leading HI acting on y feeds B that operand and appends $K(y)$. Each further HI adds another $K^2(R(y))$ just before that last operand. This recovers exactly the stack hypothesis of [note 217b](217b-algebra.md#writing-the-stacks). The prover checks the three counter conditions from the detected n onward. Thus neither B nor its exponent list is hard-coded into the decision rule.

For instance `B=HHIIHH` gives the much shorter profile $(2,3)$, and also passes. [Note 217c](217c-family.md) lets a second length grow without bound and proves that the language of successful profiles is regular. This classifies the success of one proof method. Failure leaves the lambda term undecided.

Run `python3 -B word_pump.py` to see the complete certificate for case 28, or `bash replay218.sh` for the combined checks. These are mathematical proofs with executable checks. No Lean formalization is claimed.
