import Scan

/-! 45-B. Two index changes leave one permanent lambda. See note 184.
    Uses only Lambweh's BLC reduction, confluence and source encoding. -/
namespace Scan.InfinitePrefix
open BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def src := "010001101000010110000001111001111000111000110"
def F := lam (var 0 ◇ lam (lam (var 2 ◇ (var 2 ◇ lam (var 2)))) ◇ lam (var 1))
def program := lam (var 0 ◇ var 0) ◇ F
theorem input : enc program = src ∧ fvb program = 0 ∧ size program = 45 := by decide +kernel

-- All arguments of the following syntactic constructors will be closed.
def D : Nat → Term
  | 0 => F
  | n+1 => lam (lam (D n ◇ (D n ◇ lam (var 2))))

def K : Nat → Term → Term
  | 0, t => t
  | n+1, t => lam (K n t)
def R : Nat → Term → Term
  | 0, t => t
  | n+1, t => F ◇ R n t

def Fixed (x : Term) := ∀ σ, sub σ x = x
theorem fixedD (n) : Fixed (D n) := by
  induction n with
  | zero => intro σ; rfl
  | succ n ih => intro σ; unfold Fixed at ih; simp only [D,sub,ih]; rfl

theorem fixedK {x} (hx : Fixed x) (n) : Fixed (K n x) := by
  induction n with
  | zero => exact hx
  | succ n ih => intro σ; exact congrArg lam (ih (up σ))

theorem fixedR {x} (hx : Fixed x) (n) : Fixed (R n x) := by
  induction n with
  | zero => exact hx
  | succ n ih => intro σ; exact congrArg (app F) (ih σ)

theorem shift {x} (hx : Fixed x) : ren Nat.succ x = x :=
  (ren_eq_sub x Nat.succ).trans (hx _)

theorem erase {x} (hx : Fixed x) (y) : Red (lam x ◇ y) x := by
  exact .step (.root x y) (by unfold inst; rw [hx]; exact .refl _)

theorem unfoldF {x} (hx : Fixed x) :
    Red (F ◇ x) (x ◇ lam (lam (x ◇ (x ◇ lam (var 2)))) ◇ lam x) := by
  unfold F
  refine .step (.root _ _) ?_
  simp only [inst, sub, up, scons, shift hx]
  exact .refl _

theorem unfoldD (n) {y} (hy : Fixed y) :
    Red (D (n+1) ◇ y) (lam (D n ◇ (D n ◇ lam y))) := by
  rw [D]
  refine .step (.root _ _) ?_
  simp only [inst, sub, up, scons, shift hy]
  rw [fixedD n]
  exact .refl _

theorem cancelOne {x} (hx : Fixed x) : Red (F ◇ lam (lam x)) x :=
  (unfoldF (fixedK hx 2)).trans
    (((erase (fixedK hx 1) _).app (.refl _)).trans (erase hx _))

theorem Kadd (a b) (t) : K (a+b) t = K a (K b t) := by
  induction a with
  | zero => rw [Nat.zero_add,K]
  | succ a ih => rw [Nat.succ_add,K,ih,K]

theorem Radd (a b) (t) : R (a+b) t = R a (R b t) := by
  induction a with
  | zero => rw [Nat.zero_add,R]
  | succ a ih => rw [Nat.succ_add,R,ih,R]

theorem insideR (n) {x y} (p : Red x y) : Red (R n x) (R n y) := by
  induction n with
  | zero => exact p
  | succ n ih => exact .app (.refl F) ih

theorem insideK (n) {x y} (p : Red x y) : Red (K n x) (K n y) := by
  induction n with
  | zero => exact p
  | succ n ih => exact ih.lam

theorem cancel (n) {x} (hx : Fixed x) : Red (R n (K (2*n) x)) x := by
  induction n generalizing x with
  | zero => exact .refl _
  | succ n ih =>
    rw [R,show 2*(n+1) = 2*n+2 by omega,Kadd]
    exact ((Red.refl F).app (ih (fixedK hx 2))).trans (cancelOne hx)

-- Cancel n pairs, retaining a specific number of calls and binders.
theorem peel {a b u v n : Nat} {t} (ht : Fixed t)
    (e : a = u+n) (d : b = 2*n+v) :
    Red (R a (K b t)) (R u (K v t)) := by
  rw [e,d,Radd,Kadd]
  exact insideR _ (cancel _ (fixedK ht _))

