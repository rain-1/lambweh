import Record

/-! Full normalization of the next three left spines of X. See note 271.
The free variable under the nested binders in the sixth spine needs a
shifted size argument. All bit counts below include that shift. -/
namespace Period.Spines
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

private def body := var 0 ◇ var 0 ◇ var 0 ◇ var 0
def four := lam body ◇ X
def five := lam (body ◇ var 0) ◇ X
def six := lam (body ◇ var 0 ◇ var 0) ◇ X

theorem inputs :
    Scan.enc four = "0100010101101010100000010101110000001110011101010110" ∧
    Scan.enc five = "01000101010110101010100000010101110000001110011101010110" ∧
    Scan.enc six = "010001010101011010101010100000010101110000001110011101010110" ∧
    fvb four = 0 ∧ fvb five = 0 ∧ fvb six = 0 ∧
    size four = 52 ∧ size five = 56 ∧ size six = 60 := by decide +kernel

private theorem next4 : Conv four (src ◇ X) :=
  ⟨X ◇ X ◇ X ◇ X, .step (.root _ _) (.refl _), .step (.fn (.root _ _)) (.refl _)⟩
private theorem next5 : Conv five (four ◇ X) :=
  ⟨X ◇ X ◇ X ◇ X ◇ X, .step (.root _ _) (.refl _), .step (.fn (.root _ _)) (.refl _)⟩
private theorem next6 : Conv six (five ◇ X) :=
  ⟨X ◇ X ◇ X ◇ X ◇ X ◇ X, .step (.root _ _) (.refl _), .step (.fn (.root _ _)) (.refl _)⟩

private theorem startC : ∃ m, Big m ∧ 6 ≤ m ∧ Conv (x 3 ◇ X) (block (x 2) m) := by
  obtain ⟨t, ht, _, _, h⟩ := orbitAct 4 0 2 4 (by decide)
    (by unfold Good; decide) (by unfold Big; decide)
  have pair : Conv (nest (x 1) 2 X) (C t) :=
    ((callA X).right (x 1)).trans ((callA (x 4)).trans h)
  have h8 : 8 ≤ r := Nat.pow_le_pow_right (by decide : 0 < 2)
    (by unfold q; decide : 3 ≤ q)
  have hm : Big (r-2) := by
    have := rbig.2
    unfold Big
    omega
  obtain ⟨m, mb, low, _, hlast⟩ := orbitAct 1 0 t (r-2) (by decide) (ht.good _) hm
  have hc : Conv (nest (x 1) r X) (C m) := by
    rw [← Nat.sub_add_cancel (by omega : 2 ≤ r), nest_add]
    exact (liftNest _ _ pair).trans hlast
  exact ⟨m,mb,Nat.le_trans (by decide : 6 ≤ 4*4) (Nat.le_trans
    (Nat.mul_le_mul ht.1 ht.1) low), (callC X).trans (hc.left _)⟩

private theorem moreC (n : Nat) (hn : 0 < n) :
    ∃ m, Big m ∧ 6 ≤ m ∧ Conv (nest (x 3) n X) (block (x 2) m) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · subst n
      exact startC
    obtain ⟨m,mb,ml,h⟩ := ih (by omega)
    obtain ⟨b,hb,_,bl,hc⟩ := action 3 2 m (by decide) (mb.good _)
    exact ⟨b,hb,by omega,(h.right _).trans hc⟩

theorem fourth : ∃ m, Big m ∧ 6 ≤ m ∧ Conv four (block (x 2) m) := by
  obtain ⟨n, low, h⟩ := block404
  have hl := Growth.G_grows 32768 2 (Nat.le_refl _)
  obtain ⟨m,mb,ml,hc⟩ := moreC n (by omega)
  exact ⟨m,mb,ml,(next4.trans (h.left _)).trans
    ((Conv.ofRed (church_apply n _ _)).trans hc)⟩

