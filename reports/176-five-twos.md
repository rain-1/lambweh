# Fourteen contractions expose five twos

*Lambweh note 176 · [Exact Lean proof](../formal/census/Five.lean) · [General checker](../formal/census/Packets.lean) · [Why this case came up](175-verifying-44.md)*

One positive case left after a large certificate search had an unexpected shortcut. Take the closed 43-bit term

    0100010110000110000110110100000011100111010

Write `D = λf.λx.f(f x)` for Church two and `F = λy.y (λz.z y)`. The program is `(λx.x F x) D`. Its full β-normal form is **Church `2^65536`**. We can prove that without writing down the numeral. The proof uses no η rule.

## Find the numeral before counting it

Put `P = λz.z D` and `X = λy.y D D`, with application associating to the left. The following six lines contain the first seven contractions.

    (λx.x F x) D  →  D F D
                  →  (λx.F(F x)) D
                  →  F (F D)
                  →  F (D P)
                  →  F (λy.P (P y))
                  →  F (λy.(P y) D)  →  F X

Next put `Q = λz.z X`. Seven more contractions do the trick.

    F X  →  X Q  →  Q D D  →  D X D
         →  (λx.X(X x)) D  →  X (X D)
         →  X (D D D)  →  D D D D D

Here the right-hand operand `X D` must be contracted before the outer redex in `X (X D)` to expose the literal tree we want. β-reduction under a lambda was also essential to this particular path. The path in the archive is

    r,r0,r,r1,r1,r10,r100,r,r,r0,r0,r,r1,r

Start at the root `r` of the current term. A zero goes to the operator or the body of a lambda. A one goes to the operand. The path describes a witness for existence of a normal form. It gives no normal-order running time.

## Evaluate the shape

Let `Cₐ` and `Cᵦ` be Church numerals with `a,b > 0`. Applying `Cₐ` to `Cᵦ` iterates the operation that maps an iterator of length `q` to one of length `bq`. Starting with one application gives `bᵃ` after `a` rounds. The pure β theorem [Church.pair](https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/lean/Theory/Church.lean) allows either input to reduce to its numeral before the application. This is where orientation matters. The **left** child supplies the exponent. Positivity avoids an illicit η step when the exponent is zero.

Reading successive left prefixes gives `2, 4, 16, 65536, 2^65536`. The final numeral has a normal body made only of variables and applications with a variable at the head. [Five.lean](../formal/census/Five.lean) checks the literal bits, the path and this exact result by kernel-checked derivations.

## Generalization

After any certified finite sequence of contractions, recognize an arbitrary binary application tree with `D` at each leaf. At a leaf record membership in the class of positive Church numerals up to β-conversion. At an internal node use closure of this class under application. At the root turn class membership into WN by confluence. Every number stays strictly positive by induction. The proof tree grows with the syntax of the exposed expression even when the answer grows by iterated exponentiation.

The `Twos` packet uses Limb's proved [positive numeral class](https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/lean/Theory/DecoratedChurch.lean). It checks a proposed path. It does not discover that path automatically or claim to recognize every program computing a numeral. In this experiment a short search exposed the tree, and the archive stores the path. For reproduction, follow the [build instructions](../formal/census/README.md) and run `lake build +Five`. [Controls.lean](../formal/census/Controls.lean) also checks the general certificate and rejects a wrong final step.