theorem action (n) {y} (hy : Fixed y) :
    Red (D n ◇ y) (K n (R (n+1) (K n y))) := by
  induction n generalizing y with
  | zero => exact .refl _
  | succ n ih =>
    refine (unfoldD n hy).trans (Red.lam ?_)
    refine ((Red.refl (D n)).app (ih (fixedK hy 1))).trans ?_
    refine (ih (fixedK (fixedR (fixedK (fixedK hy 1) n) (n+1)) n)).trans ?_
    rw [← Kadd,← Kadd n 1]
    refine insideK n ?_
    rw [show n+n = 2*n by omega,R]
    exact .app (.refl _) (cancel n (fixedR (fixedK hy (n+1)) (n+1)))

theorem initial (n) :
    Red (F ◇ D (n+1)) (K n (R (n+2) (K (n+1) (D (n+2))))) := by
  refine (unfoldF (fixedD (n+1))).trans ?_
  refine ((action (n+1) (fixedD (n+2))).app (.refl _)).trans ?_
  exact erase (fixedK (fixedR (fixedK (fixedD (n+2)) (n+1)) (n+2)) n) _

theorem extra (s) :
    Red (F ◇ lam (D (2*s))) (K (2*s) (R s (D (2*s)))) := by
  have d := fixedD (2*s)
  refine (unfoldF (fixedK d 1)).trans ?_
  refine ((erase d _).app (.refl _)).trans ?_
  refine (action (2*s) (fixedK d 2)).trans ?_
  rw [← Kadd]
  exact insideK _ (peel (v := 0) (n := s+1) d (by omega) (by omega))

theorem odd (r) :
    Red (F ◇ D (2*r+1)) (K (2*r) (R (r+1) (D (2*r+2)))) := by
  refine (initial (2*r)).trans (insideK _ ?_)
  refine (peel (n := r) (u := r+2) (v := 1) (fixedD _) (by omega) (by omega)).trans ?_
  rw [show 2*r+2 = 2*(r+1) by omega, Radd (r+1) 1]
  refine (insideR (r+1) (extra (r+1))).trans ?_
  exact cancel (r+1) (fixedR (fixedD _) (r+1))

theorem even (r) :
    Red (F ◇ D (2*r+2)) (K (2*r+1) (R (r+2) (D (2*r+3)))) := by
  refine (initial (2*r+1)).trans (insideK _ ?_)
  exact peel (n := r+1) (v := 0) (fixedD _) (by omega) (by omega)

def S (r : Nat) := R (r+1) (D (2*r+1))
theorem fixedS (r) : Fixed (S r) := fixedR (fixedD _) _

theorem round (r) : Red (S r) (lam (S (r+1))) := by
  unfold S
  rw [Radd r 1]
  refine (insideR r (odd r)).trans ?_
  refine (cancel r (fixedR (fixedD _) (r+1))).trans ?_
  rw [Radd r 1, show 2*(r+1)+1 = 2*r+3 by omega]
  refine (insideR r (even r)).trans ?_
  exact peel (n := r) (u := 0) (v := 1) (fixedR (fixedD _) (r+2)) (by omega) (by omega)

theorem enter : Red program (S 1) := by
  refine Red.step (.root _ _) ?_
  change Red (F ◇ F) _
  refine (unfoldF (fixedD 0)).trans ?_
  exact ((round 0).app (.refl _)).trans (erase (fixedS 1) _)

theorem prefixes (n) : Red program (K n (S (n+1))) := by
  induction n with
  | zero => exact enter
  | succ n ih =>
    refine ih.trans ?_
    rw [Kadd n 1]
    exact insideK n (round (n+1))

-- A head normal form has a finite lambda prefix and then a variable spine.
inductive Headed : Nat → Term → Prop where
  | spine {t} : Neutral t = true → Headed 0 t
  | bind {n t} : Headed n t → Headed (n+1) (lam t)

theorem spineStep {t u} (p : Beta t u) : Neutral t = true → Neutral u = true := by
  induction p with
  | root => simp [Neutral]
  | lam => simp [Neutral]
  | fn _ ih => exact ih
  | arg => exact id

theorem headStep {t u n} (p : Beta t u) (h : Headed n t) : Headed n u := by
  induction h generalizing u with
  | spine a => exact .spine (spineStep p a)
  | bind _ ih =>
    cases p with
    | lam a => exact .bind (ih a)

theorem headKeep {t u n} (p : Red t u) (h : Headed n t) : Headed n u := by
  induction p with
  | refl => exact h
  | step b _ ih => exact ih (headStep b h)

