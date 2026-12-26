import Swap

/-! Count the exact weak-head steps in every checkpoint pair of note 178. -/
namespace Scan.Swap
open Limb.Trap Limb.Trap.Term Limb.Height
local infixl:70 " ◇ " => Term.app

inductive Trace : Nat → Term → Term → Prop where
  | stop : Trace 0 x x
  | step : Head x y → Trace n y z → Trace (n+1) x z

theorem Trace.join (p : Trace i x y) (q : Trace j y z) : Trace (i+j) x z := by
  induction p with
  | stop => simpa
  | step h _ ih => rw [Nat.succ_add]; exact .step h (ih q)

theorem Trace.left (p : Trace i x y) (z : Term) : Trace i (x ◇ z) (y ◇ z) := by
  induction p with
  | stop => exact .stop
  | step h _ ih => exact .step (.left h) ih

theorem headCast (p : Lambweh.Head x u) : Head x u := by
  induction p with
  | root => exact .root
  | left _ ih => exact .left ih

theorem counted {n t u} (p : drive n t = some u) : Trace n t u := by
  induction n generalizing t with
  | zero => simp [drive] at p; rw [p]; exact .stop
  | succ k ih =>
    cases e : Lambweh.step? t with
    | none => simp [drive,e] at p
    | some v => exact .step (headCast v.property) (ih (by simpa [drive,e] using p))

theorem exchange (n) (x : Term) : Head (t (n+1) ◇ x) (x ◇ t n) := by
  have p := Head.root (b := var 0 ◇ t n) (a := x)
  simpa [t,r,subst,(fixedT n).2] using p

theorem countCancel (i j : Nat) (le : i ≤ j) :
    Trace (2*i) (t i ◇ t j) (f ◇ t (j-i)) := by
  induction i generalizing j with
  | zero => exact .stop
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [show j+1 - (i+1) = j-i by omega, Nat.mul_succ]
      exact .step (exchange i _) (.step (exchange j _) (ih j (by omega)))

theorem countRound (i j : Nat) (le : i ≤ j) :
    Trace (2*i+5) (state (i+1) (j+1)) (state (j-i) (j+2)) := by
  have a : Head (f ◇ t (i+1)) (lam (var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1))) := by
    have p := Head.root (b := lam (var 0 ◇ (var 1 ◇ ident) ◇ r (var 1))) (a := t (i+1))
    simpa [subst,ident,r,(fixedT (i+1)).1,f] using p
  have b : Head (lam (var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1)) ◇ t (j+1))
      (t (j+1) ◇ (t (i+1) ◇ ident) ◇ t (j+2)) := by
    have p := Head.root (b := var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1)) (a := t (j+1))
    change Head _ (_ ◇ r (t (j+1)))
    simpa [subst,ident,r,(fixedT (i+1)).2,(fixedT (j+1)).1] using p
  refine .step (.left a) (.step b (.step (.left (exchange j _)) ?_))
  exact .step (.left (.left (exchange i _))) (.step (.left (.left .root))
    ((countCancel i j le).left _))

theorem pairClock (i j : Nat) (lt : i < j) :
    Trace (2*(j+1)+6) (state (i+1) (j+1)) (state (i+2) (j+3)) := by
  have p := countRound i j (by omega)
  rw [show j-i = (j-i-1)+1 by omega] at p
  have q := p.join (countRound (j-i-1) (j+1) (by omega))
  rw [show j+1-(j-i-1) = i+2 by omega,
      show 2*i+5+(2*(j-i-1)+5) = 2*(j+1)+6 by omega] at q
  exact q

set_option maxRecDepth 8192 in
theorem clock (m : Nat) : Trace (32+12*m+2*m^2) program (state (m+2) (2*m+4)) := by
  induction m with
  | zero => exact counted (n := 32) (by decide +kernel)
  | succ m ih =>
    have q := ih.join (pairClock (m+1) (2*m+3) (by omega))
    rw [show 2*(m+1)+4 = 2*m+6 by omega,
        show 32+12*(m+1)+2*(m+1)^2 = 32+12*m+2*m^2+(2*(2*m+4)+6) by
          simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add]; omega]
    exact q

#print axioms clock
end Scan.Swap