theorem fifth {m : Nat} (hm : Big m) (ml : 6 ≤ m) (h : Conv four (block (x 2) m)) :
    ∃ l, Big l ∧ Conv five (C l) := by
  obtain ⟨u,uh,_,_,hp⟩ := orbitAct (q+1) 1 1 q (by decide) (by simp [Good]) qbig
  have h2 : Conv (nest (x 2) 2 X) (C u) :=
    boot.trans ((liftNest _ _ (Vatom 1 (by decide))).trans hp)
  obtain ⟨l,hl,_,_,hy⟩ := orbitAct 2 0 u (m-2) (by decide) (uh.good _)
    (by have := hm.2; unfold Big; omega)
  refine ⟨l,hl,(next5.trans (h.left _)).trans ((Conv.ofRed (church_apply m (x 2) X)).trans ?_)⟩
  rw [← Nat.sub_add_cancel (by omega : 2 ≤ m), nest_add]
  exact (liftNest _ _ h2).trans hy

private theorem varN (i : Nat) : Normal (var i) := by
  intro u h
  cases h

private theorem lamN {b : Term} (hn : Normal b) : Normal (lam b) := by
  intro u h
  cases h with
  | lam r => exact hn _ r

private theorem under {s t : Term} (c : Conv s t) : Conv (lam s) (lam t) := by
  obtain ⟨z, p, q⟩ := c
  exact ⟨_, p.lam, q.lam⟩

def bsize (w : Nat) := q*(w+2)+34

private theorem nextB {t : Term} {w : Nat} (h : Ready t w) : Ready (x 2 ◇ t) (bsize w) := by
  obtain ⟨v,hv,nv,hN,rfl⟩ := h
  refine ⟨nest v q An, ((hv.right _).trans (callB v)).trans (liftNest _ _ readAn), ?_,
    nestNorm nv hN AnN _, ?_⟩
  · have eq : q = (q-1)+1 := by unfold q; decide
    rw [eq, nest]
    exact nv
  · rw [nestBits, show size An = 34 by rfl]
    rfl

theorem readFour {m : Nat} (h : Conv four (block (x 2) m)) :
    Scores four (iter bsize m 2+2) := by
  have work : Ready (nest (x 2) m (var 0)) (iter bsize m 2) := by
    clear h
    induction m with
    | zero => exact ⟨var 0, .refl _, rfl, varN 0, rfl⟩
    | succ m ih => exact nextB ih
  obtain ⟨v, e, _, nv, bits⟩ := work
  have c := church_first m (x 2)
  rw [closed] at c
  have done := (h.trans (.ofRed c)).trans (under e)
  exact Result.scores (v := lam v)
    ⟨done.finish (.refl _) (lamN nv), lamN nv, by rw [size, bits]⟩

theorem readFive {l : Nat} (h : Conv five (C l)) :
    Scores five (5*l+6) := by
  have n : Normal (C l) := lamN (lamN (nestNorm rfl (varN 1) (varN 0) _))
  refine Result.scores (v := C l) ⟨h.finish (.refl _) n, n, ?_⟩
  rw [C, size, size, nestBits, show size (var 1) = 3 by rfl, show size (var 0) = 2 by rfl]
  omega

/-- Both components use the same free variable at index h. First
component is U_j, second is P_j, the neutral result of U_j applied to D. -/
def costs : Nat → Nat → Nat × Nat
  | 0, h => (h+2, h+20)
  | j+1, h =>
    let a := costs j (h+1)
    let b := costs j h
    (a.2 + 8 + a.1, b.2 + 20 + b.1)

private def U (j h : Nat) := nest X j (var h)
private def ReadU (j h : Nat) := ∃ v, Conv (U j h) v ∧ Normal v ∧ size v = (costs j h).1

