import Record

/-!
Permuting the two arguments of X gives H. Its three-copy program has
exact size 1,835,041 after full normalization. Both programs reach the
index 65536, but only H uses it directly as a syntactic iteration count.
-/
namespace Period.Swap
open BLC BLC.Term Square Bounds
local infixl:70 " ◇ " => Term.app

def H := lam (lam (var 0 ◇ D ◇ var 1 ◇ var 0))
def source := lam (var 0 ◇ var 0 ◇ var 0) ◇ H

theorem input :
    Scan.enc source = "01000101101010000001010110000001110011101011010" ∧
    fvb source = 0 ∧ size source = 47 := by decide +kernel

/-- The order of the two arguments is interchanged relative to applyX. -/
theorem applyH (u y : Term) : Red (H ◇ u ◇ y) (y ◇ D ◇ u ◇ y) := by
  refine .step (.fn (.root _ _)) (.step (.root _ _) ?_)
  have cancel : sub (scons y var) (ren Nat.succ u) = u := by
    rw [sub_ren]
    exact sub_var _
  simp only [inst, sub, up, scons, cancel]
  exact .refl _

theorem launchH : Red source (nest H q H) := by
  have move : Red source (D ◇ D ◇ D ◇ D ◇ H ◇ H) :=
    Red.trans (show Red source (H ◇ H ◇ H) from .step (.root _ _) (.refl _))
      ((applyH H H).trans (((applyH D H).app (.refl _)).trans
        (((applyH D D).app (.refl _)).app (.refl _))))
  have unroll : Red (D ◇ D ◇ D ◇ D) (C q) :=
    (((church_pow 2 2 (by decide) (by decide)).app (.refl _)).app (.refl _)).trans
      (((church_pow 4 2 (by decide) (by decide)).app (.refl _)).trans
        (church_pow 16 2 (by decide) (by decide)))
  exact move.trans (((unroll.app (.refl _)).app (.refl _)).trans (church_apply q H H))

private theorem varN (i : Nat) : Normal (var i) := by
  intro u h
  cases h

private theorem lamN {b : Term} (hn : Normal b) : Normal (lam b) := by
  intro u h
  cases h with
  | lam r => exact hn _ r

def frame (u : Term) := lam (var 0 ◇ D ◇ u ◇ var 0)

private theorem frameN {u : Term} (hu : Normal u) : Normal (frame u) :=
  lamN (neutral_normal_app rfl
    (neutral_normal_app rfl (neutral_normal_app rfl (varN 0) normal_D) hu) (varN 0))

theorem ladder (n : Nat) : ∃ v, Result (nest H n H) v (33+28*n) := by
  induction n with
  | zero => exact ⟨H, .refl _, lamN (frameN (varN 1)), rfl⟩
  | succ n ih =>
    obtain ⟨v,hv,nv,sz⟩ := ih
    have root : Red (H ◇ nest H n H) (frame (nest H n H)) := by
      refine .step (.root _ _) ?_
      simp only [inst, sub, up, scons, ren_nest]
      exact .refl _
    refine ⟨frame v, root.trans (.lam (.app (.app (.refl _) hv) (.refl _))), frameN nv, ?_⟩
    have cost : size (frame v) = size v + 28 := by
      change 20 + size v + 2 + 2 + 2 + 2 = size v + 28
      omega
    rw [cost,sz]
    omega

theorem scores : Scores source 1835041 := by
  obtain ⟨v,hv,nv,sz⟩ := ladder q
  exact Result.scores (v := v) ⟨launchH.trans hv, nv, sz⟩

private theorem number : Dom (fun _ => 1835041) 6 := by
  intro n t nt ht
  have b := ((small 2 (by decide)).pow (small 21 (by decide))) n t nt ht
  exact Nat.le_trans (by decide : 1835041 ≤ 2^21) b

private theorem tower : Dom (fun _ => Triple.J 1835041) 11 :=
  ((small 2 (by decide)).pow identity).loop number number

/-- At three copies X wins even after adding a tower of height equal
to the full output length of H's source. -/
theorem wins {v w : Term} (hv : Red src v) (nv : Normal v)
    (hw : Red source w) (nw : Normal w) :
    (Scan.enc w).length < (Scan.enc v).length ∧
    Triple.J (Scan.enc w).length < (Scan.enc v).length := by
  rw [scores.2 _ hw nw]
  have low := lower404 nv hv
  have up : G 11 2 < G 32768 2 :=
    Nat.lt_of_lt_of_le (G_index 11 (Nat.le_refl 2)) (levels (by decide) (Nat.le_refl 2))
  have gap := Nat.lt_of_lt_of_le up low
  exact ⟨Nat.lt_of_le_of_lt (number.up (by decide : 6 ≤ 11) 2 2 (Nat.le_refl _) (Nat.le_refl _)) gap,
    Nat.lt_of_le_of_lt (tower 2 2 (Nat.le_refl _) (Nat.le_refl _)) gap⟩

#print axioms scores
#print axioms wins

end Period.Swap
