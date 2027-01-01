import Rates
import Read

/-! Account for every copy of a neutral operand and every stored argument.
We use F_(m+3) as a uniform upper bound, even for small tags. -/
namespace Thirty.Upper
open Church.Beta Church.Beta.T
open Thirty.Odd (cost larger plus square compress)
local infixl:70 " ⬝ " => T.app
variable {u i b x y m : Nat} {t v : T}

def Small (t : T) (x : Nat) := ∃ v, Red t v ∧ Rigid v ∧ bits v ≤ x

theorem Small.pre (g : Small v x) (h : Red t v) : Small t x := by
  obtain ⟨w,e,s,l⟩ := g
  exact ⟨w,h.trans e,s,l⟩

theorem Small.app (p : Small t x)
    (q : ∃ w, Red v w ∧ Normal w ∧ Scoped 1 w ∧ bits w ≤ y) :
    Small (t ⬝ v) (x+y+2) := by
  obtain ⟨a,r,⟨n,s,c⟩,ha⟩ := p
  obtain ⟨b,h,e,f,hb⟩ := q
  refine ⟨a ⬝ b,(r.left _).trans (.right _ h),⟨?_,⟨s,f⟩,by simp⟩,?_⟩
  · cases a with
    | lam a => exact False.elim (c _ rfl)
    | _ => exact ⟨n,e⟩
  · simp [bits,encode] at ha hb ⊢; omega

theorem Small.weaken (p : Small t x) (h : x ≤ y) : Small t y := by
  obtain ⟨a,r,f,g⟩ := p
  exact ⟨a,r,f,Nat.le_trans g h⟩

theorem fresh (hx : 9 ≤ x) : Small (var 0) x :=
  ⟨_,.refl _,⟨trivial,by simp [Scoped],by simp⟩,by change 2 ≤ x; omega⟩

theorem baseBody (p : Small t x) (u k : Nat) :
    Small (iter t (k+1) (C u)) ((x+2)*(k+1) + (5*u+6)) := by
  induction k with
  | zero =>
    have g := p.app (v:=C u) (y:=5*u+6)
      ⟨_,.refl _,numeral_normal u,widen _ 0 (numeral_closed u),Nat.le_of_eq (numeral_bits u)⟩
    exact g.weaken (by omega)
  | succ k ih =>
    obtain ⟨a,r,⟨n,s,_⟩,ha⟩ := ih
    have g := p.app ⟨_,r,n,s,ha⟩
    exact g.weaken (by rw [Nat.mul_succ (x+2) (k+1)]; omega)

/-- On a neutral argument, one copy at tag i+1 uses at most i+1
applications of the row. The stored X_(i+1) is read under its own binder. -/
theorem body (hu : 0 < u) (ux : u ≤ x) (hx : 9 ≤ x) (m i : Nat)
    (p : Small t x) : Small (X u i ⬝ t ⬝ X u i) (cost m x (i+1)) := by
  induction i generalizing t with
  | zero =>
    have h := baseBody p u (u-1)
    rw [Nat.sub_add_cancel hu] at h
    apply (h.pre (C_iter u t (C u))).weaken
    have z := Nat.mul_le_mul (by omega : x+2 ≤ 2*x) ux
    have lo := Nat.mul_le_mul_left x (show 1 ≤ x by omega)
    have hi : 40*x*x ≤ cost m x 1 := square (i:=m+3) (x:=x) (by omega) hx
    rw [Nat.mul_assoc] at z hi
    rw [Nat.zero_add]
    omega
  | succ i ih =>
    obtain ⟨a,r,⟨n,s,_⟩,ha⟩ := ih (fresh hx)
    have g : Red (X u (i+1)) (lam a) := by
      have e := Red.beta (lam (var 1 ⬝ var 0 ⬝ var 1)) (X u i)
      simp [sub] at e
      exact e.trans (.under r)
    have ba : bits (lam a) ≤ cost m x (i+1)+2 := by
      simp [bits,encode] at ha ⊢; omega
    have ans := ((ih p).pre (next u i t)).app ⟨_,g,n,widen _ 0 s,ba⟩
    apply ans.weaken
    let y := cost m x (i+1)
    have gy : 9 ≤ y := Nat.le_trans hx (larger hx m _)
    have hi : 40*y*y ≤ cost m x (i+1+1) := square (i:=m+3) (by omega) gy
    have lo := Nat.mul_le_mul_left (40*y) (by omega : 1 ≤ y)
    omega

/-- At the final positive tag, the b copies and their outer lambda fit
in two calls of the next row. -/
theorem readCap (hu : 0 < u) (hi : 0 < i) (hb : 2 ≤ b) (p : Rep u i b t)
    (hx : 9 ≤ x) (ux : u ≤ x) (ix : i ≤ x) (bx : b ≤ x) (m : Nat) :
    ∃ w, Red t (lam w) ∧ Rigid w ∧ bits (lam w) ≤ cost (m+1) x 2 := by
  rcases p with ⟨e,_⟩|r
  · omega
  cases i with
  | zero => omega
  | succ i =>
    have act (k : Nat) : Small (iter (X u (i+1)) k (var 0)) (cost m x ((i+1)*k)) := by
      induction k with
      | zero => exact fresh hx
      | succ k ih =>
        have g := larger hx m ((i+1)*k)
        rw [Nat.mul_succ,plus]
        exact (body hu (by omega) (by omega) m i ih).pre (next u i _)
    obtain ⟨w,h,q,l⟩ := act b
    refine ⟨_,r.trans (.under h),q,?_⟩
    have t1 := Nat.mul_le_mul ix bx
    have t2 := Nat.mul_le_mul_left x (by omega : 1 ≤ x)
    have budget : (i+1)*b+2 ≤ 40*x*x := by rw [Nat.mul_assoc]; omega
    have g := Thirty.Odd.advance (m+3) (by omega : 0 < x)
      (by omega : (i+1)*b ≤ (i+1)*b+2)
    apply Nat.le_trans _ (compress hx budget)
    unfold cost at l ⊢
    simp [bits,encode] at l ⊢
    omega
