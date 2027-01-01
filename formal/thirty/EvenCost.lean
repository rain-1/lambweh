import Bounded
import Return
import ReadBound

/-! A pair of calls and the final argument list have different bases.
Bound them at a common depth m, which need not bound the new index z. -/
namespace Thirty.Upper
open Church.Beta Church.Beta.T
open Thirty.Odd (cost larger spend plus compress powers)
local infixl:70 " ⬝ " => T.app
variable {u i j a b k x m r z : Nat} {t : T}

theorem evenPower (i j a : Nat) (ha : 2 ≤ a) (ea : a%2=0) :
    it (d i) j a = D i j := by
  have h := itag i j ((a-2)/2)
  rwa [show 2*((a-2)/2)+2 = a by omega] at h

def evenTable : Bounded.Table where
  d := d
  D := D
  valid b := 0 < b
  bit := 0
  one := by decide
  pos := fun h => h
  accept := by intros; omega
  zero := fun _ => rfl
  first := fun _ => rfl
  recur := recur
  bounded := bounded
  power := evenPower

def Out (u i : Nat) (t : T) (x : Nat) :=
  ∃ c, 2 ≤ c ∧ c%2=0 ∧ c ≤ x ∧ Rep u i c t

theorem Out.pre (o : Out u i t x) {v : T} (h : Red v t) : Out u i v x := by
  obtain ⟨c,l,e,s,p⟩ := o
  exact ⟨c,l,e,s,p.pre h⟩

theorem operate (hu : 2 ≤ u) (eu : u%2=0)
    (hi : i ≤ m) (hj : j ≤ m) (ha : 0 < a) (hb : 0 < b) (p : Rep u j b t)
    (hx : 9 ≤ x) (um : u ≤ m) (mx : m ≤ x) (ax : a ≤ x) (bx : b ≤ x) :
    Out u (it (d i) j a) (iter (X u i) a t) (cost m x 8) := by
  have law : Bounded.BaseRule evenTable u := by
    intro b _
    change (b*u)%2=0
    simp [Nat.mul_mod,eu]
  exact Bounded.capAll evenTable (by omega) law m hi hj ha hb p hx (by omega) mx ax bx

/-- Supplying the next stored operand after an even number of copies. -/
theorem supply (hu : 2 ≤ u) (eu : u%2=0) (um : u ≤ m)
    (hi : i ≤ m) (hj : j ≤ m) (hx : 9 ≤ x) (mx : m ≤ x)
    (o : Out u i t x) : Out u (D i j) (t ⬝ X u j) (cost m x 8) := by
  obtain ⟨a,l,e,s,p⟩ := o
  have ans := operate hu eu hi hj (by omega : 0 < a) (by decide)
    (base u j) hx um mx s (by omega)
  rw [evenPower _ _ a l e] at ans
  exact ans.pre (p.act _)

theorem tailSteps (hu : 2 ≤ u) (eu : u%2=0) (um : u ≤ m)
    (hx : 9 ≤ x) (mx : m ≤ x) (hr : r = 0 ∨ r = 2)
    (init : Out u (phase r 2) (chain u t 2) (cost m x (8*2)))
    (hk : k ≤ u) (lk : 2 ≤ k) :
    Out u (phase r k) (chain u t k) (cost m x (8*k)) := by
  induction lk with
  | refl => exact init
  | @step k l ih =>
    have up := larger hx m (8*k)
    have h : phase r k ≤ m := by unfold phase; repeat' first | omega | split
    rw [chain,← advance r k hr l,Nat.mul_succ,plus]
    exact supply hu eu um h (by omega) (by omega) (by omega) (ih (by omega))

theorem listCost (hx : 9 ≤ x) (hk : k ≤ x) :
    cost m x (8*k+1) ≤ cost (m+1) x 2 := by
  have l := Nat.mul_le_mul_right x (by omega : 9 ≤ 40*x)
  apply compress hx
  omega

