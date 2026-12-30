import Credit
import ReturnCycles

/-! A height-free version of the six-append lemma.
    The second call already carries enough weight to cover the height. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

variable {n i j w d z : Nat}

private def bonus (i : Nat) := if i = 0 then 0 else 1

/-- After r steps the height is below i or has dropped by at least r. -/
private theorem across (hn : Base n) (hi : 0 < i) (hw : Weight n w) (j r : Nat) :
    ∃ k v, Weight n v ∧ (k < i ∨ k+r ≤ j) ∧ w ≤ v ∧ w+r ≤ v + bonus k ∧
      (Strong w → Strong v) ∧ Red (nest (X n i) r (val n j w)) (val n k v) := by
  induction r with
  | zero => exact ⟨j,w,hw,by omega,by omega,by omega,id,.refl _⟩
  | succ r ih =>
    obtain ⟨a,b,hb,ha,l,g,c,s⟩ := ih
    obtain ⟨k,v,hv,hk,le,h₁,h₂,h₃,t⟩ := act (j := a) hn hi hb
    refine ⟨k,v,hv,by omega,by omega,?_,fun h => h₃ (c h), ((Red.refl _).app s).trans t⟩
    unfold bonus at *
    split at g <;> split <;> omega

/-- Each paid call strictly lowers the operand height while positive. -/
private theorem lower (hn : Base n) (hj : 0 < j) (hji : j < i)
    (hw : Strong w) (hpaid : i ≤ w) :
    ∃ k v, Strong v ∧ k < j ∧ i ≤ v ∧ Red (X n i ◇ val n j w) (val n k v) := by
  cases i with
  | zero => omega
  | succ i =>
    cases j with
    | zero => omega
    | succ j =>
      obtain ⟨a,b,hb,ha,l,r⟩ := cancelCredit hn j i
      obtain ⟨k,v,hv,hk,_,g,_,s⟩ := across hn hj hb a (w-1)
      have := hn.1
      have := hw.1
      have h : n < v ∧ i+1 ≤ v := by unfold bonus at g; split at g <;> omega
      refine ⟨k,v,hv.resolve_left (by omega),by omega,h.2,?_⟩
      refine (turn n i _).trans ((church_apply w (X n (j+1)) (X n i)).trans ?_)
      rw [show w = (w-1)+1 by omega, nest_add]
      exact (nest_congr _ _ r).trans s

private theorem reachZero (hn : Base n) (hji : j < i)
    (hw : Strong w) (hpaid : i ≤ w) :
    ∃ r v, r ≤ j ∧ Strong v ∧ Red (nest (X n i) r (val n j w)) (C v) := by
  induction j using Nat.strongRecOn generalizing w with
  | ind j ih =>
    by_cases hz : j = 0
    · subst j
      exact ⟨0,w,by omega,hw,.refl _⟩
    obtain ⟨k,v,hv,hk,hiv,t⟩ := lower hn (by omega) hji hw hpaid
    obtain ⟨r,u,hr,hu,a⟩ := ih k hk (by omega) hv hiv
    refine ⟨r+1,u,by omega,hu,?_⟩
    rw [nest_add]
    exact (nest_congr _ _ t).trans a

/-- At residue one the short transient is unknown. A credited count
    forces entry into the strong two-cycle before the loop finishes. -/
