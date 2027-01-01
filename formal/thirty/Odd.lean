import OddTrace

/-! The numerical branch of the thirty-bit program, including the small inputs. -/
namespace Thirty.Odd
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
variable {u i j a b k x : Nat} {t : T}

-- The first call of L gives X_u. The second leaves the tag given below.
-- Every subsequent call preserves that tag.
def mid (u : Nat) : Nat := if u=3 then 1 else if u=5 then 3 else u

theorem bounds (hu : 3 ≤ u) : 0 < mid u ∧ mid u ≤ u := by
  unfold mid
  repeat' first | omega | split

theorem firstPair (hu : 3 ≤ u) (eu : u%2=1) :
    d u 1 = D u 1 ∧ D (path u (u-1)) u = mid u := by
  by_cases h : 7 ≤ u
  · rw [high _ _ h,large _ _ h,bottom h eu]
    exact ⟨rfl,by simp [mid,D,show u ≠ 3 by omega,show u ≠ 5 by omega]⟩
  rcases (show u=3 ∨ u=5 by omega) with rfl|rfl <;> decide

theorem back (hu : 3 ≤ u) (eu : u%2=1) (k : Nat) (hk : 0 < k) :
    it (d (mid u)) (path u (mid u-1)) k = 0 := by
  have h : d (mid u) (path u (mid u-1)) = 0 ∧ d (mid u) 0 = 0 := by
    by_cases q : 7 ≤ u
    · rw [show mid u = u by unfold mid; repeat' first | omega | split,
          high u _ q,high u 0 q,ite_eq_left eu]
      exact ⟨rfl,rfl⟩
    rcases (show u=3 ∨ u=5 by omega) with rfl|rfl <;> decide
  induction hk with
  | refl => exact h.1
  | step _ ih => rw [it,ih,h.2]

theorem middle (hu : 3 ≤ u) (eu : u%2=1) (cap : Cap u u)
    (hx : 9 ≤ x) (ux : u ≤ x) (k : Nat) (hk : 2 ≤ k) :
    Out u (mid u) (iter L k (C u)) (cost u x (toll u*(k-1))) := by
  obtain ⟨eq,h⟩ := firstPair hu eu
  induction hk with
  | refl =>
    rw [← h,show 2-1=1 by rfl,Nat.mul_one]
    exact call cap (Nat.le_refl u) (by omega) hx ux eq (by decide : 1%2=1)
      (by omega) ((base u u).pre (first u)) rfl (pathBound (Nat.le_refl u) (by omega))
      (.inl (by omega))
  | @step k hk ih =>
    obtain ⟨b,l,e,s,p⟩ := ih
    obtain ⟨ip,hi⟩ := bounds hu
    have up := larger hx u (toll u*(k-1))
    have ans := call cap hi ip (by omega) (by omega) eq e s p
      (back hu eu (b-1) (by omega)) (by omega) (.inr l)
    rw [← plus,← Nat.mul_succ,show (k-1).succ=k by have hk2 : 2 ≤ k := hk; omega] at ans
    exact ans

def total (u : Nat) := toll u * (u-1) + 8*(u-1)

theorem finalState (hu : 3 ≤ u) (eu : u%2=1) (hx : 9 ≤ x) (ux : u ≤ x) :
    Out u (path (mid u) (u-1)) (P ⬝ C u) (cost u x (total u)) := by
  have cap : Cap u u := capAll hu eu u
  obtain ⟨a,l,e,s,p⟩ := middle hu eu cap hx ux u (by omega)
  have up := larger hx u (toll u * (u-1))
  have ans := feed cap (bounds hu).2 (by omega : u-1 ≤ u) (by omega)
    (by omega) (by omega) s p (.inr ⟨l,e⟩)
  rw [← plus] at ans
  exact ans.pre (launch u (by omega))

theorem finalZero (hu : 5 ≤ u) (eu : u%2=1) : path (mid u) (u-1) = 0 := by
  by_cases h : u=5
  · subst u; decide
  rw [show mid u = u by unfold mid; repeat' first | omega | split]
  exact bottom (by omega) eu

theorem price (hu : 5 ≤ u) :
    total u + 2 ≤ 40*(u+5)*(u+5) := by
  unfold total toll
  rw [← Nat.add_mul]
  have h := Nat.mul_le_mul (by omega : 8*u+16+8 ≤ 40*(u+5))
    (by omega : u-1 ≤ u+5-1)
  have e := Nat.mul_succ (40*(u+5)) (u+5-1)
  rw [show (u+5-1).succ=u+5 by omega] at e
  omega

theorem numerical (hu : 5 ≤ u) (eu : u%2=1) :
    ∃ b, 3 ≤ b ∧ b%2=1 ∧ Red (P ⬝ C u) (C (u^b)) ∧
    Closed (C (u^b)) ∧ Normal (C (u^b)) ∧
    bits (C (u^b)) = 5*u^b+6 ∧ bits (C (u^b)) < A (u+5) := by
  have hx : 9 ≤ u+5 := by omega
  have ans := finalState (by omega) eu hx (by omega)
  rw [finalZero hu eu] at ans
  obtain ⟨b,l,e,s,p⟩ := ans
  refine ⟨b,l,e,p.num (by omega),numeral_closed _,numeral_normal _,numeral_bits _,?_⟩
  rw [numeral_bits]
  apply Nat.lt_of_le_of_lt _ (diagonal hx (price hu))
  rw [plus]
  let y := cost u (u+5) (total u)
  have gy : u+5 ≤ y := larger hx _ _
  have bound : 1*u^b ≤ cost u y 1 :=
    powers (i:=u+3) (x:=y) (by omega) (by omega) (by omega) s (by omega)
  have g : y ≤ cost u y 1 := larger (by omega) _ _
  have sq : 40*cost u y 1*cost u y 1 ≤ cost u y 2 :=
    square (i:=u+3) (x:=cost u y 1) (by omega) (by omega)
  have z := Nat.mul_le_mul_left (40*cost u y 1) (by omega : 1 ≤ cost u y 1)
  change 5*u^b+6 ≤ cost u y 2
  omega

theorem three :
    ∃ w, Red (P ⬝ C 3) (lam w) ∧ Closed (lam w) ∧ Normal (lam w) ∧ ∀ z, w ≠ lam z := by
  obtain ⟨b,_,_,_,p⟩ := finalState (u:=3) (x:=9) (by decide) rfl (by decide) (by decide)
  obtain ⟨w,r,⟨h,s,q⟩,_⟩ := readout (by decide) (by decide) p
  exact ⟨w,r,s,h,q⟩

theorem one : Red (P ⬝ C 1) (lam (var 0 ⬝ C 1)) ∧
    Closed (lam (var 0 ⬝ C 1)) ∧ Normal (lam (var 0 ⬝ C 1)) := by
  refine ⟨?_,by simp [Closed,C,iter,Scoped],by simp [C,iter,Normal]⟩
  have h : Red (P ⬝ C 1) (L ⬝ C 1) := launch 1 (by decide)
  have g := Red.beta (lam (var 1 ⬝ var 0 ⬝ var 1)) (C 1)
  simp [sub] at g
  exact h.trans ((first 1).trans (g.trans (.under (C_iter 1 (var 0) (C 1)))))

#print axioms Thirty.Odd.numerical
#print axioms Thirty.Odd.three
#print axioms Thirty.Odd.one
