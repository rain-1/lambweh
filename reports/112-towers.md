# Two counters hiding in a lambda term

*Lambweh note 112 · Searching the 45- and 46-bit stack frontiers*

Two programs keep building a pair of arguments. Look at their syntax and both arguments change almost beyond recognition. Ask each one what it does to a fresh input and a simple rule appears. **One counter goes up by two while the other goes up by one.** A complete cycle requires no bound on either counter.

All row numbers in notes 112–117 are one-based data rows of the **previous** [45-bit](../results/stacks/remaining45.csv) and [46-bit](../results/stacks/remaining46.csv) files. The [ledger](../results/towers/proofs.json) records the exact BLC strings. The [prover](../tower_induction.py) reads terms, never row numbers.

| Bits | Inputs | Weak-head divergences | Additional full divergences | Full halts | Full open | Of these, weak head open |
|---|---:|---:|---:|---:|---:|---:|
| 45 | 23 | 4 | 2 | 0 | [17](../results/towers/remaining45.csv) | 3 |
| 46 | 92 | 13 | 6 | 3 | [70](../results/towers/remaining46.csv) | 15 |

This note covers the twelve proofs by synchronized iteration. [Note 113](113-right-application.md) proves the three halts. [Note 114](114-skew.md) covers two comparison inductions. [Note 115](115-forwarding.md) covers six proofs by forwarding or subterm descent, including a divergent interval. [Note 116](116-buffer.md) covers five proofs with changing stacks.

## Claim and conventions

Use call by name to the first unapplied lambda for weak head. Full normalization asks for the existence of a finite β-normal form under all binders and inside all arguments. No η is used. Application associates left. Powers prefix their argument, so $C^2 x=C(Cx)$. Use $Kxy=x$, $Ix=x$, $Cxy=yx$.

The [lambda lifting and progress lemma](109-stack-induction.md) apply throughout. A combinator rule takes its captures followed by its true parameters. A saturated head instruction contracts at least one head redex. After one real head step, arbitrary compatible β-reductions may be used. If the term were a weak-head halter, its remaining head cost would strictly decrease. Thus a repeated advance at the front of the stack, with arbitrary old arguments untouched behind it, proves weak-head divergence.

For a **full-only** search we may also supply fresh variables to a partial combinator, and descend to any child of a rigid head. Either operation preserves the necessity of normalization. All rigid names can share one marker since identifying variables creates no redex. In an infinite head run with repeated openings, a finite head normal form would have exposed its rigid head after finitely many instructions, by head standardization. The synchronizer uses only actual head paths for these openings and requires exact stack lengths on entry and return when a round needs fresh inputs. Otherwise an unknown tail could have supplied a different argument.

## The two 45-bit programs

Both start at $(\lambda x.xxx)F$. Write $U_i=C^i A$ for a base $A$ specified below. There are two useful equalities.

$$ (C x)(C y)\to^2 x y,\qquad
(C^i A)(C^j B)\to^* A(C^{j-i}B)\quad(i\le j). $$

The second follows by induction. We will not need to look inside the common prefix.

**Row 1.** Here $F x y=y x(H x y)$ and $H x y z=z(x(K y))$. Take $A=F$. As soon as $x=C t$, the term $H x y$ reduces under its binder to $\lambda z.z y$, the literal swap with payload $y$. For $j>i\ge1$,

$$ F U_i U_j \to^* F U_{j-i-1} U_{j+1}. $$

Indeed the call $U_j U_i$ cancels $i$ pairs and swaps once. A finite entry proof reaches counters $(1,3)$ with a suffix. The transformation sends $(n+1,2n+3)$ through $(n+1,2n+4)$ to $(n+2,2n+5)$. The condition holds at both steps.

**Row 2.** Here $F x y=x y(H x y)$ and $H x y z=x(K z)y$. Again $H(C t)y$ reduces to $\lambda z.z y$. Put $B=H F F$ and $A=H F B$. The new ingredient is

$$ A(C^2 X)\to^* F X . $$

For $D=H F b$, we have $D z\to^* z(H(K z)b)$ and $H(K z)b\,w\to^* z b$. Thus $A(C^2 X)$ goes to $(C^2 X)B$, then $B(C X)$, then $(C X)F$, then $F X$. The counter law becomes

