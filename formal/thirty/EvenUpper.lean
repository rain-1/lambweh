import Main
import EvenCost

/-! Pay for both the last pair and the complete readout with a single
diagonal. In particular the shift is five in the input, rather than
two extra iterations. -/
namespace Thirty.Upper
open Church.Beta Church.Beta.T
open Thirty.Odd (cost larger plus grows climbs rank square)
local infixl:70 " ⬝ " => T.app
variable {n u x y i j k : Nat}

theorem rowStrict (r : Nat) (hx : 0 < x) (h : x < y) : row r x < row r y := by
  induction r generalizing x y with
  | zero => simp [row,h]
  | succ r ih =>
    have g (a : Nat) : it (row r) x a < it (row r) y a := by
      induction a with
      | zero => exact h
      | succ a ia =>
        have := climbs _ (grows r) hx a
        exact ih (by omega) ia
    have ht := Odd.advance r (by omega : 0 < y) (by omega : x ≤ y)
    rw [row,row]
    have := g x
    omega

/-- Use x+2 as the initial size estimate even when x=7. It is
strictly below the first application of the row inside A(x). -/
theorem room (hx : 7 ≤ x) (hk : k+1 ≤ x) :
    cost (x-5+1) (x+2) k + (x-(k+1)) < A x := by
  have st (i : Nat) :
      it (row (x-1)) (x+2) i < it (row (x-1)) x (i+1) := by
    induction i with
    | zero =>
      have g := rank (by omega : 0 < x) (by omega : 1 ≤ x-1)
      rw [Odd.rowOne] at g
      change x+2 < row (x-1) x
      omega
    | succ i ih =>
      have g := climbs _ (grows (x-1)) (by omega : 0 < x+2) i
      exact rowStrict (x-1) (by omega) ih
  have a := Odd.advance (x-1) (by omega : 0 < x) hk
  have b := st k
  have e : A x = it (row (x-1)) x x := by
    unfold A
    conv => lhs; arg 1; rw [← Nat.sub_add_cancel (by omega : 1 ≤ x)]
    rfl
  unfold cost
  rw [e,show x-5+1+3=x-1 by omega]
  omega

/-- The base u may grow repeatedly, while the unreduced suffix stays at n. -/
theorem journey (hn : 2 ≤ n) (en : n%2=0) (nu : n ≤ u) (eu : u%2=0)
    (ux : u+5 ≤ x) (h : Nat) (hh : 1 ≤ h) :
    ∃ w, Red (chain n (iter L (2*h) (C u)) (n-1)) (lam w) ∧ Rigid w ∧
      bits (lam w) < it A x h := by
  induction hh generalizing x u with
  | refl =>
    obtain ⟨z,r,ez,l,b⟩ := pairBound (x:=x+2) (by omega) eu (by omega : u ≤ x-5)
      (by omega) (by omega)
    have g := larger (by omega : 9 ≤ x+2) (x-5+1) 2
    obtain ⟨w,p,s,c⟩ := tailBound hn en (by omega : n ≤ x-5) (by omega) ez b
      (by omega) (by omega)
    rw [← plus] at c
    have d := room (by omega : 7 ≤ x) (by omega : 2+4+1 ≤ x)
    refine ⟨w,(inside r _ _).trans p,s,?_⟩
    change bits (lam w) < A x
    omega
  | @step h _ ih =>
    obtain ⟨z,r,ez,l,b⟩ := pairBound (x:=x+2) (by omega) eu (by omega : u ≤ x-5)
      (by omega) (by omega)
    have d := room (by omega : 7 ≤ x) (by omega : 2+1 ≤ x)
    obtain ⟨w,p,s,c⟩ := ih (by omega) ez (by omega : z+5 ≤ A x)
    rw [Nat.mul_succ,iter_add,show h.succ=1+h by omega,Odd.addSteps]
    exact ⟨w,(inside (iter_congr L (2*h) r) _ _).trans p,s,c⟩

theorem diagonalStrict (hx : 0 < x) (h : x < y) : A x < A y :=
  Nat.lt_of_lt_of_le (rowStrict x hx h) (rank (by omega) (by omega))

theorem diagonalGrows : ∀ t, 0 < t → t < A t := fun t => grows t t

theorem belowNext (hn : 2 ≤ n) (k : Nat) :
    it A (n+5) k < it A n (k+1) := by
  induction k with
  | zero =>
    have h := rank (by omega : 0 < n) hn
    rw [Odd.rowTwo] at h
    have q := Nat.mul_le_mul_left n (Nat.pow_le_pow_right (by decide : 0 < 2) hn)
    change n*4 ≤ _ at q
    change n+5 < row n n
    omega
  | succ k ih =>
    have g := climbs _ diagonalGrows (by omega : 0 < n+5) k
    exact diagonalStrict (by omega) ih

theorem upper (hn : 2 ≤ n) (en : n%2=0) :
    ∃ w, Red (P ⬝ C n) (lam w) ∧ Closed (lam w) ∧ Normal (lam w) ∧
      (∀ y, w ≠ lam y) ∧ bits (lam w) < it A (n+5) (n/2) := by
  obtain ⟨w,r,⟨f,c,q⟩,s⟩ := journey hn en (Nat.le_refl n) en
    (Nat.le_refl (n+5)) (n/2) (by omega)
  rw [show 2*(n/2)=n by omega] at r
  exact ⟨w,(launch n (by omega)).trans r,c,f,q,s⟩

#print axioms Thirty.Upper.upper
