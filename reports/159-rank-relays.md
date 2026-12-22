# When finishing a countdown creates a larger one

*Lambweh note 159 · [Symbolic search](../rank_relays.py) · [Divergence witnesses](../results/parameterized/relays.json) · [Rank transfer](../rank_transfer.py) · [Benchmark](../rank_param_bench.py) · [Results](../results/parameterized/)*

The [path search](157-parameterized.md) flagged three particularly high lower bounds. The 47-bit example in [note 158](158-rank-iterator.md) really did need a large finite proof rank. Here we prove that two different mechanisms behind the other high bounds run forever. The three source programs below all halt at weak head and have **no full β-normal form**.

Work in pure lambda calculus, including reduction under binders. We use no η rule. Each divergence proof gives successively deeper demands under *variable heads*. If a term normalizes, so does every reduct, and an exposed variable with arguments preserves those arguments as subtrees of the normal form. Thus arbitrarily deep demands exclude a finite normal form. An arbitrary infinite reduction inside a discarded argument would not suffice here.

## A countdown with two indices

    01000110100000010110100111000010101101110000011010

    K = λu v.u
    L(x) = λz.z x K z
    F = λx y.y y (x L(x))
    P = (λx.x x) F

Here $L(x)$ abbreviates syntax, including the displayed lambda. Let $R_0=F$ and $R_{n+1}=L(R_n)$. The search discovers a stack of four arguments $S(x,y)=(K,x,K,L(y))$ by head reduction on two distinct free variables. Write $t\,S$ for applying $t$ to a stack in order. The two checked identities are

$$
L(x)\,L(y)\to^2 x\,y\,S(x,y),\qquad
F\,y\,S(x,y)\to^6 x\,L(y).
$$

For the second, $F\,y\,K$ produces $K\,K\,(y\,L(y))$, which reduces to $K$. The remaining stack gives $K\,x\,K\,L(y)\to^2 x\,L(y)$. The unknowns are never inspected. Hence both calculations hold under arbitrary substitutions.

**Inductive lemma.** For $0\le i<j$ we have $R_i R_j\to^* F R_j$. The base is immediate. For $0<i<j$ use $x=R_{i-1}$, $y=R_{j-1}$ and induct on the first index, uniformly over larger second indices.

$$
R_i R_j \to^* R_{i-1} R_{j-1} S
\to^* F R_{j-1} S
\to^* R_{i-1} R_j
\to^* F R_j.
$$

Both recursive appeals have smaller first index. This finite lemma is what permits the infinite conclusion. In particular

$$
F R_n\to \lambda y.y\,y\,(R_n R_{n+1})
\to^* \lambda y.y\,y\,(F R_{n+1}).
$$

The second argument under $y$ starts the next countdown. Since $P\to F R_0$, every finite depth occurs. If $c_i$ is the cost of the displayed inductive implementation, then $c_0=0$ and $c_i=2c_{i-1}+8$, giving $8(2^i-1)$. Adding the one outer contraction predicts the costs 1, 9, 25, 57, 121, … for the successive $R_i R_{i+1}$ exposures. The initial head includes the contraction of the source wrapper.

The symbolic prover extracts the template $L$ from $F$, runs $L(x)L(y)$ until it sees $x$ with first operand $y$, reads off the rest of the stack and checks the second identity. The proof works with any such template and stack. The rule does not depend on the specific projections or a bound on the two indices.

## Two synchronized stacks

    010001100011000000101101001010111010000110110110
    000100011000110000001011010010111010000110110110

    L(x) = λz.z x
    P(x,y) = x y L(y) x
    F = λx y.y y P(x,y)
    K = λu.F

The first source contracts to $F K$, the second adds an unused lambda. This time $L(a)L(b)\to L(b)a\to a b$. We can pop the same number of layers on both sides. For a fresh variable $y$ define

$$
B_n=L^n(K),\quad Y_n=L^n(y),\quad
P_n=P(B_n,Y_n),\quad Q_n=P(Y_{n+1},B_n).
$$

The first exposure is $F K\to\lambda y.y\,y\,P_0$. Pop both stacks in $B_n Y_n$ and $B_n B_n$ to obtain

$$
P_n \to^* F\,Y_{n+1}\,B_n
\to^* B_n B_n Q_n \to^* F Q_n .
$$

Indeed $K y$ and $K K$ both give $F$. For the other orientation first use $Y_{n+1} B_n\to B_n Y_n\to^* F$. Then

$$
Q_n\to^* F B_{n+1} Y_{n+1}
\to^* Y_{n+1}Y_{n+1}P_{n+1}
\to^* y\,y\,P_{n+1}.
$$

Combining the two calculations, with $v$ fresh, gives

$$
P_n \to^* \lambda v.v\,v\,
 \big(y\,y\,P_{n+1}\,v\,L(v)\,(y\,y\,P_{n+1})\big).
