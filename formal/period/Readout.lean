import Launch

/-! Exact bit cost beneath the outer lambda. No sharing, η-contraction or
    extensional equality. The index of the fresh variable stays zero. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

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

private theorem openRow (i : Nat) (hi : 0 < i) :
    Conv (x i) (lam (x i ◇ var 0)) := by
  have c := church_first 1 (x i)
  rw [closed, nest, nest] at c
  exact (atom _ hi).trans (Conv.ofRed c)

theorem nestNorm {y z : Term} (ny : Neutral y = true) (hy : Normal y)
    (hz : Normal z) (n : Nat) : Normal (nest y n z) := by
  induction n with
  | zero => exact hz
  | succ n ih => exact neutral_normal_app ny hy ih

theorem nestBits (y z : Term) (n : Nat) :
    size (nest y n z) = n*(size y+2) + size z := by
  induction n with
  | zero => simp [nest]
  | succ n ih => rw [nest, size, ih, Nat.succ_mul]; omega

def An := lam (nest (var 0) 4 D)
def Bn := lam (nest (var 0) q An)

theorem AnN : Normal An := lamN (nestNorm rfl (varN 0) normal_D 4)
theorem BnN : Normal Bn := lamN (nestNorm rfl (varN 0) AnN q)
theorem readAn : Conv (x 1) An := (openRow 1 (by decide)).trans (under (callA _))
theorem readBn : Conv (x 2) Bn := (openRow 2 (by decide)).trans
  (under ((callB _).trans (liftNest _ _ readAn)))

theorem bitsB : size Bn = 4*q+36 := by
  rw [Bn, size, nestBits]
  rfl

def Ready (t : Term) (w : Nat) : Prop :=
  ∃ v, Conv t v ∧ Neutral v = true ∧ Normal v ∧ size v = w

theorem readA {t : Term} {w : Nat} (h : Ready t w) : Ready (x 1 ◇ t) (4*w+24) := by
  obtain ⟨v, e, nv, hv, rfl⟩ := h
  refine ⟨nest v 4 D, (e.right _).trans (callA v), nv,
    nestNorm nv hv normal_D _, ?_⟩
  rw [nestBits, show size D = 16 by rfl]
  omega

theorem readAs {t : Term} {w : Nat} (h : Ready t w) (a : Nat) :
    ∃ z, Ready (nest (x 1) a t) z ∧ z + 8 = 4^a * (w+8) := by
  induction a with
  | zero => exact ⟨w, h, by simp⟩
  | succ a ih =>
    obtain ⟨z, hz, e⟩ := ih
    refine ⟨_, readA hz, ?_⟩
    rw [Nat.pow_succ, Nat.mul_comm _ 4, Nat.mul_assoc, ← e]
    omega

def cost (w : Nat) := 4^r * (w+8) + 4*q + 30

theorem readC {t : Term} {w : Nat} (h : Ready t w) : Ready (x 3 ◇ t) (cost w) := by
  obtain ⟨z, ⟨v, e, nv, hv, bits⟩, eq⟩ := readAs h r
  refine ⟨v ◇ Bn, ((callC t).trans (e.left _)).trans (readBn.right _),
    nv, neutral_normal_app nv hv BnN, ?_⟩
  rw [size, bits, bitsB, cost, ← eq]
  omega

def score (n : Nat) := iter cost n 2 + 2

theorem readout {u : Term} {n : Nat} (h : Conv u (block (x 3) n)) :
    ∃ v, Result u v (score n) := by
  have work : Ready (nest (x 3) n (var 0)) (iter cost n 2) := by
    clear h
    induction n with
    | zero => exact ⟨var 0, .refl _, rfl, varN 0, rfl⟩
    | succ n ih => exact readC ih
  obtain ⟨v, e, _, nv, bits⟩ := work
  have c := church_first n (x 3)
  rw [closed] at c
  have done := (h.trans (.ofRed c)).trans (under e)
  refine ⟨lam v, done.finish (.refl _) (lamN nv), lamN nv, ?_⟩
  rw [size, bits, score]

theorem scoreLarge (n : Nat) : n ≤ score n := by
  suffices n ≤ iter cost n 2 by unfold score; omega
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    rw [iter_succ, cost]
    have := Nat.le_mul_of_pos_left (iter cost n 2+8)
      (Nat.pow_pos (by decide : 0 < 4) (n := r))
    omega

#print axioms readout
end Period
