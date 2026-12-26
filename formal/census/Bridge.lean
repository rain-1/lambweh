import Scan
import Trap

/-! Transport pure β evidence between the two independent de Bruijn definitions. -/
namespace Scan
open BLC BLC.Term
abbrev LT := Limb.Trap.Term

def castTerm : Term → LT
  | var i => .var i
  | lam b => .lam (castTerm b)
  | app f a => .app (castTerm f) (castTerm a)

theorem lift_cast (t : Term) (k : Nat) :
    Limb.Trap.lift k (castTerm t) = castTerm (ren (fun i => if i < k then i else i+1) t) := by
  induction t generalizing k with
  | var i => simp [castTerm, Limb.Trap.lift, ren]
  | app f a h j => simp [castTerm, Limb.Trap.lift, ren, h, j]
  | lam b ih =>
    have e : upr (fun i => if i < k then i else i+1) =
        (fun i => if i < k+1 then i else i+1) := by
      funext i
      cases i with
      | zero => simp [upr]
      | succ i => simp [upr]; split <;> rfl
    simp [castTerm, Limb.Trap.lift, ren, e, ih]

theorem subst_cast (b a : Term) (k : Nat) :
    Limb.Trap.subst k (castTerm (ren (fun i => i+k) a)) (castTerm b) =
      castTerm (sub (atk a k) b) := by
  induction b generalizing k with
  | var i =>
    simp only [castTerm, sub, atk_eq, Limb.Trap.subst]
    split
    · rfl
    · split <;> rfl
  | app f x h j => simp [castTerm, sub, Limb.Trap.subst, h, j]
  | lam b ih =>
    simp only [castTerm, sub, Limb.Trap.subst, lift_cast, ren_ren]
    simpa [atk, Nat.add_assoc] using congrArg Limb.Trap.Term.lam (ih (k+1))

theorem inst_cast (b a : Term) :
    Limb.Trap.subst 0 (castTerm a) (castTerm b) = castTerm (inst b a) := by
  have h := subst_cast b a 0
  rw [ren_fix'] at h
  exact h

theorem toBeta {t u} (h : Beta t u) : Limb.Trap.Beta (castTerm t) (castTerm u) := by
  induction h with
  | root b a =>
    rw [← inst_cast]
    exact .root
  | lam _ i => exact .body i
  | fn _ i => exact .left i
  | arg _ i => exact .right i

theorem fromBeta (t : Term) {v} (h : Limb.Trap.Beta (castTerm t) v) :
    ∃ u, Beta t u ∧ v = castTerm u := by
  induction t generalizing v with
  | var i => cases h
  | lam b ih =>
    cases h with
    | body d =>
      obtain ⟨u, h, rfl⟩ := ih d
      exact ⟨_, .lam h, rfl⟩
  | app f a i j =>
    simp only [castTerm] at h
    generalize ef : castTerm f = f' at h
    cases h with
    | root =>
      cases f <;> simp [castTerm] at ef
      subst_vars
      exact ⟨_, .root _ _, inst_cast _ _⟩
    | left d =>
      subst f'
      obtain ⟨u, h, rfl⟩ := i d
      exact ⟨_, .fn h, rfl⟩
    | right d =>
      subst f'
      obtain ⟨u, h, rfl⟩ := j d
      exact ⟨_, .arg h, rfl⟩

theorem fromSteps {t : Term} {v w} (h : Limb.Trap.Steps w v) (e : w = castTerm t) :
    ∃ u, Red t u ∧ v = castTerm u := by
  induction h generalizing t with
  | refl => exact ⟨_, .refl _, e⟩
  | next h _ ih =>
    rw [e] at h
    obtain ⟨u, b, eq⟩ := fromBeta _ h
    obtain ⟨z, r, eq'⟩ := ih eq
    exact ⟨_, .step b r, eq'⟩

theorem bridge (t : Term) : WN t ↔ Limb.Trap.HasNormalForm (castTerm t) := by
  constructor
  · rintro ⟨u, red, nf⟩
    refine ⟨castTerm u, ?_, ?_⟩
    · clear nf
      induction red with
      | refl => exact .refl
      | step b _ ih => exact .next (toBeta b) ih
    · rintro ⟨_, h⟩
      obtain ⟨v, st, _⟩ := fromBeta _ h
      exact nf v st
  · rintro ⟨u, red, nf⟩
    obtain ⟨v, r, rfl⟩ := fromSteps red rfl
    exact ⟨v, r, fun _ b => nf ⟨_, toBeta b⟩⟩

theorem close_iff (d : Nat) (t : Term) : WN (close d t) ↔ WN t := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [← ih, close, wn_iff_N, wn_iff_N]
    refine ⟨?_, N.lam⟩
    intro h
    cases h with
    | lam i => exact i
    | head e => simp [hs] at e
end Scan
