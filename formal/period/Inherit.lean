import Loop
import Nonerase

/-! No X/H context can erase a divergent subtree. -/
namespace Period.Inherit
open BLC BLC.Term
local infixl:70 " ◇ " => Term.app

inductive Tree where
  | left
  | right
  | pair (s t : Tree)
  deriving DecidableEq

def term : Tree → Term
  | .left => X
  | .right => Swap.H
  | .pair s t => term s ◇ term t

theorem usesAll (s : Tree) : nonErase (term s) = true := by
  induction s with
  | left | right => rfl
  | pair a b ha hb => simp only [term, nonErase, ha, hb, Bool.and_self]

private theorem bounded {t : Term} (n : Nat) (h : Bound n t) : WN t := by
  induction n generalizing t with
  | zero => exact ⟨t, .refl _, h⟩
  | succ n ih =>
    by_cases norm : Normal t
    · exact ⟨t, .refl _, norm⟩
    · obtain ⟨u, p⟩ := Classical.byContradiction
        (fun e : ¬∃ u, Beta t u => norm (fun v g => e ⟨v,g⟩))
      exact WN.back p (ih (h u p))

def occurs (pat : Tree) : Tree → Bool
  | .left => decide (pat = .left)
  | .right => decide (pat = .right)
  | .pair s t => decide (pat = .pair s t) || occurs pat s || occurs pat t

theorem downward (pat t : Tree) (hit : occurs pat t = true)
    (norm : WN (term t)) : WN (term pat) := by
  obtain ⟨n, h⟩ := norm.bound (usesAll t)
  clear norm
  induction t with
  | left | right =>
    simp only [occurs, decide_eq_true_eq] at hit
    subst pat
    exact bounded n h
  | pair s t ihs iht =>
    simp only [occurs, Bool.or_eq_true, decide_eq_true_eq] at hit
    rcases hit with (e | hs) | ht
    · subst pat; exact bounded n h
    · exact ihs hs h.fn
    · exact iht ht h.arg

theorem obstruction (t : Tree)
    (hit : occurs (.pair .left (.pair .left .right)) t = true) : ¬ WN (term t) :=
  fun norm => Loop.three.2 (downward _ _ hit norm)

open Square

private theorem buried (n : Nat) : ¬ WN (nest X (n+2) Swap.H) := by
  have ne (k : Nat) : nonErase (nest X k Swap.H) = true := by
    induction k with
    | zero => rfl
    | succ k ih => simp only [nest, nonErase, ih]; rfl
  induction n with
  | zero => exact Loop.three.2
  | succ n ih =>
    intro h
    obtain ⟨k,b⟩ := h.bound (ne _)
    exact ih (bounded k b.arg)

private theorem other (s : Term) (h : Conv s (Swap.H ◇ D ◇ X ◇ Swap.H)) : ¬ WN s := by
  have t : Conv (x 1 ◇ D) (C q) := (callA D).trans (numeralD 2 4 (by decide))
  have p := h.trans ((Conv.ofRed (Swap.applyH D X)).left Swap.H)
  have e : Conv s (nest X q Swap.H) :=
    (p.trans ((t.left _).left _)).trans (.ofRed (church_apply _ _ _))
  rintro ⟨v, r, nv⟩
  exact buried 65534 ⟨v, e.symm.finish r nv, nv⟩

open Tree
theorem forbidden (t : Tree)
    (hit : occurs (.pair left (.pair left right)) t = true ∨
           occurs (.pair (.pair left right) left) t = true ∨
           occurs (.pair (.pair right left) right) t = true) : ¬ WN (term t) := by
  intro norm
  rcases hit with a | b | c
  · exact obstruction t a norm
  · exact other _ (applyX Swap.H X) (downward _ _ b norm)
  · exact other _ (.ofRed (Swap.applyH X Swap.H)) (downward _ _ c norm)

#print axioms forbidden
#print axioms obstruction
end Period.Inherit
