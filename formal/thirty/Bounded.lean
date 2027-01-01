import Rates

/-!
Shared size proof for the even and odd transition tables. A positive
operator count is arbitrary. The right count must satisfy the table's
admissibility test, which is trivial on positive counts at even bases.
-/
namespace Thirty.Bounded
open Church.Beta Church.Beta.T
open Thirty.Odd
local infixl:70 " ⬝ " => T.app

structure Table where
  d : Nat → Nat → Nat
  D : Nat → Nat → Nat
  valid : Nat → Prop
  bit : Nat
  one : valid 1
  pos : ∀ {b}, valid b → 0 < b
  accept : ∀ {b}, 2 ≤ b → b%2=bit → valid b
  zero : ∀ j, d 0 j = j
  first : ∀ j, d 1 j = D j 0
  recur : ∀ i j, 1 ≤ i → d (i+1) j = D (d i j) i
  bounded : ∀ i j, 0 < i → d i j < max i j
  power : ∀ i j a, 2 ≤ a → a%2=bit → it (d i) j a = D i j

variable {u m i j a b x y k : Nat} {t v : T}
variable {σ : Table}

theorem Table.remains (σ : Table) (i j a : Nat) (hi : 0 < i) (ha : 0 < a) :
    it (σ.d i) j a < max i j := by
  induction ha with
  | refl => exact σ.bounded i j hi
  | @step a _ ih =>
    rw [it]
    have := σ.bounded i (it (σ.d i) j a) hi
    omega

def BaseRule (σ : Table) (u : Nat) :=
  ∀ {b}, σ.valid b → (b*u)%2 = σ.bit

def Out (σ : Table) (u i : Nat) (t : T) (x : Nat) : Prop :=
  ∃ c, 2 ≤ c ∧ c%2 = σ.bit ∧ c ≤ x ∧ Rep u i c t

theorem Out.weaken (o : Out σ u i t x) (h : x ≤ y) : Out σ u i t y := by
  obtain ⟨c,l,e,s,r⟩ := o
  exact ⟨c,l,e,Nat.le_trans s h,r⟩

theorem Out.pre (o : Out σ u i t x) (h : Red v t) : Out σ u i v x := by
  obtain ⟨c,l,e,s,r⟩ := o
  exact ⟨c,l,e,s,r.pre h⟩

def Run (σ : Table) (u i j a : Nat) (t : T) (y : Nat) :=
  Out σ u (it (σ.d i) j a) (iter (X u i) a t) y

def Cap (σ : Table) (u m : Nat) := ∀ {i j a b x : Nat} {t : T},
  i ≤ m → j ≤ m → 0 < a → σ.valid b → Rep u j b t →
  9 ≤ x → u ≤ x → m ≤ x → a ≤ x → b ≤ x →
  Run σ u i j a t (cost m x 8)

theorem zeroRun (hu : 2 ≤ u) (eu : BaseRule σ u) (ha : 0 < a) (eb : σ.valid b)
    (p : Rep u j b t) (hx : 9 ≤ x) (ux : u ≤ x) (ax : a ≤ x) (bx : b ≤ x) :
    Run σ u 0 j a t (cost m x 8) := by
  have hb := σ.pos eb
  have aux (n : Nat) : σ.valid (b*u^n) ∧ (0 < n → (b*u^n)%2 = σ.bit) ∧ Rep u j (b*u^n) (iter (X u 0) n t) ∧
      it (σ.d 0) j n = j := by
    induction n with
    | zero => simp [it,iter,eb,p]
    | succ n ih =>
      rw [it,ih.2.2.2,Nat.pow_succ,← Nat.mul_assoc]
      have h := eu ih.1
      have l := Nat.mul_le_mul_right u (σ.pos ih.1)
      exact ⟨σ.accept (by omega) h,fun _ => h,ih.2.2.1.mul u,σ.zero j⟩
  obtain ⟨_,e,r,h⟩ := aux a
  unfold Run
  rw [h]
  have low : 2 ≤ b*u^a := by
    have g : u ≤ u^a := by
      simpa using Nat.pow_le_pow_right (by omega : 0 < u) (show 1 ≤ a from ha)
    have := Nat.mul_le_mul (by omega : 1 ≤ b) g
    omega
  have high : b*u^a ≤ cost m x 1 := powers (i:=m+3) (by omega) hx ux ax bx
  exact ⟨_,low,e ha,Nat.le_trans high (spend hx (by decide)),r⟩

/-- After evaluating the first loop, k more operands take k lower-level operations. -/
theorem appendOps (cap : Cap σ u m) (hj : j ≤ m+1) (hk : k ≤ m)
    (hx : 9 ≤ x) (ux : u ≤ x) (mx : m ≤ x)
    (init : Out σ u (σ.D j 0) (X u 1 ⬝ t) x) :
    Out σ u (σ.d (k+1) j) (X u (k+1) ⬝ t) (cost m x (8*k)) := by
  induction k with
  | zero => rw [σ.first]; exact init
  | succ k ih =>
    obtain ⟨c,l,e,s,r⟩ := ih (by omega)
    have lt := σ.bounded (k+1) j (by omega)
    have up := larger hx m (8*k)
    have o := cap (i:=σ.d (k+1) j) (a:=c) (x:=cost m x (8*k))
      (by omega) (by omega) (by omega) σ.one (base u (k+1))
      (by omega) (by omega) (by omega) s (by omega)
    unfold Run at o
    rw [σ.power _ _ _ l e] at o
    rw [σ.recur (k+1) j (by omega),Nat.mul_succ,plus]
    exact o.pre ((next u _ t).trans (r.act _))

