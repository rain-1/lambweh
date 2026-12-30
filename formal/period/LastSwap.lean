import Strip

/-! Reversal inputs at all even bases at least four and coprime to three. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

def swapped := lam (var 0 ◇ lam (var 0 ◇ var 1 ◇ R) ◇ var 0)
def flipStep (n : Nat) := lam (var 0 ◇ C n ◇ R)

theorem swapBits :
    Scan.enc swapped = "00010110000101101100000011011010" ∧
    fvb swapped = 0 ∧ size swapped = 32 := by decide +kernel

variable {n p z : Nat}

theorem first (n p : Nat) : Red (L n ◇ C p) (X n p) := by
  refine .step (.root _ _) ?_
  simp only [inst, sub, sub_C]
  exact church_apply _ _ _

theorem second (n p : Nat) : Red (L n ◇ X n (p+1)) (C n ◇ X n p) := by
  refine .step (.root _ _) ?_
  simp only [inst, sub, sub_C]
  exact ((turn n p R).app (.refl _)).trans (turn n p _)

theorem third (hn : Base n) (hp : Weight n p) :
    ∃ z, Strong z ∧ Red (nest (L n) 3 (C p)) (C z) := by
  let d := p-1
  have hn4 := hn.1
  have even := hn.2.1
  have ht := hn.2.2
  have hp4 := hp.ge hn
  have hd : 3 ≤ d := by unfold d; omega
  have hcy := (allHeights hn d).2 hd
  have hb : Strong (B n) := (powStrong hn (Or.inl rfl)).1
  have initial : Red (nest (L n) 2 (C p)) (C n ◇ X n d) := by
    have e : p = d+1 := by unfold d; omega
    rw [e]
    exact ((Red.refl _).app (first _ _)).trans (second n d)
  have st : Red (nest (L n) 3 (C p)) (nest (X n d) n R ◇ C n) := by
    refine ((Red.refl _).app initial).trans (.step (.root _ _) ?_)
    simp only [inst, sub, sub_C]
    exact (church_apply _ _ _).app (.refl _)
  have pair : Red (nest (X n d) 2 R) (C (B n)) := by
    have same : Red (X n d ◇ R) (X n d) := by
      match d with
      | i+1 => exact turn n i R
    exact ((Red.refl _).app same).trans (diag hn d)
  have start : Red (nest (L n) 3 (C p)) (nest (X n d) (n-2) (C (B n)) ◇ C n) := by
    have e := nest_congr (X n d) (n-2) pair
    rw [← nest_add, Nat.sub_add_cancel (by omega : 2 ≤ n)] at e
    exact st.trans (e.app (.refl _))
  by_cases rem : n%3 = 1
  · have hz : d%3 = 0 := by unfold Weight Strong at hp; unfold d at *; omega
    have cyc := hcy.1 hz
    have a : At n d (n-2) (B n) 1 :=
      periods (fun u hu => (cyc u (.inr hu)).2)
        (fun u hu => (cyc u (.inr hu)).1 (by unfold Strong at hu; omega))
        hb ((n-2)/3) (by omega)
    obtain ⟨y,hy,r⟩ := a
    have strip := (allHeights hn 0).1 y (.inr hy)
    obtain ⟨v,hv,t⟩ := strip
    exact ⟨v,hv,start.trans ((r.app (.refl _)).trans ((church_apply _ _ _).trans t))⟩
  have run : At n d (n-2) (B n) 0 := by
    by_cases hz : d%3 = 0
    · have h := repeatAt (fun u hu => (hcy.1 hz u (.inr hu)).2) hb ((n-2)/3)
      rwa [show 3*((n-2)/3) = n-2 by omega] at h
    · have ho : d%3 = 1 := by unfold Weight Strong at hp; unfold d at *; omega
      have h := repeatAt (fun u hu => hcy.2.1 ho u (.inr hu) (by unfold Strong at hu; omega))
        hb ((n-2)/2)
      rwa [show 2*((n-2)/2) = n-2 by omega] at h
  obtain ⟨y,hy,r⟩ := run
  exact ⟨_,(powStrong hn (Or.inr hy)).1,start.trans ((r.app (.refl _)).trans
    (church_pow y n (by have := hy.1; omega) (by omega)))⟩

theorem whole (hn : Base n) (hp : Weight n p) (k : Nat) :
    ∃ z, Weight n z ∧ Red (nest (L n) (3*k) (C p)) (C z) := by
  induction k with
  | zero => exact ⟨p,hp,.refl _⟩
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm (3*k), nest_add]
    obtain ⟨u,hu,r⟩ := ih
    obtain ⟨v,hv,s⟩ := third hn hu
    exact ⟨v,.inr hv,(nest_congr _ _ r).trans s⟩

theorem swapInit (n : Nat) : Red (swapped ◇ C n) (nest (flipStep n) n (C n)) := by
  refine .step (.root _ _) ?_
  simp only [inst, sub, up, scons, ren_C]
  exact church_apply _ _ _

