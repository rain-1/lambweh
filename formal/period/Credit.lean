import WeightDefs

/-! A numeral grows enough weight to cover an arbitrary stack height in
    two calls. The proof first counts one unit per application, using
    an extra unit of credit whenever the current block is positive. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal

private def Step (n i j w : Nat) : Prop :=
  ∃ k v, Weight n v ∧ k < max i j ∧ w ≤ v ∧ (0 < j → w + 2 ≤ v) ∧
    (j = 0 → k = 0 → w + 2 ≤ v) ∧ (Strong w → Strong v) ∧
    Red (app (X n i) (val n j w)) (val n k v)

theorem cancelCredit {n : Nat} (hn : Base n) (h a : Nat) :
    ∃ k v, Weight n v ∧ k < max (h+1) (a+1) ∧ n ≤ v ∧
      Red (app (X n (h+1)) (X n a)) (val n k v) := by
  have b := powStrong hn (show Weight n n from Or.inl rfl)
  induction h generalizing a with
  | zero =>
    cases a with
    | zero =>
      exact ⟨0,B n,.inr b.1,by omega,by unfold B; omega,(turn n 0 _).trans (diag hn 0)⟩
    | succ a =>
      cases a with
      | zero => exact ⟨0,B n,.inr b.1,by omega,by unfold B; omega,diag hn 1⟩
      | succ a =>
        exact ⟨a+1,n,.inl rfl,by omega,Nat.le_refl _,
          (turn n 0 _).trans (turn n (a+1) _)⟩
  | succ h ih =>
    cases a with
    | zero =>
      exact ⟨h+1,n,.inl rfl,by omega,Nat.le_refl _,turn n (h+1) _⟩
    | succ a =>
      obtain ⟨k,v,hv,hk,hl,r⟩ := ih a
      exact ⟨k,v,hv,by omega,hl,(turn n (h+1) _).trans ((turn n a _).trans r)⟩

private def extra (j : Nat) := if j = 0 then 0 else 1

/-- Each action adds a unit to the padded weight. A call on a
    numeral may only deliver its unit as a positive block. -/
private theorem accrue {n i d j w : Nat} (hi : i ≤ d) (hj : j < d) (hw : Weight n w)
    (step : ∀ a b, a < d → Weight n b → Step n i a b) (r : Nat) :
    ∃ k v, Weight n v ∧ k < d ∧ w + r ≤ v + extra k ∧ (Strong w → Strong v) ∧
      Red (nest (X n i) r (val n j w)) (val n k v) := by
  induction r with
  | zero => exact ⟨j,w,hw,hj,by omega,id,.refl _⟩
  | succ r ih =>
    obtain ⟨a,b,hb,ha,hl,hs,t⟩ := ih
    obtain ⟨k,v,hv,hk,ble,gain,gain0,ss,s⟩ := step a b ha hb
    refine ⟨k,v,hv,by omega,?_,fun wstrong => ss (hs wstrong),((Red.refl _).app t).trans s⟩
    unfold extra at *
    split at hl <;> split <;> omega

private def key (i j : Nat) := 2 * max i j + if i ≤ j then 1 else 0

/-- At fixed maximum height, first act on a lower operand. Every
    recursive call after initial cancellation has smaller key. -/
