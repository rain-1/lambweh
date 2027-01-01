import Growth

/-! The two tag maps for an odd base. One copy is d, and any odd
    number of copies greater than one acts by D. -/
namespace Thirty.Odd
set_option maxHeartbeats 3000000

def D (i j : Nat) : Nat :=
  if i = 0 then j else if i = 1 then 0 else
  if i = 2 then 1 else if i = 3 then (if E j then 2 else 0) else
  if i = 4 then 3 else if i = 5 then (if E j then 0 else 2) else
  if i = 6 then 1 else if i%2 = 1 then 0 else i-1

def d (i j : Nat) : Nat :=
  if i = 0 then j else if i = 1 then D j 0 else
  if i = 2 then (if E j then 0 else 1) else
  if i = 3 then (if E j then 2 else 0) else
  if i = 4 then (if E j then 1 else 3) else
  if i = 5 then (if E j then 0 else 2) else
  if i = 6 then (if E j then 5 else 1) else
  if i%2 = 1 then 0 else i-1

theorem high (i j : Nat) (hi : 7 ≤ i) : d i j = if i%2 = 1 then 0 else i-1 := by
  unfold d
  repeat' first | omega | split

theorem large (i j : Nat) (hi : 7 ≤ i) : D i j = if i%2 = 1 then 0 else i-1 := by
  unfold D
  repeat' first | omega | split

private theorem Dzero (j : Nat) :
    D j 0 < max 1 j ∧ D (D j 0) 1 = (if E j then 0 else 1) ∧ D (D (D j 0) 0) 0 = 0 := by
  by_cases h : j ≥ 7
  · rw [large _ _ h]
    by_cases hj : j%2 = 1
    · rw [ite_eq_left hj,ite_eq_right (by simp [E]; omega : ¬ E j = true)]
      exact ⟨by omega,rfl,rfl⟩
    rw [ite_eq_right hj,large _ 1 (by omega),large (j-1) 0 (by omega)]
    rw [ite_eq_left (by omega : (j-1)%2=1),ite_eq_left (by simp [E]; omega : E j = true)]
    exact ⟨by omega,rfl,rfl⟩
  have casesj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
  rcases casesj with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem bounded (i j : Nat) (hi : i > 0) : d i j < max i j := by
  by_cases h : i ≥ 7
  · rw [high _ _ h]; split <;> omega
  have casesi : i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases casesi with rfl|rfl|rfl|rfl|rfl|rfl
  · exact (Dzero j).1
  all_goals by_cases e : E j = true <;> simp [d,e] <;> omega

theorem recur (i j : Nat) (hi : 1 ≤ i) : d (i+1) j = D (d i j) i := by
  by_cases h : i ≥ 7
  · rw [high _ _ h,high _ _ (by omega)]
    by_cases e : i%2 = 1
    · rw [ite_eq_left e,ite_eq_right (by omega : ¬ (i+1)%2=1),Nat.add_sub_cancel]; rfl
    rw [ite_eq_right e,large _ _ (by omega),ite_eq_left (by omega : (i+1)%2=1),
      ite_eq_left (by omega : (i-1)%2=1)]
  have casesi : i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases casesi with rfl|rfl|rfl|rfl|rfl|rfl
  · exact (Dzero j).2.1.symm
  all_goals by_cases e : E j = true <;> simp [d,e] <;> decide

theorem cube (i j : Nat) : d i (d i (d i j)) = D i j := by
  by_cases h : 7 ≤ i
  · rw [high i _ h,large i _ h]
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rfl
  · exact (Dzero j).2.2
  all_goals by_cases e : E j = true <;>
    simp [d, D, e] <;> decide

theorem period (i j : Nat) : d i (d i (D i j)) = D i j := by
  by_cases h : 7 ≤ i
  · rw [high i _ h,large i _ h]
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rfl
  all_goals by_cases e : E j = true <;>
    simp [d, D, e] <;> decide

theorem power (i j a : Nat) (ha : 3 ≤ a) (ea : a%2=1) : it (d i) j a = D i j := by
  have aux (k : Nat) : it (d i) j (2*k+3) = D i j := by
    induction k with
    | zero => exact cube i j
    | succ k ih =>
      rw [show 2*(k+1)+3 = 2*k+3+1+1 by omega, it, it, ih, period]
  simpa only [show 2*((a-3)/2)+3=a by omega] using aux ((a-3)/2)

theorem remains (i j a : Nat) (hi : 0 < i) (ha : 0 < a) :
    it (d i) j a < max i j := by
  induction ha with
  | refl => exact bounded i j hi
  | @step a _ ih =>
    rw [it]
    have := bounded i (it (d i) j a) hi
    omega
