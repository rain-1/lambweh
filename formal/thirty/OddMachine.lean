import OddTags
import Bounded

/-! A bounded evaluation theorem for powers of the stored operators.
    Counts on the right are odd. The operator count may have either parity. -/
namespace Thirty.Odd
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app

variable {u m i j a b x y k : Nat} {t v : T}

def Out (u i : Nat) (t : T) (x : Nat) : Prop :=
  ∃ c, 3 ≤ c ∧ c%2 = 1 ∧ c ≤ x ∧ Rep u i c t

theorem Out.weaken (o : Out u i t x) (h : x ≤ y) : Out u i t y := by
  obtain ⟨c,l,e,s,r⟩ := o
  exact ⟨c,l,e,Nat.le_trans s h,r⟩

theorem Out.pre (o : Out u i t x) (h : Red v t) : Out u i v x := by
  obtain ⟨c,l,e,s,r⟩ := o
  exact ⟨c,l,e,s,r.pre h⟩

def Run (u i j a : Nat) (t : T) (y : Nat) :=
  Out u (it (d i) j a) (iter (X u i) a t) y

def Cap (u m : Nat) := ∀ {i j a b x : Nat} {t : T},
  i ≤ m → j ≤ m → 0 < a → b%2=1 → Rep u j b t →
  9 ≤ x → u ≤ x → m ≤ x → a ≤ x → b ≤ x →
  Run u i j a t (cost m x 8)

def oddTable : Bounded.Table where
  d := d
  D := D
  valid b := b%2=1
  bit := 1
  one := rfl
  pos := by intro b h; omega
  accept := fun _ h => h
  zero := fun _ => rfl
  first := fun _ => rfl
  recur := recur
  bounded := bounded
  power := fun i j a l e => power i j a (by omega) e

theorem capAll (hu : 3 ≤ u) (eu : u%2=1) (m : Nat) : Cap u m := by
  have law : Bounded.BaseRule oddTable u := by
    intro b hb
    change b%2=1 at hb
    change (b*u)%2=1
    rw [Nat.mul_mod,hb,eu]
  intro i j a b x t hi hj ha eb p hx ux mx ax bx
  obtain ⟨c,l,e,s,r⟩ := Bounded.capAll oddTable (by omega) law m hi hj ha eb p hx ux mx ax bx
  change c%2=1 at e
  exact ⟨c,by omega,e,s,r⟩