theorem start (p : Rep u j b t) :
    Red (X u 1 ⬝ t) (iter (X u j) (b*u) (X u 0)) :=
  (next u 0 t).trans ((C_iter u t (C u)).trans (iter_mul p.act u (C u)))

theorem lowerOne (cap : Cap σ u m) (hu : 2 ≤ u) (eu : BaseRule σ u)
    (hi : i ≤ m+1) (ip : 0 < i) (hj : j ≤ m) (eb : σ.valid b) (p : Rep u j b t)
    (hx : 9 ≤ x) (ux : u ≤ x) (mx : m+1 ≤ x) (bx : b ≤ x) :
    Out σ u (σ.d i j) (X u i ⬝ t) (cost m x (1+8*i)) := by
  cases i with
  | zero => omega
  | succ k =>
    have hb := σ.pos eb
    have ub := Nat.mul_le_mul_right u (show 1 ≤ b by omega)
    have ax : b*u ≤ cost m x 1 := product (i:=m+3) (by omega) hx bx ux
    have up := larger hx m 1
    have o := cap hj (by omega) (by omega) σ.one (base u 0)
      (by omega) (by omega) (by omega) ax (by omega)
    unfold Run at o
    rw [σ.power _ _ _ (by omega) (eu eb)] at o
    rw [← plus] at o
    have g := larger hx m (1+8)
    have w := appendOps (k:=k) cap (by omega) (by omega) (by omega) (by omega)
      (by omega) (o.pre (start p))
    rwa [← plus, show 1+8+8*k = 1+8*(k+1) by omega] at w

/-- Process an arbitrary power when the right tag is below the new maximum. -/
theorem lowerRun (cap : Cap σ u m) (hu : 2 ≤ u) (eu : BaseRule σ u)
    (hi : i ≤ m+1) (ip : 0 < i) (hj : j ≤ m) (ha : 0 < a) (eb : σ.valid b)
    (p : Rep u j b t) (hx : 9 ≤ x) (ux : u ≤ x) (mx : m+1 ≤ x)
    (ax : a ≤ x) (bx : b ≤ x) : Run σ u i j a t (cost (m+1) x 2) := by
  have aux (n : Nat) (hn : 0 < n) :
      Run σ u i j n t (cost m x ((1+8*i)*n)) := by
    induction hn with
    | refl =>
      rw [Nat.mul_one]
      exact lowerOne cap hu eu hi ip hj eb p hx ux mx bx
    | @step n hn ih =>
      obtain ⟨c,lc,e,s,r⟩ := ih
      have up := larger hx m ((1+8*i)*n)
      have bound := σ.remains i j n ip hn
      rw [Nat.mul_succ,plus]
      exact lowerOne cap hu eu hi ip (by omega) (σ.accept (by omega) e) r (by omega) (by omega) (by omega) s
  exact Out.weaken (aux a ha) (compress hx (Nat.mul_le_mul (by omega) ax))

theorem splitRun (i a j : Nat) (u : Nat) (t : T) (x : Nat) :
    Run σ u i (σ.d i j) a (X u i ⬝ t) x → Run σ u i j (a+1) t x := by
  unfold Run
  rw [iter_add _ a 1,show a+1=1+a by omega,addSteps]
  exact fun h => h

theorem capAll (σ : Table) (hu : 2 ≤ u) (eu : BaseRule σ u) (m : Nat) : Cap σ u m := by
  induction m with
  | zero =>
    intro i j a b x t hi _ ha eb p hx ux _ ax bx
    rw [show i=0 by omega]
    exact zeroRun hu eu ha eb p hx ux ax bx
  | succ m cap =>
    intro i j a b x t hi hj ha eb p hx ux mx ax bx
    by_cases h : i=0
    · subst i; exact zeroRun hu eu ha eb p hx ux ax bx
    have ip : 0 < i := by omega
    by_cases hj' : j ≤ m
    · exact Out.weaken (lowerRun cap hu eu hi ip hj' ha eb p hx ux mx ax bx)
        (spend hx (by decide))
    -- The first loop can call the top operator, but starts at tag zero.
    have hb := σ.pos eb
    have ub := Nat.mul_le_mul_right u (show 1 ≤ b by omega)
    have mul : b*u ≤ cost (m+1) x 1 := product (i:=m+1+3) (by omega) hx bx ux
    have up := larger hx (m+1) 1
    have hloop := lowerRun cap hu eu hj (by omega) (by omega) (by omega)
      σ.one (base u 0) (by omega) (by omega) (by omega) mul (by omega)
    unfold Run at hloop
    rw [σ.power _ _ _ (by omega) (eu eb),← plus] at hloop
    have up3 := larger hx (m+1) (1+2)
    have firstCall : Out σ u (σ.d i j) (X u i ⬝ t) (cost (m+1) x 5) := by
      cases i with
      | zero => omega
      | succ k =>
        have w := appendOps (k:=k) cap hj (by omega) (by omega) (by omega)
          (by omega) (hloop.pre (start p))
        have bound := Nat.mul_le_mul (by omega : 8 ≤ 40 * cost (m+1) x (1+2))
          (by omega : k ≤ cost (m+1) x (1+2))
        have v := w.weaken (compress (by omega) bound)
        rw [← plus] at v
        exact v
    cases a with
    | zero => omega
    | succ a =>
      by_cases h0 : a = 0
      · subst a
        exact firstCall.weaken (spend hx (by decide))
      apply splitRun
      obtain ⟨c,lc,e,s,r⟩ := firstCall
      have lt := σ.bounded i j ip
      have up5 := larger hx (m+1) 5
      have last := lowerRun cap hu eu hi ip (by omega) (by omega : 0 < a) (σ.accept lc e) r
        (by omega) (by omega) (by omega) (by omega) s
      rw [← plus] at last
      exact Out.weaken last (spend hx (by decide))
