import Delays

/-! A two-level shift after a finite prefix. Lambweh note 24. -/
namespace Scan.Forward
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
local infixl:70 " ◇ " => Term.app

def src := "010001101000010110000001011000001001111011010"
def proj := lam (lam (var 0))
def h (x : Term) := lam (lam (var 0 ◇ proj ◇ (x ◇ var 1)))
def f := lam (var 0 ◇ h (var 2) ◇ var 0)
def t : Nat → Term
  | 0 => f
  | n+1 => h (t n)

theorem fixedT (n : Nat) : Fixed (t n) := by
  induction n with
  | zero => constructor <;> intros <;> simp [t,f,h,proj,lift,subst] <;> omega
  | succ n ih =>
    constructor <;> intros <;> simp [t,h,proj,lift,subst,ih.1,ih.2] <;> omega

theorem sf (n) : Head (f ◇ t n) (t n ◇ t (n+1) ◇ t n) := by
  have p := Head.root (b := var 0 ◇ h (var 2) ◇ var 0) (a := t n)
  simpa [f,t,h,proj,subst,(fixedT n).1] using p

def Gives (x y : Term) := ∀ n, Stops x n → ∃ k, k ≤ n ∧ Stops y k
local infix:50 " ≽ " => Gives

theorem chain (p : x ≽ y) (q : y ≽ z) : x ≽ z := by
  intro n s
  obtain ⟨_,u,v⟩ := p _ s
  obtain ⟨_,a,c⟩ := q _ v
  exact ⟨_,Nat.le_trans a u,c⟩
instance : Trans Gives Gives Gives := ⟨chain⟩

theorem drop (x y : Term) : x ◇ y ≽ x := fun _ s => project s rfl

theorem red (s : Steps x y) : x ≽ y := fun _ u => u.mono s

theorem pair (n) (g : Fixed y) (z : Term) :
    Steps (t (n+1) ◇ y ◇ z) (z ◇ proj ◇ (t n ◇ y)) := by
  have a : Head (t (n+1) ◇ y) (lam (var 0 ◇ proj ◇ (t n ◇ y))) := by
    have p := Head.root (b := lam (var 0 ◇ proj ◇ (t n ◇ var 1))) (a := y)
    simpa [t,h,proj,subst,(fixedT n).2,g.1] using p
  refine .next (.left a.beta) ?_
  have p := Head.root (b := var 0 ◇ proj ◇ (t n ◇ y)) (a := z)
  have b : Head (lam (var 0 ◇ proj ◇ (t n ◇ y)) ◇ z)
      (z ◇ proj ◇ (t n ◇ y)) := by
    simpa [subst,proj,(fixedT n).2,g.2] using p
  exact .next b.beta .refl

theorem strip (n) (g : Fixed y) (z : Term) :
    t (n+1) ◇ y ◇ proj ◇ z ≽ t n ◇ y ◇ z := by
  apply red
  refine ((pair n g proj).context (fun u => u ◇ z) (fun d => .left d)).trans ?_
  exact .next (.left (.left .root)) (.next (.left .root) .refl)

theorem shift (n) (g : Fixed y) : t n ◇ y ◇ proj ◇ (t n ◇ proj) ≽ f ◇ y := by
  have idFix : Fixed proj := by constructor <;> intros <;> simp [proj,lift,subst]
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => exact chain (drop _ _) (drop _ _)
    | 1 => exact chain (strip 0 g _) (drop _ _)
    | n+2 =>
      calc
        _ ≽ t (n+1) ◇ y ◇ (t (n+2) ◇ proj) := strip _ g _
        _ ≽ t (n+2) ◇ proj ◇ proj ◇ (t n ◇ y) := red (pair _ g _)
        _ ≽ t (n+1) ◇ proj ◇ (t n ◇ y) := strip _ idFix _
        _ ≽ t n ◇ y ◇ proj ◇ (t n ◇ proj) := red (pair _ idFix _)
        _ ≽ f ◇ y := ih n (by omega)

theorem reset (n) (g : Fixed y) : t n ◇ y ◇ t n ≽ f ◇ y := by
  cases n with
  | zero => exact drop _ _
  | succ n =>
    calc
      _ ≽ t (n+1) ◇ proj ◇ (t n ◇ y) := red (pair _ g _)
      _ ≽ t n ◇ y ◇ proj ◇ (t n ◇ proj) :=
        red (pair _ (by constructor <;> intros <;> simp [proj,lift,subst]) _)
      _ ≽ f ◇ y := shift _ g

theorem endless (k) : ∀ n, ¬ Stops (f ◇ t n) k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro n p
    obtain ⟨_,lt,q⟩ := p.tail (sf n)
    obtain ⟨m,le,r⟩ := reset n (fixedT (n+1)) _ q
    exact ih m (by omega) (n+1) r

def program := lam (var 0 ◇ var 0) ◇ f

theorem divergent : ¬ HasNormalForm program := by
  intro hn
  obtain ⟨_,s⟩ := standard hn
  have p : Head program (f ◇ f) := .root
  obtain ⟨k,_,q⟩ := s.tail p
  exact endless k 0 q

#print axioms divergent
end Scan.Forward
