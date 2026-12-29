import Numerals
import Scan

/-!
The output family shared by the 46-bit nested square and 48-bit spine.
Both recursive copies occur at the same binder depth.
-/
namespace Square
open BLC BLC.Term

def branch (a : Term) := lam (app (app (var 0) a) (var 0))

def tree (a : Term) : Nat → Term
  | 0 => var 0
  | n+1 => app (app (tree a n) a) (tree a n)

theorem branch_apply (a x : Term) (hc : ∀ s, sub s a = a) :
    Red (app (branch a) x) (app (app x a) x) := by
  refine .step (.root _ _) ?_
  simp only [inst, sub, hc, scons]
  exact .refl _

theorem nest_branch (a : Term) (n : Nat) (hc : ∀ s, sub s a = a) :
    Red (nest (branch a) n (var 0)) (tree a n) := by
  induction n with
  | zero => exact .refl _
  | succ n ih =>
    exact (Red.app (.refl _) ih).trans (branch_apply _ _ hc)

private theorem var_normal (i : Nat) : Normal (var i) := by
  intro u h
  cases h

private theorem lam_normal {b : Term} (hn : Normal b) : Normal (lam b) := by
  intro u h
  cases h with
  | lam r => exact hn _ r

theorem normal_tree (a : Term) (n : Nat) (hn : Normal a) :
    Neutral (tree a n) = true ∧ Normal (tree a n) := by
  induction n with
  | zero => exact ⟨rfl, var_normal 0⟩
  | succ n ih =>
    obtain ⟨neu, norm⟩ := ih
    exact ⟨neu, neutral_normal_app neu (neutral_normal_app neu norm hn) norm⟩

theorem normal_D : Normal (C 2) := by
  exact lam_normal (lam_normal
    (neutral_normal_app rfl (var_normal 1) (neutral_normal_app rfl (var_normal 1) (var_normal 0))))

theorem normal_L : Normal (branch (C 2)) :=
  lam_normal (normal_tree _ 1 normal_D).2

theorem tree_size (a : Term) (n : Nat) :
    size (tree a n) + (size a + 4) = (size a + 6) * 2^n := by
  induction n with
  | zero => simp only [tree, size, Nat.pow_zero, Nat.mul_one]; omega
  | succ n ih =>
    rw [tree, size, size, Nat.pow_succ, ← Nat.mul_assoc, ← ih]
    omega

theorem tree_result (a : Term) (n : Nat) (hc : ∀ s, sub s a = a)
    (hr : ren Nat.succ (branch a) = branch a) (hn : Normal a) :
    Red (app (C n) (branch a)) (lam (tree a n)) ∧ Normal (lam (tree a n)) ∧
      size (lam (tree a n)) = (size a + 6) * 2^n - (size a + 2) := by
  have h := church_first n (branch a)
  rw [hr] at h
  refine ⟨h.trans (.lam (nest_branch a n hc)), lam_normal (normal_tree a n hn).2, ?_⟩
  rw [size, ← tree_size]
  omega

end Square