theorem shifted (hn : 0 < n) (i : Nat) :
    Conv (nest (flipStep n) i (C n) ◇ C n) (nest (L n) i (C (B n))) := by
  induction i with
  | zero => exact .ofRed (church_pow n n hn hn)
  | succ i ih =>
    refine (Conv.ofRed (Red.app (.step (.root _ _) (.refl _)) (.refl _))).trans ?_
    simp only [inst, sub, sub_C]
    refine ((ih.left R).left (C n)).trans ?_
    apply Conv.symm
    apply Conv.ofRed
    refine .step (.root _ _) ?_
    simp only [inst, sub, sub_C]
    exact .refl _

theorem swapLast {n i : Nat} (hn : 0 < n) (h : n = i+1) :
    Conv (swapped ◇ C n) (nest (L n) i (C (B n)) ◇ R) := by
  refine (Conv.ofRed (swapInit n)).trans ?_
  conv => lhs; arg 2; rw [h]
  rw [nest]
  refine (Conv.ofRed (.step (.root _ _) (.refl _))).trans ?_
  simp only [inst, sub, sub_C]
  exact (shifted hn i).left R

theorem finishJ (hn : Base n) (hr : n%3 = 2) :
    ∃ i, 0 < i ∧ Red (prog ◇ C n) (C n ◇ X n i) := by
  obtain ⟨p,hp,r⟩ := whole hn (.inl rfl : Weight n n) (n/3)
  have := hp.ge hn
  obtain ⟨i,rfl⟩ : ∃ i, p = i+1 := ⟨p-1,by omega⟩
  refine ⟨i,by omega,(init _).trans ?_⟩
  conv => lhs; arg 2; rw [show n = 2+3*(n/3) by omega]
  rw [nest_add]
  exact (nest_congr _ _ r).trans (((Red.refl _).app (first _ _)).trans (second n i))

theorem finishS (hn : Base n) (hr : n%3 = 2) :
    ∃ i, Conv (swapped ◇ C n) (X n (i+1)) := by
  have b : Strong (B n) := (powStrong hn (Or.inl rfl)).1
  obtain ⟨p,hp,r⟩ := whole hn (.inr b) (n/3)
  have := hp.ge hn
  obtain ⟨i,rfl⟩ : ∃ i, p = i+1 := ⟨p-1,by omega⟩
  refine ⟨i,(swapLast (n:=n) (i:=3*(n/3)+1) (by have := hn.1; omega) (by omega)).trans ?_⟩
  apply Conv.ofRed
  exact ((((Red.refl _).app r).trans (first _ _)).app (.refl _)).trans (turn n i R)

def Miss (t : Term) : Prop :=
  (∃ v, Red t v ∧ Normal v) ∧ ∀ z, ¬ Red t (C z)

private theorem varN : Normal (var 0) := by intro u h; cases h
private theorem lamN {b : Term} (hn : Normal b) : Normal (lam b) := by
  intro u h
  cases h with
  | lam r => exact hn _ r

private theorem misses {t b : Term} (r : Conv t (lam b))
    (hb : Normal b) (nb : Neutral b = true) : Miss t := by
  have h := lamN hb
  have a := r.finish (.refl _) h
  refine ⟨⟨_,a,h⟩,?_⟩
  intro z red
  have he := Conv.unique a red h (Feedback.numeral red).2.1
  have e := Term.lam.inj he
  rw [e] at nb
  contradiction

private theorem closedX (n i : Nat) : ren Nat.succ (X n i) = X n i := by
  change ren Nat.succ (nest R i (C n)) = _
  rw [ren_nest, ren_C]
  rfl

private theorem payload (n i : Nat) :
    ∃ u, Red (X n i) u ∧ Normal u := by
  induction i with
  | zero => exact ⟨C n,.refl _,(Feedback.numeral (Red.refl (C n))).2.1⟩
  | succ i ih =>
    obtain ⟨v,r,h⟩ := ih
    refine ⟨lam (var 0 ◇ v), .step (.root _ _) ?_, lamN (neutral_normal_app rfl varN h)⟩
    simp only [inst, sub, up, scons]
    have a := closedX n i
    change ren Nat.succ (nest R i (C n)) = X n i at a
    rw [a]
    exact .lam ((Red.refl _).app r)

theorem rowMiss {t : Term} (i : Nat) (c : Conv t (X n (i+1))) : Miss t := by
  obtain ⟨v,r,h⟩ := payload n i
  have a : Red (X n (i+1)) (lam (var 0 ◇ v)) := by
    refine .step (.root _ _) ?_
    simp only [inst, sub, up, scons]
    have b := closedX n i
    change ren Nat.succ (nest R i (C n)) = X n i at b
    rw [b]
    exact .lam ((Red.refl _).app r)
  exact misses (c.trans (.ofRed a)) (neutral_normal_app rfl varN h) rfl