$$

Both copies of $P_{n+1}$ survive under rigid heads. Even one would suffice for divergence. The calculation also exhibits a binary tree of demands of every finite height. The recognizer permits an open body reducing to the given $P(x,y)$ on two free variables. All substitutions in these formulas avoid capture.

## How the positive side works

The [transfer algorithm](../rank_transfer.py) gives an upper bound in one pass. The previous ladder tried each rank in turn. Use the same debt propagation as [note 157](157-parameterized.md). During head exposure use independent demands for every binder. At a bare closed simply typable subterm with no pending arguments we may stop with its ordinary simple proof. At every other lambda visited at debt $d$, charge $d+2$. The answer is the maximum charge, or zero when there is none.

**Why this suffices.** Fix the maximum $k$ after a finite traversal. Every charged abstraction now has positive ceiling at least two. Each occurrence may therefore demand a different component. At a neutral variable, type the operands independently at their respective ceilings. Construct a chain of singleton arrows ending at an atom. The domain and post-application debts guarantee the bound on every suffix. If the head must be simple, all its argument proofs have simple conclusions. At a suspended variable use the proof of its supplied closure at the demand with the same pending eliminations. At abstraction collect these demands, retaining one witness per component. At an unused unapplied binder choose an atom. At an unused applied binder also visit the supplied argument at the component ceiling in strong mode. This constructs a top-free proof by induction on the finite traversal. A closed simple leaf works even at ceiling zero. No shared monomorphic binder outside those closed leaves needs to be guessed.

The first pass instead permits an unused applied argument to be skipped. As in [note 156](156-erasing.md), only a domain immediately discharged by an actual operand can be empty. Unapplied binders see clean demands from completed neutral arguments. This yields a clean closed conclusion and proves existence of a full normal form. A success with skipped arguments triggers another pass requiring them. If that pass stops for resources, keep only the full conclusion. A reported `upper` on a `full` row is a search ceiling for this relaxation, with no top-free upper-bound claim. An independent normal-order evaluator checked every new normalizer.

## Results on the frozen 45–50 bit lists

We started from the 9,421 open full questions in [note 154](154-compressed.md). Each transfer pass allowed 200,000 transitions. Separate searches looked for [the iterator recurrence](158-rank-iterator.md) and the two divergence rules above. The iterator proof has two spellings. Neither finished the initial transfer pass. With a separate four-million-transition allowance the transfer check confirms both upper bounds. The other 28 full proofs come from the traversal.

| Bits | Strong | Additional full | Full divergence | Remaining programs open in either mode |
|---:|---:|---:|---:|---:|
| 45 | 0 | 0 | 0 | [36](../results/parameterized/remaining45.csv) |
| 46 | 0 | 0 | 0 | [122](../results/parameterized/remaining46.csv) |
| 47 | 1 | 1 | 0 | [653](../results/parameterized/remaining47.csv) |
| 48 | 0 | 1 | 1 | [1,305](../results/parameterized/remaining48.csv) |
| 49 | 1 | 8 | 0 | [2,755](../results/parameterized/remaining49.csv) |
| 50 | 1 | 17 | 2 | [5,740](../results/parameterized/remaining50.csv) |
| Total | **3** | **27** | **3** | **10,611** |

All 33 had a previous weak-head halt. That leaves 9,388 full questions plus 1,223 programs whose full divergence is known but whose weak-head answer is open. Among the 27 additional normalizers, [five have infinite reduction paths](../results/parameterized/paths.json) by the earlier focused search. Strong normalization remains open on the other 22. The [cost ledger](../results/parameterized/normal.csv) gives full normal-order steps and unshared BLC sizes, including all lambdas, for all 30 halters. No minimum rank is asserted for the 50-bit strong winner with transfer upper bound 110.

The path search tried two child policies with a 150-head and 6,000-transition allowance per policy. For the two symbolic iterators we used the longer independent cross-check instead. It detected 412 obstructions on the open full cohort, of which [15 improve the old conditional rank lower bounds](../results/parameterized/improvements.csv). A separate control on the 539 archived ranks detected 92 obstructions and none exceeded the known minima. The [path certificates](../results/parameterized/obstructions.json.gz) can be replayed independently of the search. An obstruction at one rank alone never gives a divergence verdict. The two parametric reductions above supply the extra argument.

## Reproduction

    python3 rank_transfer.py -j 5
    python3 rank_param_bench.py --write -j 5
    python3 rank_param_bench.py
    python3 -m unittest test_rank_parameters
    python3 audit_lookup50.py --parameterized

The first two commands regenerate the results. The third replays the successes and lower bounds from the archive and independently counts the normal forms. The lookup audit needs the optional through-50 index. The earlier `--compressed` audit still selects the previous snapshot. All of these are computational checks with mathematical arguments, without formal verification.
