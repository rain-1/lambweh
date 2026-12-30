import LastSwap

/-! On odd inputs each pair of calls preserves a numerical state. A
    positive block loses two levels per outer update, giving an exact
    first return time. The shifted orbit starts too high to return. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

namespace Odd

def Input (n : Nat) : Prop := 3 ≤ n ∧ n % 2 = 1
def Count (n z : Nat) : Prop := n ≤ z ∧ z % 2 = 1

variable {n z w p : Nat}

theorem power (hn : Input n) (hz : 1 ≤ z) : Count n (n^z) := by
  obtain ⟨h,r⟩ := hn
  refine ⟨Feedback.power (by omega) hz, ?_⟩
  suffices q : ∀ i, n^i % 2 = 1 from q z
  intro i
  induction i with
  | zero => rfl
  | succ i ih => rw [Nat.pow_succ, Nat.mul_mod, ih, r]

theorem big (hn : Input n) : Count n (B n) := power hn (by have := hn.1; omega)

theorem diagonal (hn : Input n) (i : Nat) :
    Red (X n i ◇ X n i) (C (B n)) := by
  have := hn.1
  induction i with
  | zero => exact church_pow _ _ (by omega) (by omega)
  | succ i ih => exact (turn n i _).trans ((turn n i _).trans ih)

theorem evenRun {i : Nat}
    (h : ∀ u, Count n u → ∃ v, Count n v ∧ Red (nest (X n i) 2 (C u)) (C v))
    (hz : Count n z) (k : Nat) :
    ∃ v, Count n v ∧ Red (nest (X n i) (2*k) (C z)) (C v) := by
  induction k with
  | zero => exact ⟨z,hz,.refl _⟩
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm (2*k), nest_add]
    obtain ⟨u,hu,r⟩ := ih
    obtain ⟨v,hv,s⟩ := h u hu
    exact ⟨v,hv,(nest_congr _ _ r).trans s⟩

theorem pair (hn : Input n) (i : Nat) :
    ∀ z, Count n z → ∃ v, Count n v ∧ Red (nest (X n (i+1)) 2 (C z)) (C v) := by
  have n3 := hn.1
  induction i with
  | zero =>
    intro z hz
    have z3 := hz.1
    have step (u : Nat) (hu : 1 ≤ u) : Red (X n 1 ◇ C u) (C (n^u)) :=
      (turn n 0 _).trans (church_pow _ _ hu (by omega))
    have go := power (z := z) hn (by omega)
    have h := go.1
    exact ⟨_,power hn (by omega : 1 ≤ n^z),
      ((Red.refl _).app (step z (by omega))).trans (step _ (by omega))⟩
  | succ i ih =>
    intro z hz
    obtain ⟨v,hv,r⟩ := evenRun ih (big hn) (z/2)
    have a := (turn n (i+1) (C z)).app (Red.refl (X n (i+1)))
    have b := (turn n (i+1) (X n (i+2) ◇ C z)).trans (a.trans (church_apply _ _ _))
    have c : Red (nest (X n (i+1)) (2*(z/2)) (nest (X n (i+1)) 1 (X n (i+1)))) (C v) :=
      (nest_congr _ _ (diagonal hn (i+1))).trans r
    rw [← nest_add, show 2*(z/2)+1 = z by have := hz.2; omega] at c
    exact ⟨_,hv,b.trans c⟩

theorem oddRun (hn : Input n) (i : Nat) (hz : Count n z) (k : Nat) (hk : k%2=1) :
    ∃ v, Count n v ∧ Red (nest (X n (i+1)) k (C z)) (C v ◇ X n i) := by
  obtain ⟨v,hv,r⟩ := evenRun (pair hn i) hz (k/2)
  rw [show k = 2*(k/2)+1 by omega, nest]
  exact ⟨_,hv,((Red.refl _).app r).trans (turn n i _)⟩

theorem before (hn : Input n) (d : Nat) (hw : Count n w) :
    ∃ v, Count n v ∧ Red (C w ◇ X n (d+2) ◇ R) (C v ◇ X n (d+1)) := by
  have n3 := hn.1
  obtain ⟨h,r⟩ := hw
  obtain ⟨v,hv,s⟩ := oddRun hn (d+1) (big hn) (w-2) (by omega)
  have st : Red (nest (X n (d+2)) 2 R) (C (B n)) :=
    ((Red.refl _).app (turn n (d+1) R)).trans (diagonal hn _)
  have pre := (nest_congr _ _ st).trans s
  rw [← nest_add, Nat.sub_add_cancel (by omega : 2 ≤ w)] at pre
  exact ⟨v,hv,(church_apply _ _ _).trans pre⟩

theorem down (hn : Input n) (d : Nat) (hw : Count n w) :
    ∃ v, Count n v ∧ Red (L n ◇ (C w ◇ X n (d+2))) (C v ◇ X n d) := by
  obtain ⟨u,hu,r⟩ := before hn d hw
  obtain ⟨v,hv,s⟩ := oddRun hn d (show Count n n from ⟨Nat.le_refl _,hn.2⟩) u hu.2
  refine ⟨v,hv,.step (.root _ _) ?_⟩
  simp only [inst, sub, sub_C]
  exact (r.app (.refl _)).trans ((church_apply _ _ _).trans s)

