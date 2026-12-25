import BLC.Decide

/-! Kernel-checked classification of all terms with `size + 2 * fvb ≤ 24`. -/
namespace BLC.Bound24
open Term

theorem c0 : checkLen 100 20 24 0 = true := by decide +kernel
theorem c1 : checkLen 100 20 24 1 = true := by decide +kernel
theorem c2 : checkLen 100 20 24 2 = true := by decide +kernel
theorem c3 : checkLen 100 20 24 3 = true := by decide +kernel
theorem c4 : checkLen 100 20 24 4 = true := by decide +kernel
theorem c5 : checkLen 100 20 24 5 = true := by decide +kernel
theorem c6 : checkLen 100 20 24 6 = true := by decide +kernel
theorem c7 : checkLen 100 20 24 7 = true := by decide +kernel
theorem c8 : checkLen 100 20 24 8 = true := by decide +kernel
theorem c9 : checkLen 100 20 24 9 = true := by decide +kernel
theorem c10 : checkLen 100 20 24 10 = true := by decide +kernel
theorem c11 : checkLen 100 20 24 11 = true := by decide +kernel
theorem c12 : checkLen 100 20 24 12 = true := by decide +kernel
theorem c13 : checkLen 100 20 24 13 = true := by decide +kernel
theorem c14 : checkLen 100 20 24 14 = true := by decide +kernel
theorem c15 : checkLen 100 20 24 15 = true := by decide +kernel
theorem c16 : checkLen 100 20 24 16 = true := by decide +kernel
theorem c17 : checkLen 100 20 24 17 = true := by decide +kernel
theorem c18 : checkLen 100 20 24 18 = true := by decide +kernel
theorem c19 : checkLen 100 20 24 19 = true := by decide +kernel
theorem c20 : checkLen 100 20 24 20 = true := by decide +kernel
theorem c21 : checkLen 100 20 24 21 = true := by decide +kernel
theorem c22 : checkLen 100 20 24 22 = true := by decide +kernel
theorem c23 : checkLen 100 20 24 23 = true := by decide +kernel
theorem c24 : checkLen 100 20 24 24 = true := by decide +kernel

theorem checked (n : Nat) (h : n ≤ 24) : checkLen 100 20 24 n = true := by
  match n, h with
  | 0, _ => exact c0
  | 1, _ => exact c1
  | 2, _ => exact c2
  | 3, _ => exact c3
  | 4, _ => exact c4
  | 5, _ => exact c5
  | 6, _ => exact c6
  | 7, _ => exact c7
  | 8, _ => exact c8
  | 9, _ => exact c9
  | 10, _ => exact c10
  | 11, _ => exact c11
  | 12, _ => exact c12
  | 13, _ => exact c13
  | 14, _ => exact c14
  | 15, _ => exact c15
  | 16, _ => exact c16
  | 17, _ => exact c17
  | 18, _ => exact c18
  | 19, _ => exact c19
  | 20, _ => exact c20
  | 21, _ => exact c21
  | 22, _ => exact c22
  | 23, _ => exact c23
  | 24, _ => exact c24
  | k+25, h => omega

/-- A term of at most 24 bits (closed, or open within the bound) has a beta-normal form
exactly when the computable verdict says it does. -/
theorem full (t : Term) (h : size t + 2 * fvb t ≤ 24) : diverges 100 t = false ↔ WN t := by
  have k := classification 100 20 24 checked t h
  cases e : diverges 100 t with
  | false =>
    refine ⟨fun _ => ?_, fun _ => rfl⟩
    exact Classical.byContradiction (fun c => by have := k.mpr c; rw [e] at this; cases this)
  | true => exact ⟨fun q => (by cases q), fun w => absurd w (k.mp e)⟩

/-- Closed programs. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ 24) : diverges 100 t = false ↔ WN t :=
  full t (by omega)

/- Sanity: the verdict on Ω and on (λx. x x)(λx. x). -/
example : diverges 100 (app (lam (app (var 0) (var 0))) (lam (app (var 0) (var 0)))) = true := by decide +kernel
example : diverges 100 (app (lam (app (var 0) (var 0))) (lam (var 0))) = false := by decide +kernel

#print axioms classification
#print axioms closed

end BLC.Bound24
