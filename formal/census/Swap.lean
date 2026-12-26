import Delays

/-! The two counters of a stack of swaps. -/
namespace Scan.Swap
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
local infixl:70 " ◇ " => Term.app

def src := "010001011000110100000010110011100010000110110"
def ident := lam (var 0)
def r (y : Term) := lam (var 0 ◇ y)
def f := lam (lam (var 0 ◇ (var 1 ◇ ident) ◇ r (var 1)))
def program := lam (var 0 ◇ lam (var 1) ◇ var 0) ◇ f

def t : Nat → Term
  | 0 => f
  | n+1 => r (t n)

def state (i j : Nat) := f ◇ t i ◇ t j

theorem fixedT (n : Nat) : Fixed (t n) := by
  induction n with
  | zero => constructor <;> intros <;> simp [t,f,r,ident,lift,subst] <;> omega
  | succ n ih =>
    constructor <;> intros <;> simp [t,r,lift,subst,ih.1,ih.2]

theorem swap (n) (x : Term) : Beta (t (n+1) ◇ x) (x ◇ t n) := by
  have p := Beta.root (b := var 0 ◇ t n) (a := x)
  simpa [t,r,subst,(fixedT n).2] using p

theorem cancel (i j : Nat) (le : i ≤ j) :
    Steps (t i ◇ t j) (f ◇ t (j-i)) := by
  induction i generalizing j with
  | zero => exact .refl
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j =>
      rw [show j+1 - (i+1) = j-i by omega]
      exact .next (swap i _) (.next (swap j _) (ih j (by omega)))

theorem round (i j : Nat) (le : i ≤ j) :
    ∃ u, Head (state (i+1) (j+1)) u ∧ Steps u (state (j-i) (j+2)) := by
  have a : Head (f ◇ t (i+1)) (lam (var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1))) := by
    have p := Head.root (b := lam (var 0 ◇ (var 1 ◇ ident) ◇ r (var 1))) (a := t (i+1))
    simpa [subst,ident,r,(fixedT (i+1)).1,f] using p
  have b : Beta (lam (var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1)) ◇ t (j+1))
      (t (j+1) ◇ (t (i+1) ◇ ident) ◇ t (j+2)) := by
    have p := Beta.root (b := var 0 ◇ (t (i+1) ◇ ident) ◇ r (var 1)) (a := t (j+1))
    change Beta _ (_ ◇ r (t (j+1)))
    simpa [subst,ident,r,(fixedT (i+1)).2,(fixedT (j+1)).1] using p
  refine ⟨_,.left a,.next b (.next (.left (swap j _)) (.next (.left (.left (swap i _))) ?_))⟩
  refine .next (.left (.left .root)) ?_
  exact (cancel i j le).context (fun u => u ◇ t (j+2)) (fun d => .left d)

theorem endless (k) : ∀ i j, i < j → ¬ Stops (state (i+1) (j+1)) k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro i j h p
    obtain ⟨u,a,b⟩ := round i j (by omega)
    obtain ⟨_,lt,q⟩ := p.tail a
    obtain ⟨m,le,w⟩ := q.mono b
    rw [show j-i = (j-i-1)+1 by omega] at w
    exact ih m (by omega) _ _ (by omega) w

def drive : Nat → Term → Option Term
  | 0, t => some t
  | k+1, t => do
    let ⟨u,_⟩ ← Lambweh.step? t
    drive k u

theorem driven {k t u} (p : drive k t = some u) : Steps t u := by
  induction k generalizing t with
  | zero => simp [drive] at p; rw [p]; exact .refl
  | succ k ih =>
    cases e : Lambweh.step? t with
    | none => simp [drive,e] at p
    | some v => exact .next v.property.beta (ih (by simpa [drive,e] using p))

set_option maxRecDepth 8192 in
theorem enter : Steps program (state 2 4) :=
  driven (k := 32) (by decide +kernel)

theorem divergent : ¬ HasNormalForm program := by
  intro hn
  obtain ⟨_,s⟩ := standard hn
  obtain ⟨k,_,p⟩ := s.mono enter
  exact endless k 1 3 (by decide) p

#print axioms divergent
end Scan.Swap