theorem blockMiss {t : Term} {w : Nat} (i : Nat) (r : Conv t (C w ◇ X n (i+1))) :
    Miss t := by
  obtain ⟨v,tv,hv⟩ := payload n i
  have norm (k : Nat) : ∃ b, Red (nest (X n (i+1)) k (var 0)) b ∧
      Normal b ∧ Neutral b = true := by
    induction k with
    | zero => exact ⟨var 0,.refl _,varN,rfl⟩
    | succ k ih =>
      obtain ⟨b,hb,nb,e⟩ := ih
      exact ⟨b ◇ v,(turn n i _).trans (hb.app tv),neutral_normal_app e nb hv,e⟩
  obtain ⟨b,h,nb,e⟩ := norm w
  have a := church_first w (X n (i+1))
  rw [closedX] at a
  exact misses (r.trans (.ofRed (a.trans (.lam h)))) nb e

/-- Iterating the wrapper on an open variable still normalizes. -/
private theorem wrapper (p a : Nat) :
    ∃ b, Red (nest R p (var a)) b ∧ Normal b := by
  induction p generalizing a with
  | zero => exact ⟨var a,.refl _,by intro u h; cases h⟩
  | succ p ih =>
    obtain ⟨b,r,h⟩ := ih (a+1)
    refine ⟨lam (var 0 ◇ b), .step (.root _ _) ?_, lamN (neutral_normal_app rfl varN h)⟩
    simp only [inst, sub, up, scons, ren_nest]
    exact .lam ((Red.refl _).app r)

/-- The head of the final application is the innermost binder. -/
theorem wrappedMiss {t : Term} (i : Nat) (r : Conv t (C (i+1) ◇ R)) :
    Miss t := by
  obtain ⟨b,rb,hb⟩ := wrapper i 1
  have a : Red (C (i+1) ◇ R) (lam (lam (var 0 ◇ b))) := by
    refine (church_first _ _).trans (.lam (.step (.root _ _) ?_))
    change Red (inst (lam (var 0 ◇ var 1)) (nest R i (var 0))) _
    simp only [inst, sub, up, scons, ren_nest]
    exact .lam ((Red.refl _).app rb)
  have norm := lamN (lamN (neutral_normal_app rfl varN hb))
  have g := r.finish a norm
  refine ⟨⟨_,g,norm⟩,?_⟩
  intro z red
  have eq := Conv.unique g red norm (Feedback.numeral red).2.1
  cases z with
  | zero => simp [C, nest] at eq
  | succ z =>
    simp only [C, nest, Term.lam.injEq, Term.app.injEq, Term.var.injEq] at eq
    omega

/-- At one modulo three J starts a new excursion and S stops just
    before its final argument. -/
theorem phaseOne (hn : Base n) (hr : n%3 = 1) :
    Miss (prog ◇ C n) ∧ Miss (swapped ◇ C n) := by
  have b : Strong (B n) := (powStrong hn (Or.inl rfl)).1
  have e : n = 3*(n/3)+1 := by omega
  constructor
  · obtain ⟨p,hp,r⟩ := whole hn (.inl rfl : Weight n n) (n/3)
    have := hp.ge hn
    obtain ⟨i,rfl⟩ : ∃ i, p = i+1 := ⟨p-1,by omega⟩
    apply rowMiss (n:=n) i
    refine .ofRed ((init _).trans ?_)
    conv => lhs; arg 2; rw [e]
    exact ((Red.refl _).app r).trans (first _ _)
  · obtain ⟨p,hp,r⟩ := whole hn (.inr b) (n/3)
    have := hp.ge hn
    obtain ⟨i,rfl⟩ : ∃ i, p = i+1 := ⟨p-1,by omega⟩
    apply wrappedMiss i
    exact (swapLast (by have := hn.1; omega) e).trans (.ofRed (r.app (.refl R)))

theorem evenMiss (hn : Base n) :
    Miss (prog ◇ C n) ∧ Miss (swapped ◇ C n) := by
  by_cases hr : n%3 = 1
  · exact phaseOne hn hr
  have rem : n%3 = 2 := by have := hn.2.2; omega
  obtain ⟨i,hi,r⟩ := finishJ hn rem
  obtain ⟨j,s⟩ := finishS hn rem
  cases i with
  | zero => omega
  | succ i => exact ⟨blockMiss i (.ofRed r),rowMiss j s⟩

/-- Neither original program is numerical on the last open progression.
    Both have full beta-normal forms. -/
theorem lastResidue (n : Nat) (h : n % 12 = 8) :
    Miss (prog ◇ C n) ∧ Miss (swapped ◇ C n) :=
  evenMiss ⟨by omega,by omega,by omega⟩

#print axioms swapBits
#print axioms evenMiss
#print axioms lastResidue
end Period.Credit
