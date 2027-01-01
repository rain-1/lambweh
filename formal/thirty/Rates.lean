import Growth

/-! Accounting for iterations of a fixed hierarchy row.
    The input is always at least nine. No global monotonicity at zero is needed. -/
namespace Thirty.Odd

variable {x y m n i j a b : Nat}

theorem addSteps (f : Nat → Nat) (x i j : Nat) :
    it f x (i+j) = it f (it f x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [Nat.add_succ, it, ih, it]

theorem climbs (f : Nat → Nat) (hf : ∀ t, 0 < t → t < f t)
    (hx : 0 < x) (k : Nat) : x + k ≤ it f x k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    rw [it]
    have := hf (it f x k) (by omega)
    omega

theorem grows (r : Nat) : ∀ t, 0 < t → t < row r t := by
  induction r with
  | zero => intro t _; rw [row]; omega
  | succ r ih =>
    intro t ht
    rw [row]
    have := climbs _ ih ht t
    omega

theorem advance (r : Nat) (hx : 0 < x) (h : i ≤ j) :
    it (row r) x i + (j-i) ≤ it (row r) x j := by
  have := climbs _ (grows r) hx i
  have a := climbs _ (grows r) (show 0 < it (row r) x i by omega) (j-i)
  rwa [← addSteps, Nat.add_sub_of_le h] at a

theorem rank (hx : 0 < x) (h : i ≤ j) : row i x ≤ row j x := by
  induction h with
  | refl => exact Nat.le_refl _
  | @step r _ ih =>
    have g := advance r hx (show 1 ≤ x from hx)
    change row r x + (x-1) ≤ _ at g
    rw [row]; omega

theorem rowOne (x : Nat) : row 1 x = x+x := by
  have h (k : Nat) : it (row 0) x k = x+k := by
    induction k with
    | zero => rfl
    | succ k ih => rw [it,row,ih,Nat.add_assoc]
  exact h x

theorem rowTwo (x : Nat) : row 2 x = x*2^x := by
  have h (k : Nat) : it (row 1) x k = x*2^k := by
    induction k with
    | zero => simp [it]
    | succ k ih => rw [it,rowOne,ih,Nat.pow_succ,← Nat.mul_assoc,Nat.mul_two]
  exact h x

theorem exp40 (hx : 9 ≤ x) : 40*x ≤ 2^x := by
  induction hx with
  | refl => decide
  | @step k hk ih => have h : 9 ≤ k := hk; rw [Nat.pow_succ]; omega

theorem square (h : 2 ≤ i) (hx : 9 ≤ x) : 40*x*x ≤ row i x := by
  apply Nat.le_trans _ (rank (by omega) h)
  rw [rowTwo, Nat.mul_comm x]
  exact Nat.mul_le_mul_right _ (exp40 hx)

theorem product (h : 2 ≤ i) (hx : 9 ≤ x) (ha : a ≤ x) (hb : b ≤ x) :
    a*b ≤ row i x := by
  exact Nat.le_trans (Nat.mul_le_mul (by omega : a ≤ 40*x) hb) (square h hx)

theorem powers (h : 3 ≤ i) (hx : 9 ≤ x) (hu : n ≤ x) (ha : a ≤ x) (hb : b ≤ x) :
    b*n^a ≤ row i x := by
  have hl (k : Nat) : b*n^k ≤ it (row 2) x k := by
    induction k with
    | zero => simpa [it] using hb
    | succ k ih =>
      rw [it,Nat.pow_succ,← Nat.mul_assoc]
      have := climbs _ (grows 2) (by omega : 0 < x) k
      exact product (by decide) (by omega) ih (by omega)
  apply Nat.le_trans _ (rank (by omega) h)
  change _ ≤ it (row 2) x x
  have := advance 2 (by omega : 0 < x) ha
  have := hl a
  omega

def cost (m x k : Nat) := it (row (m+3)) x k

theorem plus (m x i j : Nat) : cost m x (i+j) = cost m (cost m x i) j :=
  addSteps _ _ _ _

theorem larger (hx : 9 ≤ x) (m k : Nat) : x ≤ cost m x k := by
  unfold cost
  have := climbs _ (grows (m+3)) (by omega : 0 < x) k
  omega

theorem spend (hx : 9 ≤ x) (h : i ≤ j) : cost m x i ≤ cost m x j := by
  unfold cost
  have := advance (m+3) (by omega : 0 < x) h
  omega

theorem compress (hx : 9 ≤ x) (h : i ≤ 40*x*x) :
    cost m x i ≤ cost (m+1) x 2 := by
  have g : 40*x*x ≤ row (m+1+3) x := square (by omega) hx
  have e : cost m x (x + row (m+1+3) x) = cost (m+1) x 2 := by
    rw [plus]; rfl
  rw [← e]
  exact spend hx (by omega)

theorem diagonal (hx : 9 ≤ m+5) (h : i ≤ 40*(m+5)*(m+5)) :
    cost m (m+5) i < A (m+5) := by
  apply Nat.lt_of_le_of_lt (compress hx h)
  change it (row (m+4)) (m+5) 2 < it (row (m+4)) (m+5) (m+5)
  have := advance (m+4) (by omega : 0 < m+5) (by omega : 2 ≤ m+5)
  omega
