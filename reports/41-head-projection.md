# Sixteen steps, then 129,098 binders

*Lambweh note 41 · A head-normal-form theorem for a 44-bit holdout*

Consider this pair from the [44-bit frontier](../results/frontier44.csv).

    D x       = x x
    H x y     = x (B y)
    F x       = x (x (H x))
    program   = D F

Here H x is an abbreviation for a lambda on y, and B y abbreviates a lambda on z,w. The abbreviations introduce no extra beta steps. Changing just the order of z and w gives two very different programs.

| B y z w | BLC | WHNF steps | Head steps | Leading lambdas | Head variable | Arity |
|---|---|---:|---:|---:|---:|---:|
| y (w z) | `01000110100001100110000111000000111100110110` | 16 | 117 | 7 | 5th | 3 |
| y (z w) | `01000110100001100110000111000000111100111010` | 16 | 1,002,616 | 129,098 | 1st | 15 |

Weak head stops at the first unapplied lambda. For **head normal form** we continue down through those lambdas, contracting on the head spine until a variable is exposed. Steps in the table count beta contractions from the original input, including the first 16. Index variables from the outside, beginning at one.

The large program has a reduct

    λx₁ … x₁₂₉₀₉₈. x₁ T₁ T₂ … T₁₅.

This is a computer-assisted conclusion. The exact shape was checked by two calculations with different representations. By confluence any full normal form has this same outer structure. It exists **if and only if** all fifteen Tᵢ have normal forms. This reduces the question to fifteen genuine obligations. The program remains open for full normalization.

## First calculation, directly from the bits

[head_normal.py](../head_normal.py) is a call-by-name closure machine for arbitrary closed programs. Each stack entry represents a suspended argument with its environment. A variable points to that suspension or to a rigid binder number. Entering a lambda with a pending operand extends the environment with that operand and counts one contraction. Entering one without a pending operand creates a fresh rigid variable and records a binder. These cases implement head reduction by delayed capture-avoiding substitution. Pushing operands and following variable references are administrative. Nothing examines an argument until its head is demanded. The program stops on the rigid head and returns its stack in source order. A fuel cut has no verdict.

We can keep going by probing each suspended argument independently. Remarkably, **14 of the 15 children again have head x₁ with 15 arguments**. T₁ has head x₂ with one argument. The variable numbers continue to refer to the original outer binders. The number of *additional* lambda binders in T₁ through T₁₅ is

    0, 57380, 14353, 15943, 6381, 1601, 1597, 1609,
    709, 180, 196, 78, 20, 16, 5.

Equal outer shapes do not imply equal terms, and these data do not establish a recurrence. In particular, a proof by induction would need to control the suspended arguments, including how they change when a rigid variable intervenes.

## Second calculation, a word machine

Now take B y z w = y (z w). Write [U] for B U and use juxtaposition in **word equations** for function composition. For application write U⟨V⟩. The identity

    [U]⟨V⟩ →* U V

holds because the result is λt.U (V t). In representing a concatenation we use that explicit lambda. A singleton denotes the letter itself. Reassociation of compositions is justified by beta reduction under their common binder.

Set G = F B and A = G B in word notation. For arbitrary nonempty words X,

    F⟨X⟩ →* X⟨ X⟨ X B ⟩ ⟩
    G⟨X⟩ →* F⟨[X]⟩ →* X X [X] B
    A⟨X⟩ →* G⟨[X]⟩ →* [X] [X] [[X]] B.

In the first equation H X represents X B. The second uses the box identity twice. The third gives a closed operation on words. Every occurrence of F can be eliminated from the initial calculation using

    P = G⟨A⟩ = A A [A] B
    Q = G⟨P⟩ = P P [P] B
    F⟨G⟩ →* G⟨G⟨G B⟩⟩ →* Q
    F⟨F⟩ →* F⟨F⟨F B⟩⟩ →* F⟨Q⟩ →* Q⟨Q⟨Q B⟩⟩.

The last expression uses only A, B and boxes. [box_words.py](../box_words.py) applies a word from right to left. A acts by the third equation, B boxes its argument, and a box prefixes its contents. A rigid head stores the pair (binder number, arity). Applied to anything it keeps the number and increments the arity. This forgets the argument, which is sound **only for head projection** because the head variable will never be substituted again. The alphabet is closed under all four operations.

Every word with at least two letters represents an explicit lambda. Singleton A, B and box letters do too. Thus outside the singleton rigid case we may expose a lambda and calculate its body by acting on its fresh variable. This step uses the known lambda, without eta expansion of unknown terms. Each word operation agrees with beta reduction or a choice of association of composition. The first singleton rigid result certifies the head projection. Here it occurs after 129,098 probes and carries (1,15). This calculation does not count beta steps.

## Reproduction

    python3 head_normal.py 01000110100001100110000111000000111100111010 --children
    python3 head_normal.py 01000110100001100110000111000000111100110110
    python3 box_words.py
    python3 -m unittest test_44.Methods44.test_projection

These checks run on ordinary CPUs without a theorem prover. Experiments extending the word calculation to the arguments exhausted bounded memory or search budgets. The head calculation itself terminates. None of the 15 recursive normalization questions is settled by the head calculation alone.