theorem parsRed {t u} (p : Pars t u) : Red t u := by
  induction p with
  | refl => exact .refl _
  | step a _ ih => exact a.red.trans ih

theorem joinPaths {t u v} (p : Red t u) (q : Red t v) :
    ∃ z, Red u z ∧ Red v z := by
  induction q generalizing u with
  | refl => exact ⟨_, .refl _, p⟩
  | step b _ ih =>
    obtain ⟨w,uw,vw⟩ := p.pars.strip b.par
    obtain ⟨z,wz,endStep⟩ := ih (parsRed vw)
    exact ⟨z,uw.red.trans wz,endStep⟩

theorem unlam {x y} (h : Red (lam x) y) : ∃ z, y = lam z ∧ Red x z := by
  generalize e : lam x = t at h
  induction h generalizing x with
  | refl => exact ⟨x,e.symm,.refl _⟩
  | step b _ ih =>
    rw [← e] at b
    cases b with
    | lam a =>
      obtain ⟨z,hz,p⟩ := ih rfl
      exact ⟨z,hz,.step a p⟩

theorem tooMany (n) : ∀ t u, Red (K (n+1) t) u → Headed n u → False := by
  induction n with
  | zero =>
    intro t u p h
    obtain ⟨z,rfl,_⟩ := unlam p
    cases h with
    | spine h => contradiction
  | succ n ih =>
    intro t u p h
    obtain ⟨z,rfl,q⟩ := unlam p
    cases h with
    | bind a => exact ih t z q a

theorem noHead {n u} (p : Red program u) : ¬ Headed n u := by
  intro h
  obtain ⟨z,q,r⟩ := joinPaths (prefixes (n+1)) p
  exact tooMany n _ z q (headKeep r h)

#print axioms noHead

theorem normalHead (t : Term) (h : Normal t) : ∃ n, Headed n t := by
  induction t with
  | var i => exact ⟨0,.spine rfl⟩
  | lam b ih =>
    obtain ⟨n,hb⟩ := ih (fun z hz => h _ (.lam hz))
    exact ⟨n+1,.bind hb⟩
  | app f a _ _ => exact ⟨0,.spine (neutral_of_normal f a h)⟩

theorem divergent : ¬ WN program := by
  rintro ⟨v,p,nv⟩
  obtain ⟨n,h⟩ := normalHead v nv
  exact noHead p h

theorem result : ∃ t, enc t = src ∧ fvb t = 0 ∧ size t = 45 ∧ ¬ WN t :=
  ⟨program,input.1,input.2.1,input.2.2,divergent⟩
#print axioms result
end Scan.InfinitePrefix

namespace Scan.InfinitePrefix
open BLC

/-- A one-row extension. The old classifier and its own exception ledger are unchanged. -/
def extend (old : String → Option Bool) (s : String) : Option Bool :=
  if s = src then some false else old s

def Valid (s : String) (b : Bool) :=
  ∃ t, enc t = s ∧ fvb t = 0 ∧ size t ≤ 45 ∧ (b = true ↔ WN t)

def a := "010001100110100001100000011110000101110101110"
def c := "010001101000011001011000000001111100111101010"

theorem sound {old : String → Option Bool}
    (prior : ∀ {s b}, old s = some b → Valid s b)
    {s b} (h : extend old s = some b) : Valid s b := by
  unfold extend at h
  split at h
  · subst s
    cases h
    exact ⟨program,input.1,input.2.1,Nat.le_of_eq input.2.2,by simp [divergent]⟩
  · exact prior h

theorem remaining {old : String → Option Bool} {s : String} {other : Prop}
    (different : other → s ≠ src)
    (prior : old s = none ↔ other ∨ s ∈ [a,src,c]) :
    extend old s = none ↔ other ∨ s ∈ [a,c] := by
  unfold extend
  split
  · subst s
    have no : ¬ other := fun h => different h rfl
    simp [no, show src ≠ a by decide +kernel, show src ≠ c by decide +kernel]
  · rename_i h
    simp [prior,h]

theorem exact45 {old : String → Option Bool} {t : Term}
    (prior : old (enc t) = none ↔ enc t ∈ [a,src,c]) :
    extend old (enc t) = none ↔ enc t ∈ [a,c] := by
  simpa only [false_or] using
    (remaining (other := False) (old := old) (s := enc t) False.elim
      (by simpa only [false_or] using prior))

#print axioms sound
#print axioms exact45
end Scan.InfinitePrefix
