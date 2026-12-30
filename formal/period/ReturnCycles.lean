import WeightDefs

/-! The three return laws for reversal stacks at even bases coprime to three. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

def Strip (n i : Nat) :=
  ∀ w, Weight n w → ∃ z, Strong z ∧ Red (nest (X n 1) w (X n i)) (C z)

def At (n d k z h : Nat) :=
  ∃ v, Strong v ∧ Red (nest (X n d) k (C z)) (val n h v)

def Cycle (n d : Nat) :=
  (d % 3 = 0 → ∀ z, Weight n z → (z % 4 = 0 → At n d 2 z 1) ∧ At n d 3 z 0) ∧
  (d % 3 = 1 → ∀ z, Weight n z → z % 3 = 1 → At n d 2 z 0) ∧
  (d % 3 = 2 → ∀ z, Weight n z → At n d 3 z 1 ∧ At n d 4 z 0)

variable {n d k z h : Nat}

theorem repeatAt (a : ∀ u, Strong u → At n d k u 0) (hz : Strong z) (m : Nat) :
    At n d (k*m) z 0 := by
  induction m with
  | zero => exact ⟨z,hz,.refl _⟩
  | succ m ih =>
    unfold At
    rw [Nat.mul_succ, Nat.add_comm (k*m), nest_add]
    obtain ⟨y,hy,r⟩ := ih
    obtain ⟨u,hu,s⟩ := a y hy
    exact ⟨u,hu,(nest_congr _ _ r).trans s⟩

theorem oneAt (hn : Base n) (hz : Weight n z) : At n 1 1 z 0 := by
  have := hz.ge hn
  exact ⟨_,(powStrong hn hz).1,(turn n 0 _).trans
    (church_pow _ _ (by omega) (by have := hn.1; omega))⟩

theorem pairs2 (hn : Base n) (hz : Weight n z) : At n 2 2 z 0 := by
  obtain ⟨y,hy,r⟩ := repeatAt (fun _ hw => oneAt hn (.inr hw))
    (show Strong (B n) from (powStrong hn (.inl rfl)).1) (z-1)
  rw [Nat.one_mul] at r
  exact ⟨y,hy,(pairEq hn hz 0).trans r⟩