/-- Even after the exponential readout z = u^b, a pair costs only
two calls of F_(m+4) at x. This saves the rest of the diagonal for the tail. -/
theorem pairBound (hu : 2 ≤ u) (eu : u%2=0)
    (um : u ≤ m) (hx : 9 ≤ x) (mx : m ≤ x) :
    ∃ z, Red (L ⬝ (L ⬝ C u)) (C z) ∧ z%2=0 ∧ u ≤ z ∧ z ≤ cost (m+1) x 2 := by
  have h : Out u (d u 1) (X u u ⬝ X u 1) (cost m x 8) :=
    operate hu eu um (by omega) (by decide : 0 < 1) (by decide)
      (base u 1) hx um mx (by omega) (by omega)
  have firstTag : d u 1 ≤ m := by have := bounded u 1 (by omega); omega
  have up := larger hx m 8
  have w := supply hu eu um firstTag (by omega : 2 ≤ m)
    (by omega) (by omega) h
  rw [entry hu eu,← plus] at w
  have init : Out u (phase (u%4) 2) (chain u (X u u) 2) (cost m x (8*2)) := w
  obtain ⟨b,l,_,s,p⟩ := tailSteps hu eu um hx mx (by omega) init
    (Nat.le_refl u) (by omega)
  rw [show phase (u%4) u = 0 by simp [phase]] at p
  have up' := larger hx m (8*u)
  have ub : 1*u^b ≤ cost m x (8*u+1) :=
    powers (i:=m+3) (x:=cost m x (8*u)) (by omega) (by omega) (by omega) s (by omega)
  have low : u ≤ u^b := by
    simpa using Nat.pow_le_pow_right (by omega : 0 < u) (show 1 ≤ b by omega)
  refine ⟨u^b,(pairExpand (by omega)).trans (p.num (by omega)),?_,low,?_⟩
  · cases b with
    | zero => omega
    | succ k => simp [Nat.pow_succ,Nat.mul_mod,eu]
  · rw [Nat.one_mul] at ub
    exact Nat.le_trans ub (listCost hx (by omega))

/-- The original argument list can receive a numeral much larger than m.
Only its value, not its tag, needs to be bounded by x. -/
theorem tailBound (hu : 2 ≤ u) (eu : u%2=0) (um : u ≤ m)
    (hz : 2 ≤ z) (ez : z%2=0) (zx : z ≤ x)
    (hx : 9 ≤ x) (mx : m ≤ x) :
    ∃ w, Red (chain u (C z) (u-1)) (lam w) ∧ Rigid w ∧ bits (lam w) ≤ cost (m+1) x 4 := by
  by_cases small : u = 2
  · subst u
    obtain ⟨w,r,h,b⟩ := readCap (by decide) (by decide) hz (pack 2 1 z)
      hx (by omega) (by omega) zx m
    exact ⟨w,r,h,Nat.le_trans b (spend hx (by decide))⟩
  have o := operate hu eu (by omega : 1 ≤ m) (by omega : 2 ≤ m)
    (by omega : 0 < z) (by decide) (base u 2) hx um mx zx (by omega)
  rw [evenPower _ _ z hz ez] at o
  have init : Out u (phase 2 2) (chain u (C z) 2) (cost m x (8*2)) := by
    obtain ⟨a,l,e,s,r⟩ := o
    exact ⟨a,l,e,Nat.le_trans s (spend hx (by decide)),
      r.pre (C_iter z (X u 1) (X u 2))⟩
  obtain ⟨b,l,_,s,p⟩ := tailSteps hu eu um hx mx (by decide) init
    (by omega : u-1 ≤ u) (by omega)
  have hi : 0 < phase 2 (u-1) := by unfold phase; repeat' first | omega | split
  have him : phase 2 (u-1) ≤ m := by unfold phase; repeat' first | omega | split
  have up := larger hx (m+1) 2
  have bx := Nat.le_trans (Nat.le_trans s (spend hx (Nat.le_succ _)))
    (listCost hx (by omega))
  rw [show 4=2+2 by decide,plus]
  exact readCap (by omega) hi l p (by omega) (by omega) (by omega) bx m
