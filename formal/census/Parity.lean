import Forward

/-! A parity test stabilizes after the second application. See Lambweh note 115. -/
namespace Scan.Parity
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
open Scan.Forward (Gives chain red drop)
local infixl:70 " ◇ " => Term.app
local infix:50 " ≽ " => Gives

def src := "010001101000011000010110001110010111010000010"
def I := lam (var 0)
def Q := lam I
def K (x : Term) := lam x
def h (x : Term) := lam (var 0 ◇ K x ◇ (x ◇ var 0 ◇ Q))
def F := lam (var 0 ◇ lam (var 0 ◇ K (var 2) ◇ (var 1 ◇ var 0 ◇ Q)))
def U : Nat → Term
  | 0 => F
  | n+1 => h (U n)
def P (j k : Nat) := U j ◇ K (U k)

theorem fx (n : Nat) : Fixed (U n) := by
  induction n with
  | zero => constructor <;> intros <;> simp [U,F,K,Q,I,lift,subst] <;> omega
  | succ n ih =>
    constructor <;> intros <;> simp [U,h,K,Q,I,lift,subst,ih.1,ih.2]
theorem fk (a : Fixed x) : Fixed (K x) := by
  constructor <;> intros <;> simp [K,lift,subst,a.1,a.2]
theorem qi : Fixed Q := by constructor <;> intros <;> simp [Q,I,lift,subst]
theorem id : Fixed I := by constructor <;> intros <;> simp [I,lift,subst]

theorem sf (g : Fixed x) : Head (F ◇ x) (x ◇ h x) := by
  have p := Head.root (b := var 0 ◇ lam (var 0 ◇ K (var 2) ◇ (var 1 ◇ var 0 ◇ Q))) (a := x)
  simpa [F,h,K,I,Q,subst,g.1] using p
theorem sh (a : Fixed x) (y : Term) : Beta (h x ◇ y) (y ◇ K x ◇ (x ◇ y ◇ Q)) := by
  have p := Beta.root (b := var 0 ◇ K x ◇ (x ◇ var 0 ◇ Q)) (a := y)
  simpa [h,K,I,Q,subst,a.2] using p
theorem sk (a : Fixed x) (y : Term) : Beta (K x ◇ y) x := by
  have p := Beta.root (b := x) (a := y)
  simpa [K,a.2] using p
theorem left (a : Steps x y) (z) : Steps (x ◇ z) (y ◇ z) :=
  a.context (fun u => u ◇ z) (fun d => .left d)
theorem right (z) (a : Steps x y) : Steps (z ◇ x) (z ◇ y) :=
  a.context (fun u => z ◇ u) (fun d => .right d)

theorem qstep (n) : Steps (U (n+1) ◇ Q) (U n ◇ Q ◇ Q) :=
  .next (sh (fx n) Q) (.next (.left .root) (.next .root .refl))

theorem toggle (n) :
    (Steps (U n ◇ Q) I ∧ Steps (U (n+1) ◇ Q) Q) ∨
    (Steps (U n ◇ Q) Q ∧ Steps (U (n+1) ◇ Q) I) := by
  induction n with
  | zero =>
    have p : Steps (U 0 ◇ Q) I := .next (sf qi).beta (.next .root .refl)
    exact .inl ⟨p,(qstep 0).trans ((left p Q).trans (.next .root .refl))⟩
  | succ n ih =>
    rcases ih with ⟨_,p⟩|⟨_,p⟩
    · exact .inr ⟨p,(qstep _).trans ((left p Q).trans (.next .root .refl))⟩
    · exact .inl ⟨p,(qstep _).trans ((left p Q).trans (.next .root .refl))⟩

theorem istep (n) : Steps (U (n+1) ◇ I) (U n) :=
  .next (sh (fx n) I) (.next (.left .root) (.next (sk (fx n) _) .refl))

theorem base (k) : Steps (P 0 k) (U k) :=
  .next (sf (fk (fx k))).beta (.next (sk (fx k) _) .refl)

