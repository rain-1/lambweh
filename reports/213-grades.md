# Let a lambda have grade zero

*Lambweh note 213 · [Automatic prover](../parametric_grade.py) · [Ledger](../results/round214/ledger.csv) · [Earlier arity calculus](39b-head-invariants.md)*

**Result.** Five full-divergence proofs on the 19 unresolved 46-bit programs, and 41 more on the 688 unresolved 49-bit programs. Three of the five and 26 of the 41 also have proofs of weak-head divergence. This uses full β-normalization without η and ordinary call-by-name weak head. The two versions of the prover give different guarantees.

| Specialist | Broad | BLC | Parallel passes | $(p,q)$ | Divergence |
|---:|---:|---|---:|---|---|
| 10 | 37 | `0100011001101000011000000111100101111000110110` | 3 | (1,2) | Weak head |
| 16 | 52 | `0100011010000001110000111100101011110001101010` | 3 | (1,1) | Full |
| 20 | 66 | `0100011010000101100000011110010111101011000110` | 3 | (1,3) | Weak head |
| 23 | 72 | `0100011010000101100011000000111100101111010110` | 5 | (1,3) | Weak head |
| 25 | 78 | `0100011010000110000001010111100111100011101010` | 0 | (1,1) | Full |

There are two changes to the earlier search. First, a lambda can now be given grade zero when we want to rule out even a head normal form. Second, the prover works backwards from an allowance and can use a different argument for the zero boundary of a family. This second change is also available when we want the stronger weak-head divergence verdict and forbid grade zero on lambdas.

### Why the distinction matters

Consider row 25, which also has an [independent cycle proof](212c-operands.md). With $K(y)=\lambda v.y$ and fresh binders it takes one step to $F F$ where

$$
 F x=x(H(x)),\qquad H(x)\,y\,z=x(x(K(y)))\,z\,z .
$$

Suppose x has grade one. To make the self-call fail, it would be enough for $H(x)$ also to have grade one. But this operator takes **two** arguments. On receiving a grade-one y, it must already have grade zero, even though its next action is to expose the binder for z. The key is that $x(x(K(y)))$ itself has grade zero, so **no information at all** about z is needed. The weak-head version cannot make this inference.

## The rules

Fix positive integers p and q. Judgments $\Gamma\vdash t:n$ give upper bounds in the natural numbers. A variable can use its assumption. Increasing a result bound or decreasing an assumed bound is allowed. Unmarked variables carry no information.

* At allowance k an application $u v$ suffices if u has grade at most $k+p$ and v at most $k+q$. A grade-zero operator absorbs an arbitrary operand, even an unmarked one.
* Give $\lambda x.u$ positive grade n if for **every** $k\ge\max(0,n-p)$ the body has grade at most k under $x:k+q$.
* In full mode only, give $\lambda x.u$ grade zero if its body has grade zero when x is unmarked.

Equivalently the ordinary application rule charges $\max(0,a-p,b-q)$ on input bounds a and b. The absorption case can be much cheaper.

**Preservation.** Substitution of a term meeting a variable's assumption preserves a derivation. For an unmarked variable substitution is unrestricted. This follows by induction on syntax, freshening binders and applying the induction hypothesis to each premise. In a head redex whose operator has positive grade n, the application rule supplies exactly an allowed k and an operand meeting the body assumption. If the lambda has zero grade, the body accepts arbitrary substitution. In either case contraction preserves the bound. Raising a positive lambda bound only reduces the set of premises needed, and raising a zero bound is valid because the body already works without assumptions. An application enclosing a head contraction preserves its own bound by the same application rule.

**Conclusion.** In weak mode a closed zero-graded term cannot reach a lambda. In full mode, whenever evaluation at grade zero reaches a lambda, open it with an unmarked fresh variable and continue at grade zero. A spine headed by any of these variables would require some finite grade for its head, which is impossible. Thus no head normal form with a variable at its head can be reached. Normal-order standardization excludes a full β-normal form. The conclusion works on open terms with all free names unmarked as well.

### A proof by hand for row 25

Set $p=q=1$. To give F grade one, let $x:k+1$ for any $k\ge0$. We want $H(x):k+1$ so that $x(H(x)):k$. Take any $j\ge k$ and $y:j+1$. The constant $K(y)$ has grade $j+2$. Hence $x(K(y)):j+1$ and $x(x(K(y))):j$.

When $j=0$ the last term absorbs both copies of z with no assumption, and the zero rule closes the inner abstraction. When $j>0$, take any $l\ge j-1$ and $z:l+1$. Applying the last term to z once costs at most l and applying it again still costs at most l. Thus the inner lambda has grade j in both cases. This proves $H(x):k+1$, then $F:1$ and finally $F F:0$.

## How to check infinitely many premises

Write every allowance as a constant offset plus the sum of a subset of independent natural parameters. Store the subset as a bit mask. A variable check compares offsets and verifies inclusion of the two subsets. All parameters are universally quantified. The special unmarked symbol has no finite variable rule.

At a lambda with allowance n, the checker does the following.

1. Discard assumptions for unused slots. A parameter occurring only in the target can be removed from the target. This decreases the allowance, making the test sufficient by weakening.
2. If the offset of n is zero then n may be zero. In weak mode reject this attempt. In full mode set precisely the parameters of n to zero throughout the environment. Check the body with an unmarked binder at zero. If n is identically zero the proof is complete.
3. For positive allowances use $m=n-p$ if the offset of n is at least p, and otherwise $m=0$. This is a lower bound on the required minimum allowance. Test the body twice, at $k=m$ and at $k=m+1+s$ for a **fresh** natural parameter s, each with binder allowance $k+q$. These two tests cover the entire interval, possibly proving extra cases. Sharing the parameters of m with the environment is essential.

Induction on the syntax justifies these finite tests by the rules. Splitting off the zero case and retaining dependencies in the second test avoid losing the correlation between input and output bounds. Caching changes only the search cost.

## Search and replay

Run `python3 -BO round214.py` from the repository root to regenerate the grade searches and reconcile the [two frontiers](214-frontiers.md). The `213` references record reduction policy, pass count, p, q and any weak-head conclusion. A parallel pass uses the bottom-up compatible β contractions of [refine.py](../refine.py). The wider 46-bit search also tries complete developments and necessary head subgoals. Only whole-term β reductions can precede the weak-head test here. If a source reached a lambda, every reduct would have a common reduct with that lambda and hence reach weak head by standardization. Selecting a demanded subgoal, as in [note 211](211-runtime49.md#necessary-subgoals), is used only for the full question.

The search tests seven weight pairs with finite budgets. The example proofs above all use parallel passes or the source itself. Tests in [test_round214.py](../test_round214.py) include a constant erasing a loop, an exposed lambda over a loop, and independently normalized small terms. This is a mathematical argument and an executable sufficient test. Failure to derive a grade supplies no evidence of normalization.
