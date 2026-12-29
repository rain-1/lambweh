import BLC.Core

/-!
Directed β-reductions for Church numerals in Lambweh's de Bruijn syntax.
The exponent calculation is adapted from Church Growth's Church/Beta.lean.
All terms in the iteration lemmas may be open.
-/
namespace Square
open BLC BLC.Term

def nest (a : Term) : Nat → Term → Term
  | 0, t => t
  | n+1, t => app a (nest a n t)

def C (n : Nat) := lam (lam (nest (var 1) n (var 0)))

theorem ren_nest (r : Nat → Nat) (a : Term) (n : Nat) (t : Term) :
    ren r (nest a n t) = nest (ren r a) n (ren r t) := by
  induction n <;> simp_all only [nest, ren]

theorem sub_nest (s : Nat → Term) (a : Term) (n : Nat) (t : Term) :
    sub s (nest a n t) = nest (sub s a) n (sub s t) := by
  induction n <;> simp_all only [nest, sub]

theorem ren_C (r : Nat → Nat) (n : Nat) : ren r (C n) = C n := by
  simp only [C, ren, ren_nest]
  rfl

theorem sub_C (s : Nat → Term) (n : Nat) : sub s (C n) = C n := by
  simp only [C, sub, sub_nest]
  rfl

theorem nest_add (a : Term) (m n : Nat) (t : Term) :
    nest a (m+n) t = nest a m (nest a n t) := by
  induction m with
  | zero => rw [Nat.zero_add, nest]
  | succ m ih => rw [Nat.succ_add, nest, nest, ih]

theorem nest_congr (a : Term) (n : Nat) {t u : Term} (h : Red t u) :
    Red (nest a n t) (nest a n u) := by
  induction n with
  | zero => exact h
  | succ n ih => exact Red.app (.refl _) ih

/-- Every call to a block contributes k copies of the inner operator. -/
theorem nest_mul {a b : Term} {k : Nat}
    (h : ∀ t, Red (app a t) (nest b k t)) (n : Nat) (t : Term) :
    Red (nest a n t) (nest b (k*n) t) := by
  induction n with
  | zero => rw [Nat.mul_zero]; exact .refl _
  | succ n ih =>
    rw [Nat.mul_succ, Nat.add_comm (k*n) k, nest_add b]
    exact (h _).trans (nest_congr _ _ ih)

theorem church_first (n : Nat) (a : Term) :
    Red (app (C n) a) (lam (nest (ren Nat.succ a) n (var 0))) := by
  unfold C
  refine .step (.root _ _) ?_
  simp only [inst, sub, sub_nest]
  exact .refl _

theorem church_apply (n : Nat) (a t : Term) :
    Red (app (app (C n) a) t) (nest a n t) := by
  refine ((church_first n a).app (.refl t)).trans (.step (.root _ _) ?_)
  have cancel : sub (scons t var) (ren Nat.succ a) = a := by
    rw [sub_ren]
    exact sub_var _
  simp only [inst, sub_nest, cancel]
  exact .refl _

theorem nest_church (n m : Nat) (a t : Term) :
    Red (app (nest (C n) m a) t) (nest a (n^m) t) := by
  induction m generalizing t with
  | zero => rw [Nat.pow_zero]; exact .refl _
  | succ m ih =>
    rw [Nat.pow_succ]
    exact (church_apply _ _ _).trans (nest_mul ih n t)

/-- A positive exponent supplies a first call to the numeral. That call
    exposes the second binder, so the proof needs no η-expansion. -/
theorem church_pow_succ (m n : Nat) :
    Red (app (C (m+1)) (C n)) (C (n^(m+1))) := by
  have h := church_first (m+1) (C n)
  rw [ren_C, nest] at h
  refine h.trans (.lam ?_)
  have g := church_first n (nest (C n) m (var 0))
  rw [ren_nest, ren_C, ren] at g
  refine g.trans ?_
  rw [Nat.pow_succ]
  exact .lam (nest_mul (nest_church n m (var 1)) n (var 0))

theorem church_pow (a b : Nat) (ha : 0 < a) (_hb : 0 < b) :
    Red (app (C a) (C b)) (C (b^a)) := by
  cases a with
  | zero => exact False.elim (Nat.not_lt_zero _ ha)
  | succ m => exact church_pow_succ m b

end Square