$$ F U_i U_j\to^* F U_{j-i-2} U_{j+1}\qquad(i\ge1,\ j\ge i+2). $$

The entry is $(1,4)$. On $(n+1,2n+4)$ two applications again add $(1,2)$.

**Transfer to 46 bits.** Rows 7 and 92 reach $F F K$ with $F x y=x y x(C y)$. Put $U_i=C^i F$, $V_j=C^j K$. At $(1,1)$ and thereafter let $d=j-i$ with $0\le d\le i$. Then

$$ F U_i V_j\to^* F V_d U_i V_{j+1}
\to^* K U_{i-d} V_d U_{i+1} V_{j+1}
\to^* F U_{d+1} V_{j+1}. $$

The two phases have $j=2i-1$ and $j=2i$. Both inputs diverge at weak head.

## How the proof search obtains the counters

The affine search tries a two-argument checkpoint. To peel a swap from $t$, demand $t z\to^*z b$ for a fresh $z$ with exactly one operand $b$ independent of $z$. The path to this head must first expose a lambda from $t$, since $z$ is fresh. Replaying under that binder gives $t\to^*\lambda z.z b$. This is a β argument. There is no assumption that arbitrary extensionally equal functions are interchangeable.

At 45 bits the routine introduces a synthetic $C b$ as notation for this one-binder lambda. It checks possible folding rules $H(C x)y\to^* C y$ on opaque $x,y$ with the same fresh-variable test and a reduction of the payload. Original curried swaps, when present, are kept as ordinary combinators and folding is disabled. The two 45-bit entry distances are 25 and 103 lifted instructions before peeling and simplifying the seeds.

The machine writes $N x$ for $C^n x$. It may commute $C$ past $N$ and reduce $(N x)(C^p(N y))$ to $x(C^p y)$, including $n=0$. It symbolically runs from exponents $(n+i,2n+j)$ and requires the exact target $(n+i+1,2n+j+2)$. The first instruction is a genuine head contraction. The proof covers every $n$ simultaneously.

## Eight more decisions by a common exponent

The second search compares visits to the same head. It tries to explain each changing operand by $P(W^n s)$, with fixed unary prefix $P$, repeated word $W$ and seed $s$. It also allows unchanged operands. The implementation searches up to five leading arguments and words of length up to three. A proposed pattern must match a concrete entry and take a symbolic head path to the next pattern.

When stuck at a symbolic tower, try a return law for a pair of towers. With $D$ either absent or one fixed prefix, prove by direct head steps

$$ (W x)(D(V y))\to^* x(D y). $$

This permits removing all $n$ layers at once by induction. A proof with $x=y$ is allowed only for identical towers including their seeds. For instance row 15 at 46 bits uses $H x y=y(K y)(K x)$. Its special law $(H x)(K(H x))\to^*x(K x)$ takes four lifted instructions. At $n=0$ the shortcut may do no work. The initial head instruction of the round still supplies strict progress.

| 46-bit rows | Weak head | What the proof uses |
|---|---|---|
| 5, 13, 15, 62 | diverges | One shared exponent with diagonal cancellation |
| 19 | halts | A growing stack below a binder |
| 27 | halts | Two different seeds and an additional fresh input each round |
| 28 | halts | Two different seeds with surplus operands |
| 30 | halts | Two diagonal cancellations in the second child of a rigid head |

All eight lack a full normal form. In row 27 the advancing proof opens binders indefinitely. In row 30 the path is essential, since the original head already returns a variable. The templates, entry paths and lengths of every one-layer contraction are in the ledger. Negative integers name lambda blocks in the postorder of `stack_induction.lift`. Zero marks a rigid variable.

## Reproduction and limits

Run `python3 tower_induction.py` to redo the search and compare the ledger and both remaining panels. Run `python3 -m unittest test_tower_induction test_stack_induction test_lookup` for the census, controls and independent halting checks. Only `--write` replaces saved results. These are mathematical proofs with Python searches and syntactic family checks. They have not been formalized in a proof assistant. Search failure and exhaustion carry no verdict. Computations ran on the authorized backup host after goblin timed out.
