# Normalization certificates with two rigid barriers

*Lambweh note 182 · [Semantics](../formal/census/CutCore.lean) · [Cut rule](../formal/census/CutJoin.lean) · [Checker](../formal/census/CutCheck.lean) · [Replay](../formal/census/README.md#checking-the-eight)*

**Both programs admit a full β-normal form**, with contraction permitted under lambdas and no η. These are rows 5 and 6 of [the 11](../results/formal/45/eight/ledger.csv).

    5  010001101000011000011100000011100111001111010
    6  010001101000011000011100000011110011100111010

[Note 125](125-rigid-cuts.md) used a special termination argument for words built only from boxes and rigid variables. In the formalization we tried making those words prove themselves by the same rule as everything else. It worked. For row 6 this added exactly six distinct goals.

## The syntax and the first word

Use $D=\lambda x.xx$, $F x=x(h x)$, $h x y=x(b y)$. A word acts right to left. Write $C(u,v)$ for the literal abstraction whose action on $z$ is $v(v(u z))$ in row 5 and $u(v(v z))$ in row 6. Write $\pi(U,V)$ for the corresponding concatenation $VVU$ or $UVV$. The last defining rule is $b u v=C(u,v)$.

Set $P=h F$, $Q=h P$, $c u=h(b u)$. Then $P x\to^*C(x,c x)$, so $D F$ reaches $P Q$ and then $C(Q,c Q)$. The initial obligation is the word $\pi(Q,c(Q))$. When acting on a value represented by a word $V$, we have three possible actions.

| Letter | Output word |
|---|---|
| $b(U)$ | $\pi(U,V)$ |
| $c(U)$ | $\pi(U,b(V))$ |
| $Q$ | $\pi(b(V),c(b(V)))$ |

Indeed $c u v$ gives $b u(b v)$ and $Q v$ gives $P(b v)$. The representation must allow an arbitrary term behind a word, since multiple occurrences of a rigid marker can hide different calculations.

## A relation for each letter

Let $A(t)$ mean that $t$ has a β-normal form and $N(t)$ that it reduces to a normal form with a variable head. The special barrier letter 0 denotes the relation

$$
 R_0(z,x) \equiv A(z)\Rightarrow N(x).
$$

For other letters use literal application, with the payload chosen existentially. For instance $R_{b(U)}(z,x)$ holds when there exists $u$ representing $U$ such that $x=(b u)z$. The relation for a word is relational composition. The empty word relates $z$ exactly to itself.

A term $t$ **represents** $W$ when for every $z$ there is some $x$ with $t z\to^*x$ and $R_W(z,x)$. The relation keeps track of what can follow a reduction. This extra existential lets us compose real operators without identifying them with η-expansions. For example take row 5. Reduce $C(u,v)z$ to $v(v(u z))$. Apply the representation of $u$ to $z$, lift that reduction through both occurrences of $v$, and then apply the two representations of $v$ successively to the actual intermediate results. This proves representation of $VVU$. Row 6 uses the reverse order. A term with a neutral normal form represents the barrier, since applying that normal form to a normalizable argument again yields a neutral normal form.

The goal for $W$ is

$$
 \mathrm{Good}(W)\equiv\forall z,x.\ N(z)\land R_W(z,x)\Rightarrow A(x).
$$

If $t$ represents a good word, $t$ has a normal form. Apply it to variable zero. The definition gives a reduction to a normalizable term. It remains to project normalization of $t\,0$ back to $t$. Induct on a path of $t\,0$ to normal form. If no step remains the operator is normal. An operator step uses the induction hypothesis. The variable cannot step. A root contraction leaves the lambda body with variable zero substituted. Variable substitution preserves and reflects normalizability, so this gives normalization under that binder. This is `projectVar`, using Limb's variable-substitution lemma. No nonerasure assumption is needed for this implication.

## Cutting and replaying

Suppose $\mathrm{Good}(M)$ has already been checked. The relation for $0\,M\,0$ is included in $R_0$. Given a normalizable argument, the right occurrence gives a neutral normal form, the middle gives a normalizable term, and the left occurrence gives a neutral normal form. This proves the relation inclusion even when the whole block sits inside a stored argument. The checker only weakens a description. It never rewrites the actual lambda term to a fresh variable.

The checker builds a set of good words, initially containing just the empty word. To prove a new obligation, start its action with a neutral input represented by the single letter 0. Read from the right using the three actions above. Concatenate two pieces at a time. If both contain a marker, split them as $L\,0\,A$ and $B\,0\,R$, require $AB$ in the good set, and return $L\,0\,R$. Otherwise keep the concatenation. After the round, a marker-free result must already be good. For $L\,0\,R$ both ends must be good. This suffices by the same right-to-left argument. A failed action or a missing dependency leaves the good set unchanged.

A successful round proves goodness for every neutral input. Indeed each action propagates representation along the corresponding word relation. The final result therefore represents a good word, and the projection argument supplies its normal form. Induction over the fold preserves the soundness of the good set. Membership of the initial obligation then proves normalization of $D F$.

The archive uses 1 for $Q$, $2i$ for a box and $2i+1$ for its $c$ variant. Payloads are words in a shared dictionary. The checker tests the actual word at each lookup and requires every payload letter to be smaller than its enclosing code. This makes the semantics well founded even if a candidate dictionary is malformed. The root lookup must realize $c(Q)$ at code 5. The supplied words can be in any order. Only previously proved goals are available when inserting the next one.

## Proof sizes and limits

| Row | Earlier goals | Checked candidate goals | Dependency edges | Height | Longest word |
|---|---:|---:|---:|---:|---:|
| 5 | 62,084 | 64,974 | 361,291 | 11,164 | 3,354 |
| 6 | 9,469 | 9,475 | 44,666 | 307 | 69 |

These are measurements of the [generator](../formal/census/make_cuts.py). Lean checks the final membership by replay, without assuming these counts or the proposed heights. The gap in dependency heights persists with the same rule set on both inputs. Neither height measures minimal proof complexity or reduction length. No output sizes are calculated. The earlier theorem for a wider family may still be useful elsewhere.

Run `PYTHONPATH="$ROOT" python3 "$ROOT/formal/census/make_cuts.py"` in a scratch directory to reconstruct the candidate orders. The [Lean replay](../formal/census/README.md#checking-the-eight) checks the saved tables by native evaluation and binds them to the two sources. Removing the root from the smaller list or using that list in the opposite order of composition fails the check.
