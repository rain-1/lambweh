import Returns
import Theory.KAlgebraNorm
import Std.Data.HashSet.Lemmas
import Std.Data.HashMap.Lemmas

namespace Scan.Cut
open Limb.Trap Limb.Trap.Term
open Scan.Parity (left right)
open Scan.Returns (shL shS)
local infixl:70 " ◇ " => Term.app

def src5 := "010001101000011000011100000011100111001111010"
def src6 := "010001101000011000011100000011110011100111010"
def tri (p : Bool) (x y z : Term) := if p then x ◇ (y ◇ (y ◇ z)) else y ◇ (y ◇ (x ◇ z))
def C (p : Bool) (x y : Term) := lam (tri p (lift 0 x) (lift 0 y) (var 0))
def b (p : Bool) (x : Term) := lam (C p (lift 0 x) (var 0))
def h (p : Bool) (x : Term) := lam (lift 0 x ◇ b p (var 0))
def F (p : Bool) := lam (var 0 ◇ h p (var 0))
def P (p : Bool) := h p (F p)
def Q (p : Bool) := h p (P p)
def c (p : Bool) (x : Term) := h p (b p x)
def program (p : Bool) := lam (var 0 ◇ var 0) ◇ F p

@[simp] theorem cs (p x y i a) :
    subst i a (C p x y) = C p (subst i a x) (subst i a y) := by
  cases p <;> simp [C,tri,subst,shS]
@[simp] theorem bs (p x i a) : subst i a (b p x) = b p (subst i a x) := by
  simp [b,subst,shS]
@[simp] theorem hs (p x i a) : subst i a (h p x) = h p (subst i a x) := by
  simp [h,subst,shS]
theorem sc (p x y z) : Beta (C p x y ◇ z) (tri p x y z) := by
  have a := Beta.root (b := tri p (lift 0 x) (lift 0 y) (var 0)) (a := z)
  cases p <;> simpa [C,tri,subst,sub_lift] using a
theorem sb (p x z) : Beta (b p x ◇ z) (C p x z) := by
  simpa [b,subst,sub_lift] using (Beta.root (b := C p (lift 0 x) (var 0)) (a := z))
theorem sh (p x z) : Beta (h p x ◇ z) (x ◇ b p z) := by
  simpa [h,subst,sub_lift] using (Beta.root (b := lift 0 x ◇ b p (var 0)) (a := z))
theorem sf (p x) : Beta (F p ◇ x) (x ◇ h p x) := by
  simpa [F,subst] using (Beta.root (b := var 0 ◇ h p (var 0)) (a := x))
theorem sp (p x) : Steps (P p ◇ x) (C p x (c p x)) :=
  .next (sh _ _ _) (.next (sf _ _) (.next (sb _ _ _) .refl))
theorem start (p) : Steps (program p) (C p (Q p) (c p (Q p))) :=
  .next .root (.next (sf _ _) (.next (sf _ _) (sp _ _)))

abbrev A := HasNormalForm
def N (x : Term) := ∃ y, Steps x y ∧ Normal y ∧ ∀ u, y ≠ lam u

theorem nfback (p : Steps x y) (h : A y) : A x := by
  obtain ⟨_,s,n⟩ := h
  exact ⟨_,p.trans s,n⟩

theorem projectVar (s : Steps t u) (n : Normal u) :
    ∀ x, t = x ◇ var 0 → A x := by
  induction s with
  | refl =>
    intro x e
    subst_vars
    exact ⟨_,.refl,fun ⟨_,b⟩ => n ⟨_,.left b⟩⟩
  | next b s ih =>
    intro x e
    subst_vars
    cases b with
    | root => exact Limb.Theory.KAlgebraNorm.hasNF_lam_of_subst0 ⟨_,s,n⟩
    | left bp => exact nfback (.next bp .refl) (ih n _ rfl)
    | right bp => cases bp

