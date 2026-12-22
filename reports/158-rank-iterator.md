# A 47-bit program of minimum intersection rank 131,082

*Lambweh note 158 · [Induction search](../rank_induction.py) · [The two learned certificates](../results/parameterized/induction.json) · [Tests](../test_rank_parameters.py)*

    01000101101010000001010110000001110011101011010
    0001000101101010000001010110000001110011101011010

The first program reaches weak head in 84 β steps. Its full normal form has 1,835,041 BLC bits. Its **minimum proof rank is 131,082**. The second program is the first under an unused lambda and has the same minimum. The highest new minimum in [the previous experiment](154-compressed.md) was 23.

Use pure β reduction under lambdas and the strict, idempotent, top-free intersection system of [note 151](151-ranks.md). Proof rank is the maximum over the derivation. We will also track the rank of the type at its conclusion. These can be different. The result here says nothing about minimum rank in systems with different rules.

## What the program computes

Put $C_m=\lambda f x.f^m x$ for $m>0$, $N=C_2$ and

$$
F=\lambda x y.y\,N\,x\,y,\qquad P=(\lambda x.x\,x\,x)F.
$$

Group the leading contractions by the consecutive lambdas in the operator. They give

$$
P\to F F F\to^2 F N F F\to^2 F N N F F\to^2 N N N N F F .
$$

Since $C_a C_b\to^* C_{b^a}$ for positive integers, the four numerals associated to the left give successively 2, 4, 16, 65,536. We have reached $F^{65536} F$. Here a superscript on a function means iterated application.

Start with $A_0=F$ and put $A_{i+1}=\lambda y.y\,N\,A_i\,y$. These are normal forms. Each layer adds 28 bits to the original 33. Thus $A_{65536}$ has $33+28\cdot65536=1{,}835{,}041$ bits. An independent [normal-order traversal](../rank_param_bench.py) records [258,301 contractions](../results/parameterized/normal.csv) for each spelling. The unused wrapper adds two output bits.

## The inductive type the machine found

The parameter is a **whole strict type**, of unbounded complexity. Suppose $A$ has a top-free proof of rank $r\ge2$ ending at a type $T$ of rank $r$. Fix a simple type $D$ for $N$ and the atom $o$. We can type $F A$ at

$$
\Phi(T)=\{o,\ D\to T\to o\to o\}\to o.
$$

The long arrow is the head use of $y$. The lone atom is its use as the last operand. Singletons are implicit. Give $x$ the single type $T$ in $F$. The result rank is exactly $r+2$, and the type $\{T\}\to\Phi(T)$ used for $F$ has that same rank. This constructs the next proof without increasing the maximum any further.

The base $F$ has a proof of rank two ending at a type of rank two. Use the same construction with $x:o$ and abstract $x$ too. No result type can have lower rank, since a single simple $y$ accepting itself would contain itself. More generally, if every type of $A$ has rank at least $r\ge2$, then any typing of $\lambda y.y\,N\,A\,y$ assigns at least one such type to the argument $A$. The head use of $y$ costs at least $r+1$ and abstracting it costs at least $r+2$. Subject reduction preserves the conclusion, so this lower bound applies before contracting $F A$ as well.

Induction gives simultaneous minima of $2n+2$ for the proof and its conclusion on $F^n F$. The [learner](../rank_induction.py) recognizes the more general rule. A seed is a lambda prefix with a bound head variable that also occurs as a bare operand. In a step, one further outer parameter occurs as a bare operand, distinct from the head. All other operands may be bound variables or closed simply typed terms. Each variable occurrence can request its own component. The extra binders can use simple singleton types, the head collects its arrow and a bare use, and every copy of the parameter can request $T$. Exactly the same lower and upper arguments work. The shape and number of slots are read from the term.

## Why the four numerals cost exactly four more ranks

Here is a useful general lemma. Let $G,A$ be any recognized step and seed. Take $q\ge1$ positive numerals in a left-associated chain $W=C_{m_1}\cdots C_{m_q}$ and put $n_1=m_1$, $n_{i+1}=m_{i+1}^{n_i}$, $n=n_q$. Write $R=2n+2$.

**Claim.** $W\,G\,A$ has a proof of rank $R+q$. In every proof the type of the very first numeral has rank at least $R+q$.

**Lower bound.** Start with a hypothetical proof in which the first numeral has type rank $h$. In its numeral body all actual occurrences of the iteration variable use components of rank at most $p(h)$, with $p(h)=h-1$ above two and zero otherwise.

Suppose a prefix has already been reduced to a numeral in the proof, and its iteration variable uses types of rank at most $s$. Apply it to the next numeral $Q$. Every inserted proof of $Q$ actually used in the body has conclusion rank at most $s$. The resulting body is a positive iteration of $Q$ on the new iteration variable. Before reducing those copies, the innermost application already types that variable as an argument to $Q$, so its actual demands have rank at most $p(s)$. Reducing the copies may duplicate demands, but typed substitution introduces no new free-variable types. Thus this same bound holds in the next numeral body. This argument tracks used components, so arbitrary padding of domains by weakening cannot defeat it.

