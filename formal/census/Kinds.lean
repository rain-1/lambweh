import Delays

/-! Indexed ordinary arguments and H-arguments. Lambweh note 120. -/
namespace Scan.Kinds
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
local infixl:70 " ◇ " => Term.app

def src := "010001101000010110000001110000111110011011010"
def b (x z : Term) := lam (x ◇ (var 0 ◇ z))
def j (x y : Term) := lam (y ◇ b x (var 1))
def h (x : Term) := lam (j x (var 1))
def q (x : Term) := j (h x) (b x (h x))
def f := lam (var 0 ◇ h (var 3) ◇ var 0)
def arg (e : Nat) (x : Term) := if e = 0 then x else h x

theorem fixedH (a : Fixed x) : Fixed (h x) := by
  constructor <;> intros <;> simp [h,j,b,lift,subst,a.1,a.2] <;> omega
theorem fixedB (a : Fixed x) (c : Fixed z) : Fixed (b x z) := by
  constructor <;> intros <;> simp [b,lift,subst,a.1,a.2,c.1,c.2]
theorem fixedA (e : Nat) (a : Fixed x) : Fixed (arg e x) := by
  unfold arg; split; exact a; exact fixedH a

inductive G : Term → Nat → Prop where
  | start : G f 1
  | more : G x i → i ≤ k → G x k
  | inner : G x (i+1) → G y (k+1) → e ≤ 1 →
      G (b x (arg e y)) (max i (k+e-1) + 1)
  | partialH : G x (i+1) → G y (k+1) → e ≤ 1 →
      G (j x (arg e y)) (max i k + e + 1)
  | special : G x (i+1) → G (q x) (i+1)
  | call : G x (i+1) → G y (k+1) → e ≤ 1 →
      G (x ◇ arg e y) (max i k + e)
  | pre : G x (i+1) → G y (k+1) → e ≤ 1 →
      G (h x ◇ arg e y) (max i k + e + 1)

theorem G.fixed (g : G t i) : Fixed t := by
  induction g with
  | start => constructor <;> intros <;> simp [f,h,j,b,lift,subst] <;> omega
  | more _ _ ih => exact ih
  | inner _ _ _ a c => exact fixedB a (fixedA _ c)
  | special _ a =>
    have u := fixedH a
    have v := fixedB a u
    constructor <;> intros <;> simp only [q,j,b,lift,subst,u.1,u.2,a.1,a.2] <;> simp
  | @partialH x i y k e _ _ _ a c | @call x i y k e _ _ _ a c | @pre x i y k e _ _ _ a c =>
    have u := fixedH a
    have v := fixedA e c
    constructor <;> intros <;> simp [j,b,lift,subst,a.1,a.2,v.1,v.2,u.1,u.2] <;> omega

theorem sf (g : Fixed t) : Head (f ◇ t) (t ◇ h t ◇ t) := by
  have p := Head.root (b := var 0 ◇ h (var 3) ◇ var 0) (a := t)
  simpa [f,subst,h,j,b,g.1] using p
theorem sh (a : Fixed x) (c : Fixed y) : Head (h x ◇ y) (j x y) := by
  have p := Head.root (b := j x (var 1)) (a := y)
  simpa [h,j,b,subst,a.2,c.1] using p
theorem sj (a : Fixed x) (c : Fixed y) (d : Fixed z) :
    Head (j x y ◇ z) (y ◇ b x z) := by
  have p := Head.root (b := y ◇ b x (var 1)) (a := z)
  simpa [j,b,subst,a.2,c.2,d.1] using p
theorem sb (a : Fixed x) (c : Fixed z) (v : Term) :
    Head (b x z ◇ v) (x ◇ (v ◇ z)) := by
  have p := Head.root (b := x ◇ (var 0 ◇ z)) (a := v)
  simpa [b,subst,a.2,c.2] using p

def Move (t : Term) (i : Nat) := ∃ u v, Head t u ∧ Steps u v ∧ G v i

theorem Move.more (p : Move t i) (e : i ≤ k) : Move t k := by
  obtain ⟨_,_,a,c,g⟩ := p
  exact ⟨_,_,a,c,.more g e⟩

def Ready (x : Term) (n : Nat) := 1 ≤ n ∧ ∀ {y k e}, G y (k+1) → e ≤ 1 →
    Move (x ◇ arg e y) (max (n-1) k + e)

