import Comparison

/-! The period-four operator. All conversions are common β reducts. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def X := lam (lam (var 1 ◇ D ◇ var 0 ◇ var 1))
def src := lam (var 0 ◇ var 0 ◇ var 0) ◇ X
def x (i : Nat) := nest X i D

theorem closed (i : Nat) : ren Nat.succ (x i) = x i := by
  unfold x
  rw [ren_nest]
  rfl

theorem unfoldX (i : Nat) (y : Term) :
    Conv (x (i+1) ◇ y) (x i ◇ D ◇ y ◇ x i) := by
  change Conv (X ◇ x i ◇ y) _
  apply Conv.ofRed
  refine .step (.fn (.root _ _)) (.step (.root _ _) ?_)
  have cancel : sub (scons y var) (ren Nat.succ (x i)) = x i := by
    rw [sub_ren]
    exact sub_var _
  simp only [inst, sub, up, scons, cancel]
  exact .refl _

theorem atom (i : Nat) (hi : 0 < i) : Conv (x i) (block (x i) 1) := by
  cases i with
  | zero => omega
  | succ j =>
    have h : Red (X ◇ x j) (lam (x j ◇ D ◇ var 0 ◇ x j)) := by
      refine .step (.root _ _) ?_
      simp only [inst, sub, up, scons, closed]
      exact .refl _
    have c := church_first 1 (x (j+1))
    rw [closed, nest, nest] at c
    obtain ⟨z, r, s⟩ := unfoldX j (var 0)
    exact ⟨lam z, h.trans (.lam s), c.trans (.lam r)⟩

def Big (a : Nat) := 4 ≤ a ∧ a % 2 = 0
def Good (j a : Nat) := if j = 0 then 2 ≤ a ∧ a % 2 = 0 else 0 < a
def V (j a : Nat) := if j = 0 then C a else block (x j) a

def T (i j : Nat) :=
  if i = 1 then (if j % 4 = 3 then j-1 else 0)
  else if i % 4 = 1 then 0
  else if i % 4 = 2 then (if j = 0 then i-1 else if j % 4 = 1 then 0 else j-1)
  else if i % 4 = 3 then i-1
  else if j % 2 = 0 then i-1 else 0

theorem Big.good {a : Nat} (h : Big a) (j : Nat) : Good j a := by
  unfold Good
  unfold Big at h
  split <;> omega

theorem goodPos {j a : Nat} (h : Good j a) : 0 < a := by
  unfold Good at h
  split at h <;> omega

theorem Vatom (i : Nat) (hi : 0 < i) : Conv (x i) (V i 1) := by
  rw [V, ite_eq_right (by omega)]
  exact atom i hi

theorem liftNest (a : Term) (n : Nat) {s t : Term} (h : Conv s t) :
    Conv (nest a n s) (nest a n t) := by
  induction n with
  | zero => exact h
  | succ n ih => exact ih.right a

end Period
