# Two 46-bit programs have the same normal form of more than 19,000 decimal digits in size

*Lambweh note 113 · Three positive answers on the [46-bit stack frontier](../results/stacks/remaining46.csv), rows 4, 8 and 31*

Use ordinary full β-normalization without η. Write applications left associatively. Superscripts denote iterated unary action. The [ledger](../results/towers/proofs.json) gives the BLC strings. Each of these programs was already known to halt at weak head. All three have finite full normal forms.

## A class closed under arbitrary application

Start with all **positive** Church numerals. For any nonempty finite list of already constructed values $u_1,\ldots,u_k$ also admit

$$ R_u=\lambda x.x\,u_1\ldots u_k . $$

**Theorem.** Every finite application tree on these values reduces to a value of the same class. In particular every such tree normalizes.

First take a left-associated word. Give numerals rank zero and $R_u$ rank one above the maximum rank in its list. Transform its first two values.

* $\bar n\,\bar m$ reduces to $\overline{m^n}$ by iterating the operation of taking the $m$-th power of a function. Positivity avoids the zero-iteration identity exception.
* $\bar n R_u$ reduces to $R_{u^n}$ with the list concatenated $n$ times. The head parameter simply acquires additional operands.
* $R_u v$ reduces to the word $v\,u_1\ldots u_k$.

Count letters by rank, comparing from the highest rank down. Each transformation strictly decreases this finite vector lexicographically. The second keeps the rank of the right letter and removes one numeral. The third may increase length arbitrarily but replaces one letter by strictly lower ranks. Thus every word reduces to one value. Normalize the children of a general application tree first and apply this result to their two values. This proves closure by structural induction. The recognizer permits applications inside a stored list by the same reasoning.

## Rows 4 and 31

Set $D=\bar2$, $A x=x D$ and $F x=x A$. The two sources are $(\lambda x.xxxx)F$ and $(\lambda x.x(xxx))F$. After the first contraction they are $F F F F$ and $F(F F F)$. Since $F F\to^* A A\to^*D D\to^*\bar4$, we obtain

$$ F F F F\to^*\bar4 F F\to^*F^4 F\to^*(F F) A A A, $$
$$ F(F F F)\to^* \bar4 F A\to^*F^4 A\to^*(A A) A A A. $$

Both continue to $\bar4 A A A$, then to $A D D D D A$, then to $D D D D D A$. The five numerals combine successively to $2,4,16,65536,2^{65536}$. The final answer is

$$ \lambda x.x\,\underbrace{D\,\cdots\,D}_{2^{65536}\text{ operands}}. $$

Each copy of $D$ costs 16 BLC bits and its application costs two more. Including the outer binder and the head variable the exact size is $4+18\cdot 2^{65536}$ bits. This equality is a calculation for these two inputs. The general closure checker never constructs that many letters.

## Row 8 · A different power law

Here $D x y=y(y(x y))$, $A x=x D$ and the source is $(\lambda x.xx(\lambda y.yx))A$. The head machine reaches $D D D D A$ at lifted instruction 12. More generally let $D x y=y^p(x y)$ with positive $p$ and $T_r=D^r D$.

For arbitrary $t,y$ we have $(D^r t)y\to^* y^{pr}(t y)$ by induction. Consequently $T_r D\to^* T_{pr+1}$. A nontrivial word of $D$ letters followed by $A$ reaches $T_r A$ with $r>0$. This reduces to $A^{pr}(D A)$, or $D A$ with $pr$ additional $D$ operands. The first gives $D A D\to^*D^p(A D)\to^*T_{p+1}$. Iterate $r\mapsto pr+1$ for each remaining operand. Finally, $T_s$ has the normal form

$$ \lambda x.x^{ps}(\lambda y.y^p(x y)). $$

For this input $p=2$. The four letters give index 7, so we apply the update thirteen more times starting at 3. This gives $s=32767$. An independent ordinary leftmost traversal verified the full form with 65,534 outer copies of $x$ and counted **131,089** β-contractions.

## Independent checks

The [new search](../tower_induction.py) uses the closure theorem and the power law. In a separate experiment the [earlier application table](100-call-table.md) with its work budget increased from 90,000 to two million also proves all three halts. Its work counts for rows 4, 8 and 31 are 1,179,943, 606,431 and 1,179,948. These are table operations. The independent table checks existence and does not count the enormous unshared outputs.

Run `python3 -m unittest test_tower_induction.Towers.test_independent_halts test_tower_induction.Towers.test_readback` and `python3 tower_induction.py`. Neither positive rule alone implies an upper bound on the 46-bit Busy Beaver function.