/-- Run whole periods first and then r further calls from a strong numeral. -/
theorem periods {m r : Nat} (a : ∀ u, Strong u → At n d k u 0)
    (b : ∀ u, Strong u → At n d r u h) (hz : Strong z) (m' : Nat)
    (eq : m = r + k*m') : At n d m z h := by
  obtain ⟨y,hy,r₁⟩ := repeatAt a hz m'
  obtain ⟨u,hu,r₂⟩ := b y hy
  unfold At
  rw [eq, nest_add]
  exact ⟨u,hu,(nest_congr _ _ r₁).trans r₂⟩

private theorem firstStep (hd : 1 ≤ d) (hz : Strong z) :
    At n (d+1) 1 z d := by
  cases d with
  | zero => omega
  | succ i => exact ⟨z,hz,turn n (i+1) _⟩

private theorem fromPair (hn : Base n) (hz : Weight n z) (hd : 2 ≤ d)
    (a : At n (d-1) (z-1) (B n) h) : At n d 2 z h := by
  obtain ⟨w, hw, r⟩ := a
  have p := pairEq hn hz (d-2)
  rw [show d-2+2 = d by omega, show d-2+1 = d-1 by omega] at p
  exact ⟨w,hw,p.trans r⟩

/-- At height one a block simply feeds copies of M to the child. -/
private theorem stripNext (a : At n (d+1) k z 1) (s : Strip n d) :
    At n (d+1) (k+1) z 0 := by
  obtain ⟨w,hw,e⟩ := a
  obtain ⟨u,hu,r⟩ := s w (.inr hw)
  have p := ((Red.refl (X n (d+1))).app e).trans (turn n d _)
  exact ⟨u,hu,p.trans ((church_apply w (X n 1) _).trans r)⟩

private theorem adjacent (n i : Nat) :
    Red (X n i ◇ X n (i+1)) (C n ◇ X n 1) := by
  induction i with
  | zero => exact .refl _
  | succ i ih => exact (turn n i _).trans ((turn n (i+1) _).trans ih)

/-- Two applications to the adjacent stack feed n copies of M to its predecessor. -/
private theorem adjacentPair (si : Strip n d) :
    ∃ w, Strong w ∧ Red (nest (X n (d+1)) 2 (X n (d+2))) (C w) := by
  obtain ⟨w,hw,r⟩ := si n (.inl rfl)
  have p := (turn n d (X n (d+1) ◇ X n (d+2))).trans
    ((adjacent n (d+1)).app (.refl (X n d)))
  exact ⟨w,hw,p.trans ((church_apply _ _ _).trans r)⟩

private theorem evenWeight (hn : Base n) (hz : Weight n z) : z % 2 = 0 ∧ 4 ≤ z := by
  obtain ⟨ge,r,_⟩ := hn
  unfold Weight Strong at hz
  omega

/-- At height d+3 a block at d+1 triggers the adjacent pair. The two
    initial calls leave a strong numeral for the remaining w-2 calls. -/
private theorem adjacentTail (s : Strip n d) (a : At n (d+3) 2 z (d+1))
    (endAt : ∀ w y, Strong w → Strong y → At n (d+1) (w-2) y h) :
    At n (d+3) 3 z h := by
  obtain ⟨w, hw, r⟩ := a
  have rd := ((Red.refl (X n (d+3))).app r).trans
    ((turn n (d+2) _).trans (church_apply w (X n (d+1)) (X n (d+2))))
  obtain ⟨y,hy,r₁⟩ := adjacentPair s
  obtain ⟨v,hv,r₂⟩ := endAt w y hw hy
  have rw' := nest_congr (X n (d+1)) (w-2) r₁
  rw [← nest_add, Nat.sub_add_cancel (by have := hw.1; omega : 2 ≤ w)] at rw'
  exact ⟨v,hv,rd.trans (rw'.trans r₂)⟩

theorem cycleStep (hn : Base n) (hd : 3 ≤ d)
    (lower : ∀ i, 3 ≤ i → i < d → Cycle n i)
    (strip : ∀ i, i < d → Strip n i) : Cycle n d := by
  obtain ⟨i,rfl⟩ : ∃ i, d = i+3 := ⟨d-3,by omega⟩
  have b : Strong (B n) := (powStrong hn (.inl rfl)).1
  refine ⟨?_,?_,?_⟩
  · intro hm z hz
    obtain ⟨even,ge⟩ := evenWeight hn hz
    by_cases h : i = 0
    · subst i
      have p := periods (fun u hu => pairs2 hn (.inr hu))
        (fun u hu => firstStep (Nat.le_refl 1) hu) b ((z-1)/2)
        (show z-1 = 1+2*((z-1)/2) by omega)
      have a : At n 3 2 z 1 := fromPair hn hz (by omega) p
      exact ⟨fun _ => a,stripNext a (strip 2 (by omega))⟩
    have prev := (lower (i+2) (by omega) (by omega)).2.2 (by omega)
    by_cases hz4 : z % 4 = 0
    · have p := periods (fun u hu => (prev u (.inr hu)).2)
        (fun u hu => (prev u (.inr hu)).1) b ((z-1)/4)
        (show z-1 = 3+4*((z-1)/4) by omega)
      have a : At n (i+3) 2 z 1 := fromPair hn hz (by omega) p
      exact ⟨fun _ => a,stripNext a (strip (i+2) (by omega))⟩
    · -- If z is two modulo four, row i+2 leaves a single call.
      have p := periods (fun u hu => (prev u (.inr hu)).2)
        (fun u hu => firstStep (by omega : 1 ≤ i+1) hu) b ((z-1)/4)
        (show z-1 = 1+4*((z-1)/4) by omega)
      have a : At n (i+3) 2 z (i+1) := fromPair hn hz (by omega) p
      have pair := (lower (i+1) (by omega) (by omega)).2.1 (by omega)
      refine ⟨fun h => False.elim (hz4 h),adjacentTail (strip i (by omega)) a ?_⟩
      intro w y hw hy
      have last := repeatAt (fun u hu => pair u (.inr hu) (by unfold Strong at hu; omega))
        hy ((w-2)/2)
      rwa [show 2*((w-2)/2) = w-2 by unfold Strong at hw; omega] at last
  · intro hm z hz hz3
    have prev := (lower (i+2) (by omega) (by omega)).1 (by omega)
    have a := repeatAt (fun u hu => (prev u (.inr hu)).2) b ((z-1)/3)
    rw [show 3*((z-1)/3) = z-1 by omega] at a
    exact fromPair hn hz (by omega) a
  · intro hm z hz
    obtain ⟨even,ge⟩ := evenWeight hn hz
    have pair := (lower (i+2) (by omega) (by omega)).2.1 (by omega)
    have triple := (lower (i+1) (by omega) (by omega)).1 (by omega)
    have p := periods (fun u hu => pair u (.inr hu) (by unfold Strong at hu; omega))
      (fun u hu => firstStep (by omega : 1 ≤ i+1) hu) b ((z-1)/2)
      (show z-1 = 1+2*((z-1)/2) by omega)
    have a : At n (i+3) 2 z (i+1) := fromPair hn hz (by omega) p
    have r : At n (i+3) 3 z 1 := by
      apply adjacentTail (strip i (by omega)) a
      intro w y hw hy
      exact periods (fun u hu => (triple u (.inr hu)).2)
        (fun u hu => (triple u (.inr hu)).1 (by unfold Strong at hu; omega))
        hy ((w-2)/3) (by unfold Strong at hw; omega)
    exact ⟨r,stripNext r (strip (i+2) (by omega))⟩

#print axioms cycleStep
end Period.Credit
