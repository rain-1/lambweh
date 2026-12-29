# Two copiers inside reverse composition

*Lambweh note 251 · [compiler and experiment](../reverse251.py) · [input ledger](../results/round219/remaining47_247.csv)*

Both programs reach a lambda. Do they have full β-normal forms? **Still open.** There is an exact common reduction of this question to finiteness of a tree of words. The only program-specific instruction is a copier. One makes three copies of its input, the other four. Surprisingly the three-copy program produced the larger lower bound in this experiment.

    232  01000110010110000000011100111101010000110011010
    547  01000110100001100110010110000000011100111101010

Use capture-avoiding β reduction without η. Write B x y z = y (x z), with the arguments reversed from ordinary composition. After one contraction the sources are respectively

    232    F (F B F)       F x = x (x x)
    547    F F             F x = x (x (x B x)).

## A finite compilation

A singleton word denotes its letter. Longer words [a b … c] denote λt.a (b (… (c t))). Concatenation under such a binder flattens nested compositions by compatible β steps. Use U(x) = λy z.y (x z). Applying a word to an operand means feeding it through the letters from right to left. B wraps the operand x into U(x). U(v) appends v to x, giving [x v]. Here and below v and x can themselves be whole words.

The function `apply` implements just these two rules and the respective F equation. It finishes on each closed opening above. Inspect **every** resulting word recursively, including those inside U. Every remaining F starts the following block R in its own word.

    232    R = [F U(B) B]
    547    D = [B B B U²(B)]
           R = [F U([B B]) U⁵(D) B B]

This is a finite lemma checked by `factor` with a structural assertion at every F, starting from the parsed BLC. The roots have 113 and 600 blocks respectively, counting repetitions in the unshared tree. Reading R as one instruction abbreviates a block within a composition, including the case that it fills the whole word.

## The copier lemma

In 232 let P = [U(x) B]. Then R x gives F P, and P t gives [U(t) x]. Thus

    R x →* [U([U(P) x]) x].

Count the x in P as well. In 547 put

    P = [U²(x) U⁴(D) B B]       L(t) = [U²(t) U³(D) U(x)].

Again R x gives F P. Now P t gives L(t), and applying L(B) to P gives [P x U²(D) U(B)]. Hence

    R x →* L(L([P x U²(D) U(B)])).

Each L adds a copy to the two already present. These computations never apply x as an operator. They hold for arbitrary x, even a diverger. No new bare F appears.

## Tree theorem

Use words over B, U(word), R and N. Each occurrence of N represents a variable head, possibly with earlier arguments. The word [N] is a leaf. Otherwise start a register at [N] for a fresh variable. Scan the word from right to left, using the two ordinary operations and the copier above. At N emit the register as a child and reset it to [N]. At the end emit the register once more.

**A compiled source has a full normal form exactly when its child tree is finite.** Here is why the resets work.

First consider a word whose N letters are bare variables. Except for the leaf it denotes a lambda, including the singleton cases B, U and R. Opening the lambda on a fresh variable amounts to inspecting its body up to renaming. The scan is compatible β reduction of this body. At a reset the actual term is a neutral application with the old register as argument. Keep that argument as a decoration on the new variable head. The scan works unchanged, since no operation can inspect the contents of such a head. The final decorated register is a reduct of the body.

All these terms are nonerasing. In a nonerasing β step the argument survives at least once, and a marked variable head with its existing arguments cannot contract. Thus every decoration survives in at least one copy, possibly inside a later decoration. More explicitly, on a reduction to normal form one can track a marked neutral application through substitution, following any copy when duplicated. Its free head is never substituted. The final marked subterm is normal, so its original arguments normalize. Dropping decorations commutes with the surrounding reductions, since a bare variable and its decorated version are equally neutral. Conversely if the erased register and all recorded arguments normalize, restore the decorations in chronological order with their arguments normalized. The outer reductions still work, and reinstating arguments on a variable creates no redex.

Therefore each child must normalize if the parent does, and its normal form has strictly fewer syntax nodes than the parent's. Even the final register loses the opening lambda. Conversely normalization of all children suffices. Induction on normal form size in one direction and on tree height in the other proves the claim. The finite closed compilation preserves normalizability by confluence.

## A lower bound that survives copying

Every N in a child word contributes a free variable occurrence. Nonerasing substitution cannot decrease their total number. By the size descent above, a single reachable word with m markers proves a lower bound of m nodes on **any** full normal form of the source. It also bounds its unshared BLC bit size from below.

Run `python3 -B reverse251.py`. At each depth keep distinct children containing a copier, ranked by unshared copier count with stable ties. The code stores U payloads once and counts occurrences with multiplicity.

| Row | Beam width | Depth budget | Witness depth | Conditional minimum nodes |
|---|---:|---:|---:|---:|
| 232 | 1 | 600 | 600 | 2^846 |
| 547 | 32 | 5,000 | 3,733 | 2^77 |

The witness depths and bit lengths are replayed. The beam discards branches and cannot certify termination. Neither a large count nor repeated shallow shapes prove an infinite branch. What would suffice is a family of segments between neutral letters whose scans always produce another member, with the nested U payloads accounted for. The copier lemma removes arbitrary lambda applications from that remaining problem.
