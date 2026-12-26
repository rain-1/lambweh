import Theory.DecoratedChurch

/-!
A proof-producing call-by-name evaluator for closed BLC. The input bound counts
beta contractions. Running out of fuel or encountering a stuck head returns none.
-/

namespace Lambweh
open Limb.Trap Limb.Trap.Term
open Limb.Theory.DecoratedChurch (parseBlc)

inductive Head : Term → Term → Prop where
  | root : Head (app (lam b) a) (subst 0 a b)
  | left : Head f g → Head (app f a) (app g a)

inductive Halts : Term → Nat → Prop where
  | done : Halts (lam b) 0
  | step : Head t u → Halts u n → Halts t (n + 1)

theorem Head.beta (s : Head t u) : Beta t u := by
  induction s with
  | root => exact .root
  | left _ ih => exact .left ih

theorem Head.unique (s : Head t u) (h : Head t v) : u = v := by
  induction s generalizing v with
  | root =>
    cases h with
    | root => rfl
    | left h => cases h
  | left step ih =>
    cases h with
    | root => cases step
    | left h => rw [ih h]

theorem Halts.unique (a : Halts t m) (b : Halts t n) : m = n := by
  induction a generalizing n with
  | done =>
    cases b with
    | done => rfl
    | step h _ => cases h
  | step h _ ih =>
    cases b with
    | done => cases h
    | step k p =>
      cases h.unique k
      exact congrArg Nat.succ (ih p)

def step? : (t : Term) → Option {u : Term // Head t u}
  | app (lam b) a => some ⟨subst 0 a b, .root⟩
  | app f a => do
    let ⟨g, h⟩ ← step? f
    return ⟨app g a, .left h⟩
  | _ => none

def decideHead : Nat → (t : Term) → Option {n : Nat // Halts t n}
  | _, lam _ => some ⟨0, .done⟩
  | 0, _ => none
  | k+1, t => do
    let ⟨u, h⟩ ← step? t
    let ⟨n, p⟩ ← decideHead k u
    return ⟨n+1, .step h p⟩

def check (bits : String) (n : Nat) :
    Option (PLift (∃ t, parseBlc bits = some t ∧ Halts t n)) :=
  match _e : parseBlc bits with
  | none => none
  | some t => do
    let ⟨m, p⟩ ← decideHead n t
    if h : m = n then return ⟨t, rfl, h ▸ p⟩ else none

theorem accepted {bits n} (ok : (check bits n).isSome = true) :
    ∃ t, parseBlc bits = some t ∧ Halts t n := by
  cases h : check bits n with
  | none => simp [h] at ok
  | some p => exact p.down

#print axioms accepted
#print axioms Halts.unique

#guard (check "0010" 0).isSome
#guard (check "0100100010" 1).isSome
#guard (check "0100100010" 0).isNone
#guard (check "0100100010" 2).isNone
#guard (check "010001101000011010" 16).isNone
#guard (check "10" 0).isNone

end Lambweh

def main : IO Unit := do
  let input ← IO.getStdin
  let mut count := 0
  repeat
    let line ← input.getLine
    if line.isEmpty then break
    let [bits, steps] := line.trimAscii.toString.splitOn " "
      | throw (IO.userError "expected BLC and head step count")
    let some n := steps.toNat? | throw (IO.userError "invalid step count")
    unless (Lambweh.check bits n).isSome do
      throw (IO.userError s!"rejected {bits} at {n} steps")
    count := count + 1
  if count == 0 then throw (IO.userError "empty batch")
  IO.println s!"Checked {count} exact weak-head halts"
