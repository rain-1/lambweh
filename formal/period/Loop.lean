import Swap

/-! A counterexample using just three leaves. This separate certificate
    checks 82 concrete weak-head steps on an open template. -/
namespace Period.Loop
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

abbrev mirror := Swap.H
def w := X ◇ mirror
def state (t : Term) := w ◇ D ◇ t ◇ w

def run : Nat → Term → Option Term
  | 0, t => some t
  | n+1, t => (hs t).bind (run n)

private def extract : Option Term → Term
  | some (app (app _ t) _) => t
  | _ => var 0

def payload := extract (run 82 (state (var 0)))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 800000 in
theorem template : run 82 (state (var 0)) = some (state payload) := by
  decide +kernel

theorem simulate (s : Nat → Term) (n : Nat) (t u : Term)
    (h : run n t = some u) : run n (sub s t) = some (sub s u) := by
  induction n generalizing t with
  | zero =>
    simp only [run, Option.some.injEq] at h
    subst t; rfl
  | succ n ih =>
    rw [run] at h ⊢
    obtain ⟨v, e, r⟩ := Option.bind_eq_some_iff.mp h
    rw [hs_sub s e]
    exact ih v r

theorem returns (t : Term) :
    run 82 (state t) = some (state (sub (scons t var) payload)) :=
  simulate (scons t var) 82 (state (var 0)) (state payload) template

theorem plus (n m : Nat) (t : Term) :
    run (n+m) t = (run n t).bind (run m) := by
  induction n generalizing t with
  | zero => simp [run]
  | succ n ih =>
    rw [Nat.succ_add, run, run]
    cases hs t with
    | none => rfl
    | some a => exact ih a

theorem live (n : Nat) (t : Term) : run n (state t) ≠ none := by
  induction n using Nat.strongRecOn generalizing t with
  | ind n ih =>
    by_cases h : n < 82
    · intro v
      have g := returns t
      rw [show 82 = n+(82-n) by omega, plus, v] at g
      contradiction
    · have eq : n = 82+(n-82) := by omega
      rw [eq, plus, returns]
      exact ih (n-82) (by omega) _

private theorem never {a z t : Term} (k : Nat) (eq : run k a = some t)
    (forever : ∀ n, run n t ≠ none) (h : HS a z) : hs z ≠ none := by
  suffices general : ∀ a b, HS a b → hs b = none → ∃ n, run n a = none by
    intro stuck
    obtain ⟨n, e⟩ := general _ _ h stuck
    have long : run (k+n) a = none := by rw [Nat.add_comm, plus, e]; rfl
    rw [plus, eq] at long
    exact forever n long
  intro a b r e
  induction r with
  | refl => exact ⟨1, by rw [run, e]; rfl⟩
  | step g _ ih =>
    obtain ⟨n, p⟩ := ih e
    exact ⟨n+1, by rw [run, g]; exact p⟩

/-- No weak-head normal form, even with an arbitrary argument. -/
theorem weak (t z : Term) (h : HS (X ◇ w ◇ t) z) : hs z ≠ none :=
  never (t := state t) 2 rfl (fun n => live n t) h

private theorem more {a b : Term} (n : Nat) (eq : run n a = some b) (u : Term) :
    run n (a ◇ u) = some (b ◇ u) := by
  induction n generalizing a with
  | zero =>
    simp only [run, Option.some.injEq] at eq
    subst a; rfl
  | succ n ih =>
    rw [run] at eq ⊢
    obtain ⟨v, e, r⟩ := Option.bind_eq_some_iff.mp eq
    rw [hs_app e]
    exact ih r

theorem four (z : Term) (h : HS (w ◇ w) z) : hs z ≠ none := by
  apply never (t := state D ◇ mirror) 4 rfl _ h
  intro n
  cases eq : run n (state D) with
  | none => exact False.elim (live n D eq)
  | some b => rw [more n eq]; exact nofun

private theorem stop {n : Nat} {t : Term} (h : H n t) : run (n+1) t = none := by
  induction h with
  | @done t e =>
    cases t with
    | var | lam => rfl
    | app f a =>
      change hs (f ◇ a) = none at e
      rw [run, e]
      rfl
  | @step t u n e _ ih =>
    cases t with
    | var => cases e
    | lam => rfl
    | app f a =>
      change hs (f ◇ a) = some u at e
      rw [run, e]
      exact ih

theorem three : hs (X ◇ w) = some (lam (state (var 0))) ∧ ¬ WN (X ◇ w) := by
  refine ⟨rfl, ?_⟩
  intro p
  have b : Beta (X ◇ w) (lam (state (var 0))) := hs_beta rfl
  have h := (wn_iff_N _).mp (WN.forward b p)
  obtain ⟨n, e⟩ := h.head_normalizes
  exact live (n+1) (var 0) (stop (H.lam_iff.mp e))

#print axioms four
#print axioms weak
#print axioms three
end Period.Loop
