import Action

/-! The 48-bit source constructs an operator of index 65537 at run time. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def q := 65536
def r := 2^q

theorem qbig : Big q := by unfold Big q; decide
theorem rbig : Big r := (bigPow (a := 2) (by unfold Good; decide) qbig).1

theorem applyX (u y : Term) : Conv (X ◇ u ◇ y) (u ◇ D ◇ y ◇ u) := by
  apply Conv.ofRed
  refine .step (.fn (.root _ _)) (.step (.root _ _) ?_)
  have cancel : sub (scons y var) (ren Nat.succ u) = u := by
    rw [sub_ren]
    exact sub_var _
  simp only [inst, sub, up, scons, cancel]
  exact .refl _

theorem callA (y : Term) : Conv (x 1 ◇ y) (nest y 4 D) :=
  ((unfoldX 0 y).trans (((Conv.ofRed (church_pow 2 2 (by decide)
    (by decide))).left y).left D)).trans (.ofRed (church_apply 4 y D))

theorem callB (y : Term) : Conv (x 2 ◇ y) (nest y q (x 1)) := by
  have t : Conv (x 1 ◇ D) (C q) :=
    (callA D).trans (numeralD 2 4 (by decide))
  exact ((unfoldX 1 y).trans ((t.left _).left _)).trans (.ofRed (church_apply _ _ _))

theorem callC (y : Term) : Conv (x 3 ◇ y) (nest (x 1) r y ◇ x 2) := by
  have t : Conv (x 2 ◇ D) (block (x 1) r) :=
    (callB D).trans (numeralBlock 2 q 1 (by decide))
  exact ((unfoldX 2 y).trans ((t.left _).left _)).trans
    ((Conv.ofRed (church_apply _ _ _)).left _)

theorem start : ∃ p, Big (p-2) ∧ Conv src (nest (x 2) p X ◇ x 3) := by
  have h : Conv src (x 4 ◇ X) := by
    have h₀ : Conv src (X ◇ X ◇ X) := .ofRed (.step (.root _ _) (.refl _))
    exact (h₀.trans (applyX X X)).trans ((callA X).left X)
  obtain ⟨p, hp, _, low, e⟩ :=
    orbitAct 1 0 2 r (by decide) (by unfold Good; decide) rbig
  have pp : Conv (x 3 ◇ D) (block (x 2) p) := (callC D).trans (e.left _)
  have ep : 4 ≤ 2^r := Nat.le_trans rbig.1 (Nat.le_of_lt Nat.lt_two_pow_self)
  refine ⟨p, ⟨by omega, by have := hp.2; omega⟩, ?_⟩
  exact ((h.trans (unfoldX 3 X)).trans ((pp.left X).left _)).trans
    ((Conv.ofRed (church_apply p _ _)).left _)

theorem boot : Conv (x 2 ◇ (x 2 ◇ X)) (nest (x (q+1)) q (x 1)) := by
  have t : Conv (x 2 ◇ X) (x (q+1)) := by
    unfold x
    rw [nest_add]
    exact callB X
  exact (t.right _).trans (callB _)

/-- The first call of row 65537 returns a numeral. The second
    earns the desired bound and the remaining calls cannot lose it. -/
theorem launch (m : Nat) (lower : ∀ t, Good 0 t →
    ∃ b, Good 0 b ∧ m ≤ b ∧ Conv (x (q+1) ◇ C t) (C b)) :
    ∃ n, m ≤ n ∧ Conv src (block (x 3) n) := by
  obtain ⟨p, hp, h⟩ := start
  obtain ⟨a, ha, _, _, e⟩ := action (q+1) 1 1 (by decide) (by simp [Good])
  have t : Conv (x (q+1) ◇ x 1) (C a) :=
    ((Vatom 1 (by decide)).right _).trans e
  obtain ⟨b, hb, mb, u⟩ := lower a (ha.good 0)
  have head : Conv (nest (x (q+1)) 2 (x 1)) (C b) := (t.right _).trans u
  obtain ⟨c, hc, _, dc, y⟩ :=
    orbitAct (q+1) 0 b (q-2) (by decide) hb (by unfold Big q; decide)
  have mid : Conv (nest (x 2) 2 X) (C c) := by
    refine boot.trans ?_
    change Conv (nest (x (q+1)) ((q-2)+2) (x 1)) _
    rw [nest_add]
    exact (liftNest _ _ head).trans y
  obtain ⟨n, _, _, dn, z⟩ := orbitAct 2 0 c (p-2) (by decide) (hc.good _) hp
  have bn := Nat.le_trans (Nat.le_mul_of_pos_left b (Nat.two_pow_pos _)) dc
  have cn := Nat.le_trans (Nat.le_mul_of_pos_left c (Nat.two_pow_pos _)) dn
  refine ⟨n, by omega, h.trans (Conv.left ?_ _)⟩
  rw [← Nat.sub_add_cancel (show 2 ≤ p by have := hp.1; omega), nest_add]
  exact (liftNest _ _ mid).trans z

#print axioms launch
end Period