theorem nextP (k j) {v} (p : Steps (P j k) v) : Steps (P (j+1) k) (U k ◇ (v ◇ Q)) :=
  .next (sh (fx j) _) (.next (.left (sk (fx k) _)) (right _ (left p Q)))

def Forwards (v : Term) := ∀ x, Fixed x → v ◇ x ≽ x

theorem forwardsH (f : Fixed x) : Forwards (h x) := by
  intro y _
  exact chain (red (.next (sh f _) .refl)) (chain (drop _ _) (drop _ _))

theorem forwardsU (n) : Forwards (U n) := by
  cases n with
  | zero =>
    intro x g
    exact chain (red (.next (sf g).beta .refl)) (drop _ _)
  | succ n => exact forwardsH (fx n)

theorem stable {k v} (p : Steps (P 2 k) v) (q : Steps (U k ◇ (v ◇ Q)) v) (n) :
    Steps (P (n+2) k) v := by
  induction n with
  | zero => exact p
  | succ n ih => exact (nextP _ _ ih).trans q

theorem settle (j k) : ∃ v, Steps (P (j+2) k) v ∧ Forwards v := by
  cases k with
  | zero =>
    have fi : Steps (F ◇ I) (h I) := .next (sf id).beta (.next .root .refl)
    have fq : Steps (F ◇ Q) I := .next (sf qi).beta (.next .root .refl)
    have hq : Steps (h I ◇ Q) I := .next (sh id Q) (.next (.left .root)
      (.next .root (.next (.left .root) (.next .root .refl))))
    have one : Steps (P 1 0) (h I) := (nextP _ _ (base 0)).trans ((right _ fq).trans fi)
    have same : Steps (U 0 ◇ (h I ◇ Q)) (h I) := (right _ hq).trans fi
    exact ⟨_,stable ((nextP _ _ one).trans same) same j,forwardsH id⟩
  | succ n =>
    rcases toggle n with ⟨p,q⟩|⟨p,q⟩
    · have one := (nextP _ _ (base (n+1))).trans ((right _ q).trans q)
      have two := (nextP _ _ one).trans
        ((right _ (show Steps (Q ◇ Q) I from .next .root .refl)).trans (istep n))
      exact ⟨_,stable two ((right _ p).trans (istep n)) j,forwardsU n⟩
    · have one := (nextP _ _ (base (n+1))).trans ((right _ q).trans (istep n))
      have two := (nextP _ _ one).trans ((right _ p).trans q)
      have same := (right (U (n+1)) (show Steps (I ◇ Q) Q from .next .root .refl)).trans q
      exact ⟨_,stable two same j,fun _ _ => red (.next .root .refl)⟩

theorem strip (k j) : U k ◇ U (j+2) ≽ F ◇ U (j+2) := by
  induction k with
  | zero => exact red .refl
  | succ k ih =>
    obtain ⟨v,p,w⟩ := settle j k
    have d : Fixed (U k ◇ U (j+2) ◇ Q) := by
      constructor <;> intros <;>
        simp [lift,subst,(fx k).1,(fx k).2,(fx (j+2)).1,(fx (j+2)).2,qi.1,qi.2]
    exact chain (red (.next (sh (fx k) _) (left p _))) (chain (w _ d) (chain (drop _ _) ih))

theorem endless (k) : ∀ i, ¬ Stops (F ◇ U (i+1)) k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro i p
    obtain ⟨_,lt,q⟩ := p.tail (sf (fx (i+1)))
    obtain ⟨m,le,w⟩ := strip (i+1) i _ q
    exact ih m (by omega) (i+1) w

def program := lam (var 0 ◇ var 0) ◇ F
theorem divergent : ¬ HasNormalForm program := by
  intro hn
  obtain ⟨_,s⟩ := standard hn
  have p : Head program (F ◇ F) := .root
  obtain ⟨_,_,u⟩ := s.tail p
  obtain ⟨k,_,v⟩ := u.tail (sf (fx 0))
  exact endless k 0 v
#print axioms divergent
end Scan.Parity