theorem table (a : G x (i+1)) (c : G y (k+1)) (u : d ≤ 1) (v : e ≤ 1) :
    G (arg d x ◇ arg e y) (max i k + e + d) := by
  cases d with
  | zero => exact .call a c v
  | succ d =>
    have : d = 0 := by omega
    subst d
    exact .pre a c v

theorem rf : Ready f 1 := by
  refine ⟨by decide,?_⟩
  intro y k e g d
  cases e with
  | zero =>
    have p : G (y ◇ h y) (k+1) := by
      simpa [Nat.max_self,arg] using G.call g g (by decide : 1 ≤ 1)
    exact ⟨_,_,sf g.fixed,.refl,.more (.call p g (by decide : 0 ≤ 1)) (by omega)⟩
  | succ e =>
    have : e = 0 := by omega
    subst e
    have a := g.fixed
    have u := fixedH a
    have v := fixedH u
    exact ⟨_,_,sf u,.next (.left (sh a v).beta) (.next (sj a v u).beta
      (.next (sh u (fixedB a u)).beta .refl)),.more (.special g) (by omega)⟩

theorem rb (a : G x (i+1)) (c : G z (k+1)) (v : e ≤ 1) :
    Ready (b x (arg e z)) (max i (k+e-1)+1) := by
  refine ⟨by omega,?_⟩
  intro y r d u w
  have mid := table u c w v
  have low := G.more mid (by omega : max r k + e + d ≤ (max r k + e + d - 1)+1)
  refine ⟨_,_,sb a.fixed (fixedA _ c.fixed) _,.refl,?_⟩
  exact .more (.call a low (by decide : 0 ≤ 1)) (by omega)

theorem rj (a : G x (i+1)) (c : G z (k+1)) (v : e ≤ 1) :
    Ready (j x (arg e z)) (max i k+e+1) := by
  refine ⟨by omega,?_⟩
  intro y r d u w
  refine ⟨_,_,sj a.fixed (fixedA _ c.fixed) (fixedA _ u.fixed),.refl,?_⟩
  exact .more (table c (.inner a u w) v (by decide : 0 ≤ 1)) (by omega)

theorem rq (g : G x (i+1)) : Ready (q x) (i+1) := by
  refine ⟨by omega,?_⟩
  intro y k e u v
  have a := g.fixed
  have p := fixedH a
  have t := G.pre g u v
  have t' := G.pre g t (by decide : 0 ≤ 1)
  exact ⟨_,_,sj p (fixedB a p) (fixedA _ u.fixed),
    .next (sb a p _).beta (.next (.right (sb p (fixedA _ u.fixed) _).beta) .refl),
    .more (.call g t' (by decide : 0 ≤ 1)) (by omega)⟩

theorem progress (g : G t i) : Ready t i ∨ Move t i := by
  induction g with
  | start => exact .inl rf
  | inner a c v => exact .inl (rb a c v)
  | partialH a c v => exact .inl (rj a c v)
  | special g => exact .inl (rq g)
  | more _ e ih =>
    rcases ih with ⟨le,u⟩|u
    · exact .inl ⟨by omega, fun a d => (u a d).more (by omega)⟩
    · exact .inr (u.more e)
  | pre a c v =>
    exact .inr ⟨_,_,sh a.fixed (fixedA _ c.fixed),.refl,.partialH a c v⟩
  | @call x i y k e a c v ix _ =>
    right
    rcases ix with ⟨_,u⟩|⟨_,_,head,p,g'⟩
    · exact u c v
    · exact ⟨_,_,.left head,p.context (fun w => w ◇ arg e y) (fun d => .left d),
        .call g' c v⟩

theorem impossible (n : Nat) : ∀ {t}, G t 0 → ¬ Stops t n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro t g s
    rcases progress g with ⟨u,_⟩|⟨_,_,a,p,g'⟩
    · omega
    obtain ⟨_,l₁,s₁⟩ := s.tail a
    obtain ⟨r,l₂,s₂⟩ := s₁.mono p
    exact ih r (by omega) g' s₂

def program := lam (var 0 ◇ var 0) ◇ f

theorem forever (n : Nat) : ¬ Stops program n := by
  intro s
  have p : Head program (f ◇ f) := .root
  obtain ⟨m,_,q⟩ := s.tail p
  exact impossible m (.call .start .start (by decide : 0 ≤ 1)) q

theorem divergent : ¬ HasNormalForm program := by
  intro h
  obtain ⟨_,hs⟩ := standard h
  exact forever _ hs

#print axioms divergent
end Scan.Kinds
