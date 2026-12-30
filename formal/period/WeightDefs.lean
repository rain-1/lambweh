import Reversal
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

abbrev X := Reversal.X

def Base (n : Nat) := 4 ≤ n ∧ n % 2 = 0 ∧ n % 3 ≠ 0
def Strong (w : Nat) := 8 ≤ w ∧ w % 12 = 4
def Weight (n w : Nat) := w = n ∨ Strong w
def val (n : Nat) : Nat → Nat → Term
  | 0, w => C w
  | j+1, w => C w ◇ X n (j+1)

variable {n w z : Nat}

theorem Weight.ge (h : Weight n w) (hn : Base n) : 4 ≤ w := by
  rcases h with rfl | h
  · exact hn.1
  · have := h.1
    omega

theorem powStrong (hn : Base n) (hw : Weight n w) : Strong (n^w) ∧ w + 2 ≤ n^w := by
  have hw8 := hw.ge hn
  obtain ⟨h, heven, r⟩ := hn
  have even : w % 2 = 0 := by unfold Weight Strong at hw; omega
  have sq : n^2 % 12 = 4 := by
    have m : n%12 = 2 ∨ n%12 = 4 ∨ n%12 = 8 ∨ n%12 = 10 := by omega
    rw [Nat.pow_two, Nat.mul_mod]
    rcases m with e|e|e|e <;> rw [e]
  have he (k : Nat) : n^(2*(k+1)) % 12 = 4 := by
    induction k with
    | zero => exact sq
    | succ k ih =>
      rw [Nat.mul_succ 2 (k+1), Nat.pow_add, Nat.mul_mod, ih, sq]
  have grow : w + 4 ≤ n^w := by
    have := Nat.mul_le_mul h (Nat.lt_of_lt_of_le (Nat.lt_two_pow_self (n := w-1))
      (Nat.pow_le_pow_left (by omega : 2 ≤ n) (w-1)))
    rw [← Nat.pow_succ', Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)] at this
    omega
  exact ⟨⟨by omega, by rw [show w = 2*(w/2-1+1) by omega]; exact he _⟩,by omega⟩

theorem diag (hn : Base n) (i : Nat) : Red (X n i ◇ X n i) (C (B n)) := by
  induction i with
  | zero => exact church_pow _ _ (by have := hn.1; omega) (by have := hn.1; omega)
  | succ i ih => exact (turn n i _).trans ((turn n i _).trans ih)

theorem pairEq (hn : Base n) (hz : Weight n z) (i : Nat) :
    Red (nest (X n (i+2)) 2 (C z)) (nest (X n (i+1)) (z-1) (C (B n))) := by
  have h := (turn n (i+1) (C z)).app (Red.refl (X n (i+1)))
  have a := (turn n (i+1) (X n (i+2) ◇ C z)).trans (h.trans (church_apply _ _ _))
  have := hz.ge hn
  rw [show z = z-1+1 by omega, nest_add] at a
  rw [Nat.sub_add_cancel (by omega : 1 ≤ z)] at a
  exact a.trans (nest_congr _ _ (diag hn _))
end Period.Credit