private theorem land (hn : Base n) (hi : 3 ≤ i) (hmod : i%3=1)
    (cy : Cycle n i) (w : Nat) (hw : i < w) :
    ∃ j, (j = 0 ∨ j = i-1) ∧ At n i w n j := by
  obtain ⟨a,b,hb,ha,l,_,r⟩ := two hn (by omega : 0 < i) (Or.inl rfl : Weight n n)
  obtain ⟨k,u,hk,hu,s⟩ := reachZero hn ha hb l
  let m := (w-k-2)/2
  obtain ⟨v,hv,t⟩ := repeatAt (fun u h => cy.2.1 hmod u (.inr h) (by unfold Strong at h; omega)) hu m
  have launch : Red (nest (X n i) (2*m+(k+2)) (C n)) (C v) := by
    rw [nest_add, nest_add]
    exact (nest_congr _ _ ((nest_congr _ _ r).trans s)).trans t
  by_cases eq : w = 2*m+(k+2)
  · exact ⟨0,Or.inl rfl,v,hv,by rw [eq]; exact launch⟩
  have eq' : w = 2*m+(k+2)+1 := by unfold m at *; omega
  have e : Red (X n i ◇ C v) (val n (i-1) v) := by
    match i with
    | i+2 => exact turn n (i+1) _
  exact ⟨i-1,Or.inr rfl,v,hv,by rw [eq']; exact ((Red.refl _).app launch).trans e⟩

private theorem firstPeriod {k m : Nat} (a : ∀ u, Weight n u → At n d k u 0)
    (e : w = k + k*m) : At n d w n 0 := by
  obtain ⟨x,hx,r⟩ := a n (.inl rfl)
  obtain ⟨y,hy,s⟩ := repeatAt (fun u hu => a u (.inr hu)) hx m
  unfold At
  rw [e, Nat.add_comm k, nest_add]
  exact ⟨y,hy,(nest_congr _ _ r).trans s⟩

private def Clear (n : Nat) (t : Term) (k : Nat) :=
  ∃ z, Strong z ∧ Red (nest (X n 1) k t) (C z)

variable {t u : Term} {k : Nat}

private theorem through (h : Red (X n 1 ◇ t) u) (g : Clear n u k) :
    Clear n t (k+1) := by
  obtain ⟨y,hy,s⟩ := g
  unfold Clear
  rw [nest_add]
  exact ⟨y,hy,(nest_congr _ _ h).trans s⟩

private theorem clearNum (hn : Base n) (hz : Strong z) (k : Nat) :
    Clear n (C z) k := by
  induction k generalizing z with
  | zero => exact ⟨z,hz,.refl _⟩
  | succ k ih =>
    have := hz.1
    have := hn.1
    exact through ((turn n 0 _).trans (church_pow z n (by omega) (by omega)))
      (ih (powStrong hn (Or.inr hz)).1)

private theorem applyBlock (hi : 0 < i) (h : At n i w n j)
    (next : ∀ z, Strong z → Clear n (val n j z) k) :
    Clear n (val n i w) (k+1) := by
  obtain ⟨z,hz,r⟩ := h
  cases i with
  | zero => omega
  | succ i =>
    exact through ((turn n 0 _).trans ((church_apply _ _ _).trans r)) (next z hz)

private theorem residueTwo (hn : Base n) (hi : i%3=2)
    (cy : 3 ≤ i → Cycle n i) (hw : Strong w) (k : Nat) :
    Clear n (val n i w) (k+1) := by
  have a : At n i w n 0 := by
    unfold Strong at hw
    by_cases h : i = 2
    · subst i
      exact firstPeriod (fun _ hz => pairs2 hn hz) (m := w/2-1) (by omega)
    exact firstPeriod (fun _ hz => ((cy (by omega)).2.2 hi _ hz).2) (m := w/4-1) (by omega)
  exact applyBlock (by omega) a (fun _ hz => clearNum hn hz k)

private theorem residueZero (hn : Base n) (hi : 0 < i) (h : i%3=0)
    (cy : ∀ d, 3 ≤ d → d ≤ i → Cycle n d) (hw : Strong w) (k : Nat) :
    Clear n (val n i w) (k+2) := by
  obtain ⟨d,rfl⟩ : ∃ d, i = d+2 := ⟨i-2,by omega⟩
  have a : At n (d+2) (w-1) n 0 :=
    firstPeriod (fun _ hz => ((cy _ (by omega) (by omega)).1 h _ hz).2)
      (m := (w-1)/3-1) (by unfold Strong at hw; omega)
  obtain ⟨z,hz,r⟩ := a
  have b : At n (d+2) w n (d+1) := by
    unfold At
    rw [show w = (w-1)+1 by have := hw.1; omega]
    exact ⟨z,hz,((Red.refl _).app r).trans (turn n (d+1) _)⟩
  exact applyBlock (by omega) b (fun _ hy =>
    residueTwo hn (by omega) (fun hd => cy _ hd (by omega)) hy k)

private theorem clearPaid (hn : Base n)
    (cy : ∀ d, 3 ≤ d → d ≤ i → Cycle n d)
    (hw : Strong w) (hiw : i < w) (k : Nat) (room : n = 4 ∨ 1 ≤ k) :
    Clear n (val n i w) (k+2) := by
  by_cases z : i = 0
  · subst i; exact clearNum hn hw _
  by_cases h : i%3=2
  · exact residueTwo hn h (fun hd => cy _ hd (by omega)) hw _
  by_cases g : i%3=0
  · exact residueZero hn (by omega) g cy hw _
  by_cases eq : i = 1
  · subst i
    have once : At n 1 1 n 0 :=
      ⟨_,(powStrong hn (.inl rfl)).1,(turn n 0 _).trans (diag hn 0)⟩
    obtain ⟨v,hv,r⟩ := once
    obtain ⟨a,ha,s⟩ := clearNum hn hv (w-1)
    have aw : At n 1 w n 0 := by
      unfold At
      rw [show w = (w-1)+1 by have := hw.1; omega, nest_add]
      exact ⟨a,ha,(nest_congr _ _ r).trans s⟩
    exact applyBlock (by omega) aw (fun _ hz => clearNum hn hz _)
  by_cases small : n = 4
  · have a : At n i w n 0 := by
      refine firstPeriod (k := 2) (m := w/2-1) (fun u hu => ?_) (by unfold Strong at hw; omega)
      exact (cy i (by omega) (by omega)).2.1 (by omega) u hu
        (by unfold Weight Strong at hu; omega)
    exact applyBlock (by omega) a (fun _ hz => clearNum hn hz _)
  obtain ⟨k',rfl⟩ : ∃ k', k = k'+1 := ⟨k-1,by omega⟩
  obtain ⟨j,hj,b⟩ := land hn (by omega) (by omega) (cy i (by omega) (by omega)) w hiw
  refine applyBlock (by omega) b ?_
  intro v hv
  rcases hj with rfl | rfl
  · exact clearNum hn hv _
  exact residueZero hn (by omega) (by omega) (fun d hd he => cy d hd (by omega)) hv _

/-- Enough stripping fuel is available even when the height is
    larger than every count in the initial state. -/
private theorem stripCount (hn : Base n) (h : Nat) (cy : ∀ d, 3 ≤ d → d < h → Cycle n d)
    (k : Nat) (room : n = 4 ∨ 1 ≤ k) : Clear n (X n h) (k+4) := by
  cases h with
  | zero =>
    exact through ((turn n 0 _).trans (diag hn 0))
      (clearNum hn (powStrong hn (.inl rfl)).1 _)
  | succ h =>
    cases h with
    | zero =>
      exact through ((turn n 0 _).trans ((turn n 0 _).trans (diag hn 0)))
        (clearNum hn (powStrong hn (.inl rfl)).1 _)
    | succ h =>
      have := hn.1
      obtain ⟨a,b,hb,ha,l,_,r⟩ := two hn (by omega : 0 < h+1) (.inl rfl : Weight n n)
      obtain ⟨i,w,_,hi,hw,_,hs,s⟩ := across hn (by omega : 0 < h+1)
        (.inr hb : Weight n b) a (n-2)
      have c : Red (nest (X n (h+1)) n (C n)) (val n i w) := by
        have e := (nest_congr (X n (h+1)) (n-2) r).trans s
        rw [← nest_add, Nat.sub_add_cancel (by omega : 2 ≤ n)] at e
        exact e
      have e : Red (X n 1 ◇ X n (h+2)) (C n ◇ X n (h+1)) :=
        (turn n 0 _).trans (turn n (h+1) _)
      exact through e (through ((turn n 0 _).trans ((church_apply _ _ _).trans c))
        (clearPaid hn (fun d hd he => cy d hd (by omega)) (hs hb) (by omega) k room))

theorem five (hn : Base n) (h : Nat) (cy : ∀ d, 3 ≤ d → d < h → Cycle n d)
    (k : Nat) : ∃ z, Strong z ∧ Red (nest (X n 1) (k+5) (X n h)) (C z) :=
  stripCount hn h cy (k+1) (by omega)

theorem allHeights (hn : Base n) (d : Nat) :
    Strip n d ∧ (3 ≤ d → Cycle n d) := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    have prev (i : Nat) (ge : 3 ≤ i) (lt : i < d) := (ih i lt).2 ge
    refine ⟨?_,fun hd => cycleStep hn hd prev (fun i l => (ih i l).1)⟩
    intro w hw
    have := hw.ge hn
    have a := stripCount hn d prev (w-4) (by unfold Weight Strong at hw; omega)
    rw [Nat.sub_add_cancel (by omega : 4 ≤ w)] at a
    exact a

#print axioms five
#print axioms allHeights
end Period.Credit