Consequently, when we supply $G$, every inserted occurrence uses rank at most $p^q(h)$. Supplying $A$ exposes $G^n A$ whose outermost operator is $G$, since $n$ is positive. Its result has rank at least $R$, and application cannot raise the operator's rank. Hence $h\ge R+q$.

**Upper bound for one numeral.** In the inductive proof of $G^n A$, replace each use of $G$ by the same variable at its required type and replace $A$ by a second variable. Collect their domains and abstract. This types $C_n$ at rank at most $R+1$. Supply the original proofs as premises.

**One substitution of numerals costs at most one.** Suppose a positive numeral $C_{b^a}$ is typed at $U\to V\to B$ of rank at most $h$, where here $h\ge4$. We can replace it by $C_a C_b$ at that very type with proof rank at most $h+1$.

To see this, view the proof of $f^{b^a}x$ as a tree with one level per application of $f$. A level may branch because a domain has several components. Cut a block of $b^i$ levels anywhere in the tree. Give its input the set of actual types at the lower cut and return its upper type. For a one-level block this is an actual arrow of $f$. For any block the input components are demanded by bottom-level arrows of $f$ and its output is a suffix of a top-level arrow of $f$. Since each such arrow has rank at most $h-1$, the block arrow also has rank at most $h-1$. Indeed the input components have rank at most $p(h-1)$ and the width contribution is at most two after abstraction.

Group $b$ successive equal-depth blocks into one bigger block. Use $C_b$ with its function variable taking the set of required smaller block arrows. Build its body by applying those arrows in order. At a branching boundary supply a subproof for each demanded type. Equal types can use a single witness. This gives a type for $C_b$ of rank at most $h$. In the outermost block we may widen the input domain back to the original $V$, so its result arrow is exactly $V\to B$, still within $h$. At the bottom we may widen the initial function variable back to $U$.

There are $a$ grouping stages. The expression implementing them is $g^a f$ with $g$ supplied by $C_b$. Collect the types of its $g$ occurrences into one domain and abstract $f$ and $g$. This is $C_a$, at rank at most $h+1$. All domains are nonempty. The argument is an induction on blocks and does not require the cuts to have just one leaf.

Starting with the one-numeral proof, undo the $q-1$ numeral combinations in reverse order. Each replacement preserves the type offered to its surroundings. This proves the claimed upper bound.

## Why the original spelling costs another four

Each of the four leading groups in the calculation of $P$ can be lifted backwards at a cost of at most one rank. In a group of consecutive syntactic lambdas with closed supplied arguments, replace the inserted subproofs simultaneously by variable occurrences. Collect their types into the corresponding domains. Each binder is used, so each domain has a premise. If the previous maximum was $h\ge2$, all new arrows are bounded by $h+1$ because adding more arrows to the left takes a maximum with the suffix rank. Reassemble the applications and any trailing arguments. The grouped lift uses the original lambda prefix only. A new lambda exposed by substitution starts another group.

For the matching lower bound follow the head path of [note 157](157-parameterized.md). The successive leading operators of the four groups have debts 0, 1, 2 and 3. The first $N$ in $N N N N F F$ has debt four. In a proof of the original source at rank $k$ this yields a proof of the residual in which that first numeral uses rank at most $k-4$ when positive. The numeral lemma forces it to be at least $R+4$. Hence

$$
\boxed{\operatorname{rank}_{\min}(P)=2\cdot65536+2+4+4=131082.}
$$

The unused outer lambda of the second spelling can take an atom. Removing it by inversion cannot raise the proof rank. Both minima agree.

**An infinite family.** Replace every $N$ in the definition of $F$ by $C_m$ for any positive $m$. The four contraction groups, debts and proof rules are unchanged. The minimum becomes $2m^{m^{m^m}}+10$. Already $m=3$ gives a rank too large to print here. The program can retain the numeral list symbolically. It does not need to construct the normal form to infer this recurrence.

## Checks and boundaries

    python3 rank_induction.py 01000101101010000001010110000001110011101011010
    python3 -m unittest test_rank_parameters
    python3 rank_param_bench.py

The symbolic proof is also cross-checked at $m=2$ by a finite traversal. Following operand two reaches a final self-use after 65,536 descents. The last binder has debt 131,080, excluding rank 131,081. The upper search of [note 159](159-rank-relays.md) succeeds at 131,082 in 2,169,406 transitions. Both checks work on the original bits. The generic learner reports an interval if its prefix cost and propagated debt differ. The exact claim requires that interval to close. No claim is made about arbitrary operators, zero numerals, erasing prefix contractions or minimum proof size in bytes.