private theorem openU (j h : Nat) :
    Conv (U (j+1) h) (lam ((U j (h+1) ◇ D) ◇ var 0 ◇ U j (h+1))) := by
  apply Conv.ofRed
  refine .step (.root _ _) ?_
  simp only [U, inst, sub, up, scons, ren_nest]
  exact .refl _

private theorem readU (j h : Nat) :
    ReadU j h ∧ Ready (U j h ◇ D) (costs j h).2 := by
  induction j generalizing h with
  | zero =>
    exact ⟨⟨var h, .refl _, varN _, rfl⟩,
      ⟨var h ◇ D,.refl _,rfl,neutral_normal_app rfl (varN h) normal_D,rfl⟩⟩
  | succ j ih =>
    constructor
    · obtain ⟨⟨v,hv,nv,sv⟩,w,hw,neu,nw,sw⟩ := ih (h+1)
      refine ⟨lam (w ◇ var 0 ◇ v), (openU j h).trans (under
        (((hw.left _).left _).trans (hv.right _))),
        lamN (neutral_normal_app neu (neutral_normal_app neu nw (varN _)) nv), ?_⟩
      simp only [costs, size, sv, sw]
      omega
    · obtain ⟨⟨v,hv,nv,sv⟩,w,hw,neu,nw,sw⟩ := ih h
      refine ⟨w ◇ D ◇ v, (applyX (U j h) D).trans
        (((hw.left _).left _).trans (hv.right _)), neu,
        neutral_normal_app neu (neutral_normal_app neu nw normal_D) nv, ?_⟩
      simp only [costs, size, show size D = 16 by rfl, sv, sw]
      omega

theorem readSix {l : Nat} (h : Conv five (C l)) :
    Scores six ((costs l 0).1 + 2) := by
  obtain ⟨v,hv,nv,sv⟩ := (readU l 0).1
  have work := ((next6.trans (h.left X)).trans (.ofRed (church_first l X))).trans (under hv)
  exact Result.scores (v := lam v)
    ⟨work.finish (.refl _) (lamN nv), lamN nv, by rw [size,sv]⟩

private theorem shifted (j h : Nat) :
    (costs (j+1) h).1 + 20 = (2*h + j + 52)*2^j ∧
    (costs (j+1) h).2 + 8 = (2*h + j + 50)*2^j := by
  induction j generalizing h with
  | zero =>
    simp only [costs, Nat.pow_zero, Nat.mul_one]
    omega
  | succ j ih =>
    have h0 := ih h
    have h1 := ih (h+1)
    rw [costs]
    simp only [Nat.pow_succ, Nat.add_mul, Nat.mul_add, ← Nat.mul_assoc] at h0 h1 ⊢
    omega

theorem size6 (l : Nat) (hl : Big l) :
    (costs l 0).1 + 2 = (l+51)*2^(l-1)-18 ∧ 5*l+6 < (costs l 0).1 + 2 := by
  have := hl.1
  have hu := (shifted (l-1) 0).1
  rw [Nat.sub_add_cancel (by omega : 1 ≤ l),show 2*0 + (l-1) + 52 = l+51 by omega] at hu
  have hp := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 3 ≤ l-1)
  have := Nat.mul_le_mul_left (l+51) hp
  omega

theorem spines : ∃ m l, Big m ∧ Big l ∧
    Conv four (block (x 2) m) ∧ Conv five (C l) ∧
    Scores four (iter bsize m 2+2) ∧ Scores five (5*l+6) ∧
    Scores six ((l+51)*2^(l-1)-18) ∧ 5*l+6 < (l+51)*2^(l-1)-18 := by
  obtain ⟨m,hm,hl,h4⟩ := fourth
  obtain ⟨l,hb,h5⟩ := fifth hm hl h4
  refine ⟨m,l,hm,hb,h4,h5,readFour h4,readFive h5,?_⟩
  rw [← (size6 l hb).1]
  exact ⟨readSix h5,(size6 l hb).2⟩

#print axioms spines
end Period.Spines