private theorem action {n i j w : Nat} (hn : Base n) (hi : 0 < i)
    (hw : Weight n w) : Step n i j w := by
  generalize he : key i j = l
  induction l using Nat.strongRecOn generalizing i j w with
  | ind l ih =>
    have w8 := hw.ge hn
    have n8 := hn.1
    cases i with
    | zero => omega
    | succ i =>
      cases j with
      | zero =>
        cases i with
        | zero =>
          obtain ⟨hs,hg⟩ := powStrong hn hw
          exact ⟨0,n^w,.inr hs,by omega,by omega,fun _ => hg,fun _ _ => hg,
            fun _ => hs,(turn n 0 _).trans (church_pow _ _ (by omega) (by omega))⟩
        | succ i =>
          exact ⟨i+1,w,hw,by omega,Nat.le_refl _,by omega,by omega,id,turn n (i+1) _⟩
      | succ j =>
        let d := max (i+1) (j+1)
        have smaller (a b : Nat) (ha : a < d) (hb : Weight n b) : Step n (j+1) a b := by
          have lt : key (j+1) a < l := by
            unfold d at ha
            unfold key at *
            split at he <;> split <;> omega
          exact ih _ lt (by omega) hb rfl
        obtain ⟨u,t,ht,hu,low,r⟩ := cancelCredit hn j i
        have ud : u < d := by unfold d; omega
        obtain ⟨k,v,hv,hk,big,_,s⟩ :=
          accrue (Nat.le_max_right (i+1) (j+1)) ud ht smaller (w-1)
        have hnw : n < v ∧ w + 2 ≤ v := by
          unfold extra at big
          split at big <;> omega
        have sv : Strong v := hv.resolve_left (by omega)
        refine ⟨k,v,hv,hk,by omega,fun _ => hnw.2,by omega,fun _ => sv,?_⟩
        refine (turn n i _).trans ((church_apply w (X n (j+1)) (X n i)).trans ?_)
        rw [show w = (w-1)+1 by omega, nest_add]
        exact (nest_congr _ _ r).trans s

theorem act {n i j w : Nat} (hn : Base n) (hi : 0 < i) (hw : Weight n w) :
    ∃ k v, Weight n v ∧ k < max i j ∧ w ≤ v ∧ (0 < j → w + 2 ≤ v) ∧
      (j = 0 → k = 0 → w + 2 ≤ v) ∧ (Strong w → Strong v) ∧
      Red (app (X n i) (val n j w)) (val n k v) :=
  action hn hi hw

/-- Two calls on a numeral pay for the whole height, regardless of
    its size relative to the original input. -/
theorem two {n i z : Nat} (hn : Base n) (hi : 0 < i) (hz : Weight n z) :
    ∃ j w, Strong w ∧ j < i ∧ i ≤ w ∧ (8 ≤ z → i + 2 ≤ w) ∧
      Red (nest (X n i) 2 (C z)) (val n j w) := by
  induction i generalizing z with
  | zero => omega
  | succ i ih =>
    have n8 := hn.1
    have z8 := hz.ge hn
    cases i with
    | zero =>
      obtain ⟨hs,hg⟩ := powStrong hn hz
      obtain ⟨hss,hgg⟩ := powStrong hn (show Weight n (n^z) from Or.inr hs)
      have s (v : Nat) (hv : 0 < v) : Red (app (X n 1) (C v)) (C (n^v)) :=
        (turn n 0 _).trans (church_pow _ _ hv (by omega))
      exact ⟨0,_,hss,by omega,by omega,by have := hss.1; omega,((Red.refl _).app (s z (by omega))).trans
        (s (n^z) (by omega))⟩
    | succ i =>
      have sb : Strong (B n) := (powStrong hn (show Weight n n from Or.inl rfl)).1
      obtain ⟨j,w,hs,hj,_,hl,r⟩ := ih (by omega) (show Weight n (B n) from Or.inr sb)
      have step (a b : Nat) (_ : a < i+1) (hb : Weight n b) : Step n (i+1) a b :=
        action hn (by omega) hb
      obtain ⟨k,v,_,hk,hg,hsv,t⟩ :=
        accrue (Nat.le_refl _) hj (show Weight n w from Or.inr hs) step (z-3)
      have lower := hl sb.1
      have grow : i+2 ≤ v ∧ (8 ≤ z → i+2+2 ≤ v) := by
        unfold extra at hg
        split at hg <;> omega
      refine ⟨k,v,hsv hs,by omega,grow.1,grow.2,(pairEq hn hz i).trans ?_⟩
      rw [show z-1 = z-3+2 by omega, nest_add]
      exact (nest_congr _ _ r).trans t

#print axioms act
#print axioms two

end Period.Credit