theorem nv : N (var 0) := ⟨_,.refl,(fun ⟨_,b⟩ => by cases b),by simp⟩
theorem na (q : N x) (r : A y) : N (x ◇ y) := by
  obtain ⟨u,p,n,h⟩ := q
  obtain ⟨v,a,b⟩ := r
  refine ⟨_,(left p y).trans (right u a),?_,by simp⟩
  rintro ⟨_,z⟩
  cases z with
  | root => exact h _ rfl
  | left g => exact n ⟨_,g⟩
  | right g => exact b ⟨_,g⟩

abbrev Word := List Nat
abbrev Rel := Term → Term → Prop
def run (f : Nat → Rel) : Word → Rel
  | [], z, x => x = z
  | i::w, z, x => ∃ a, run f w z a ∧ f i a x

def Represents (R : Rel) (t : Term) := ∀ z, ∃ x, Steps (t ◇ z) x ∧ R z x
def Good (f : Nat → Rel) (w : Word) := ∀ z x, N z → run f w z x → A x
def bar : Rel := fun z x => A z → N x
def qr (p : Bool) : Rel := fun z x => x = Q p ◇ z
def bx (p odd : Bool) (R : Rel) : Rel :=
  fun z x => ∃ u, Represents R u ∧ x = (if odd then c p u else b p u) ◇ z

theorem splitRun (f : Nat → Rel) (u v : Word) (z x) :
    run f (u ++ v) z x ↔ ∃ a, run f v z a ∧ run f u a x := by
  induction u generalizing x with
  | nil => simp [run]
  | cons i u ih =>
    simp only [List.cons_append,run,ih]
    constructor
    · rintro ⟨a,⟨d,h,k⟩,s⟩
      exact ⟨d,h,a,k,s⟩
    · rintro ⟨d,h,a,k,s⟩
      exact ⟨a,⟨d,h,k⟩,s⟩

theorem oneRun (eq : f i = R) (g : R z x) : run f [i] z x := ⟨z,rfl,eq.symm ▸ g⟩
theorem repBar (e : f 0 = bar) (n : N t) : Represents (run f [0]) t :=
  fun _ => ⟨_,.refl,oneRun e (na n)⟩
theorem repQ (e : f 1 = qr p) : Represents (run f [1]) (Q p) :=
  fun _ => ⟨_,.refl,oneRun e rfl⟩
theorem repBox (e : f i = bx p odd (run f u)) (a : Represents (run f u) t) :
    Represents (run f [i]) (if odd then c p t else b p t) :=
  fun _ => ⟨_,.refl,oneRun e ⟨t,a,rfl⟩⟩

theorem repBack (p : Steps x y) (r : Represents R y) : Represents R x := by
  intro z
  obtain ⟨v,a,b⟩ := r z
  exact ⟨_,(left p z).trans a,b⟩

theorem quoteNF (a : Good f w) (r : Represents (run f w) t) : A t := by
  obtain ⟨x,p,q⟩ := r (var 0)
  obtain ⟨_,s,n⟩ := a _ _ nv q
  exact projectVar (p.trans s) n _ rfl

def order (p : Bool) (u v : Word) := if p then u ++ v ++ v else v ++ v ++ u
theorem compose (a : Represents (run f u) x) (b : Represents (run f v) y)
    (p : Bool) : Represents (run f (order p u v)) (C p x y) := by
  have triad {i j k : Term} {l m n : Word} (ai : Represents (run f l) i)
      (aj : Represents (run f m) j) (ak : Represents (run f n) k) (z) :
      ∃ t, Steps (i ◇ (j ◇ (k ◇ z))) t ∧ run f (l ++ m ++ n) z t := by
    obtain ⟨_,p1,q1⟩ := ak z
    obtain ⟨_,p2,q2⟩ := aj _
    obtain ⟨_,p3,q3⟩ := ai _
    exact ⟨_,(right i ((right j p1).trans p2)).trans p3,
      (splitRun _ _ _ _ _).mpr ⟨_,q1,(splitRun _ _ _ _ _).mpr ⟨_,q2,q3⟩⟩⟩
  intro z
  cases p
  · obtain ⟨_,s,h⟩ := triad b b a z
    exact ⟨_,.next (sc _ _ _ _) s,h⟩
  · obtain ⟨_,s,h⟩ := triad a b b z
    exact ⟨_,.next (sc _ _ _ _) s,h⟩
end Scan.Cut