theorem peel (hn : Input n) (d k : Nat) (hw : Count n w) :
    ∃ v, Count n v ∧ Red (nest (L n) k (C w ◇ X n (d + 2*k))) (C v ◇ X n d) := by
  induction k generalizing d with
  | zero => exact ⟨w,hw,.refl _⟩
  | succ k ih =>
    rw [show d+2*(k+1)=d+2+2*k by omega, nest]
    obtain ⟨u,hu,r⟩ := ih (d+2)
    obtain ⟨v,hv,s⟩ := down hn d hu
    exact ⟨_,hv,((Red.refl _).app r).trans s⟩

theorem orbit (hn : Input n) (d k : Nat) (e : p = d+2*k+1) :
    ∃ v, Count n v ∧ Red (nest (L n) (k+2) (C p)) (C v ◇ X n d) := by
  rw [e, nest_add]
  obtain ⟨v,hv,s⟩ := peel hn d k (show Count n n from ⟨Nat.le_refl _,hn.2⟩)
  have r : Red (nest (L n) 2 (C (d+2*k+1))) (C n ◇ X n (d+2*k)) :=
    ((Red.refl _).app (first _ _)).trans (second _ _)
  exact ⟨_,hv,(nest_congr _ _ r).trans s⟩

theorem back (hn : Input n) :
    ∃ v, Count n v ∧ Red (nest (L n) (n/2+2) (C n)) (C v) := by
  obtain ⟨u,hu,r⟩ := orbit (p := n) hn 0 (n/2) (by have := hn.2; omega)
  have n3 := hn.1
  have hu' := hu.1
  exact ⟨_,power hn (by omega : 1 ≤ u), r.trans (church_pow u n (by omega) (by omega))⟩

/-- With a positive but short second excursion, there is no further
    numeral. The first step alone has no pending composition block. -/
theorem later {t : Term} (hn : Input n) (p k : Nat)
    (hk : 0 < k) (short : 2*k ≤ p) (c : Red t (nest (L n) k (C p))) : Miss t := by
  by_cases eq : k = 1
  · rw [eq] at c
    cases p with
    | zero => omega
    | succ p => exact rowMiss p (n := n) (.ofRed (c.trans (first _ _)))
  let d := p - 2*(k-2) - 2
  obtain ⟨v,_,r⟩ := orbit (p := p) hn (d+1) (k-2) (by unfold d; omega)
  rw [Nat.sub_add_cancel (by omega : 2 ≤ k)] at r
  exact blockMiss d (.ofRed (c.trans r))

theorem missJ (hn : Input n) (h5 : 5 ≤ n) : Miss (prog ◇ C n) := by
  obtain ⟨v,hv,r⟩ := back hn
  have n1 := hn.2
  have nv := hv.1
  let k := n-(n/2+2)
  apply later hn v k (by unfold k; omega) (by unfold k; omega)
  refine (init n).trans ?_
  conv => lhs; arg 2; rw [show n = k+(n/2+2) by unfold k; omega]
  rw [nest_add]
  exact nest_congr _ _ r

/-- After n−1 updates of the shifted orbit, the height still exceeds
    one. Stop before supplying the final M to recover S itself. -/
theorem missS (hn : Input n) : Miss (swapped ◇ C n) := by
  have n3 := hn.1
  have high : 2*n ≤ B n := by
    have low := Nat.mul_le_mul_right n (by omega : 2 ≤ n)
    rw [← Nat.pow_two] at low
    exact Nat.le_trans low (Nat.pow_le_pow_right (by omega) (by omega : 2 ≤ n))
  let d := B n - 2*(n-3) - 3
  obtain ⟨u,hu,r⟩ := orbit (p := B n) hn (d+2) (n-3) (by unfold d; omega)
  rw [show n-3+2 = n-1 by omega] at r
  obtain ⟨v,_,s⟩ := before hn d hu
  apply blockMiss (n := n) (w := v) d
  exact (swapLast (n:=n) (i:=n-1) (by omega) (by omega)).trans
    (.ofRed ((r.app (.refl _)).trans s))

end Odd

theorem oddMiss {n : Nat} (hn : 5 ≤ n) (ho : n%2=1) :
    Miss (prog ◇ C n) ∧ Miss (swapped ◇ C n) :=
  ⟨Odd.missJ ⟨by omega,ho⟩ hn,Odd.missS ⟨by omega,ho⟩⟩

theorem three :
    (∃ z, Red (prog ◇ C 3) (C z)) ∧ Miss (swapped ◇ C 3) := by
  have h : Odd.Input 3 := by unfold Odd.Input; decide
  obtain ⟨v,_,r⟩ := Odd.back h
  exact ⟨⟨v,(init 3).trans r⟩, Odd.missS h⟩

#print axioms oddMiss
#print axioms three
end Period.Credit
