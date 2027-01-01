import Growth
import Read
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
variable {u i j a b : Nat} {t v : T}
def chain (u : Nat) (t : T) : Nat → T
 | 0 => t
 | k+1 => chain u t k ⬝ X u (k+1)
theorem inside (h : Red t v) (u k : Nat) : Red (chain u t k) (chain u v k) := by
  induction k with
  | zero => exact h
  | succ k ih => exact ih.left _
theorem expand (u k : Nat) (x : T) : Red (X u (k+1) ⬝ x) (chain u (iter x u (C u)) k) := by
  induction k with
  | zero => exact (next u 0 x).trans (C_iter u x (C u))
  | succ k ih => exact (next u _ x).trans (ih.left _)
theorem launch (n : Nat) (hn : 0 < n) :
    Red (P ⬝ C n) (chain n (iter L n (C n)) (n-1)) := by
  have p : Red P (B ⬝ L) := Red.beta _ _
  apply ((p.left _).trans ((Bact _ _).trans ((first n).left L))).trans
  have h := expand n (n-1) L
  rwa [Nat.sub_add_cancel hn] at h

def phase (m k : Nat) : Nat :=
  if k%4=m then 0 else if (k+1)%4=m then 1 else if (k+2)%4=m then 2 else k
theorem advance (m k : Nat) (hm : m=0 ∨ m=2) (hk : k ≥ 2) :
    D (phase m k) (k+1) = phase m (k+1) := by
  generalize he : phase m k = z
  simp only [phase,D,E,decide_eq_true_eq] at he ⊢
  repeat' first | omega | split at he | split

def Track (u m l : Nat) (t : T) (k : Nat) :=
  ∃ a, a ≥ l ∧ a ≥ 2 ∧ a%2=0 ∧ Rep u (phase m k) a (chain u t k)
theorem track (hu : 2 ≤ u) (ev : u%2=0) (m l : Nat) (hm : m=0 ∨ m=2)
    (h : Track u m l t 2) (k : Nat) (hk : 2 ≤ k) : Track u m l t k := by
  induction hk with
  | refl => exact h
  | @step k hk ih =>
    obtain ⟨a,p,q,e,v⟩ := ih
    obtain ⟨c,f,g,_,w,_⟩ := many (i:=phase m k) (a:=a) hu
      (fun j _ => works hu ev _ j) (base u (k+1)) (by decide) q e
    rw [advance m k hm hk] at w
    exact ⟨c,by omega,by omega,f,w.pre (v.act _)⟩

theorem pairExpand (hu : 1 ≤ u) :
    Red (L ⬝ (L ⬝ C u)) (chain u (X u u) u) := by
  have h := expand u (u-1) B
  rw [Nat.sub_add_cancel (by omega : 1 ≤ u)] at h
  have start : Red (L ⬝ (L ⬝ C u)) (chain u (X u u) u) := by
    apply ((Red.right _ (first u)).trans (Lstep _)).trans
    have r := h.left (X u u)
    change Red _ (chain u (X u u) (u-1) ⬝ X u u) at r
    conv => rhs; arg 3; rw [← Nat.sub_add_cancel (by omega : 1 ≤ u)]
    rw [chain,Nat.sub_add_cancel (by omega : 1 ≤ u)]
    exact r
  exact start

theorem entry (hu : 2 ≤ u) (ev : u%2=0) :
    D (d u 1) 2 = phase (u%4) 2 := by
  generalize he : d u 1 = z
  simp [phase,d,D,E] at he ⊢
  repeat' first | omega | split at he | split

theorem twice (hu : 2 ≤ u) (ev : u%2=0) :
    ∃ z, Red (L ⬝ (L ⬝ C u)) (C z) ∧ z%2 = 0 ∧ 24*u+6 ≤ z ∧
      ∀ x, 5*x+1 ≤ u → 6*A x+6 ≤ z := by
  have start := pairExpand (u:=u) (by omega)
  have hu' : 2 ≤ u := by omega
  obtain ⟨a,g,p⟩ := works hu' ev u 1 (by decide) (base u 1)
  have f := g.extra (by omega)
  obtain ⟨c,e,s,_,w,_⟩ := many (i:=d u 1) (a:=a) hu' (fun j _ => works hu' ev _ j)
    (base u 2) (by decide) (by omega) g.even
  have eq := entry hu ev
  rw [eq] at w
  have init : Track u (u%4) (2*a) (X u u) 2 := ⟨c,by omega,by omega,e,w.pre (p.act _)⟩
  obtain ⟨b,hb,hb',_,r⟩ := track hu' ev _ _ (by omega) init u hu'
  rw [show phase (u%4) u = 0 by simp [phase]] at r
  have pow (k : Nat) (hk : k ≥ 8) : 6*k+6 ≤ u^k := by
    induction hk with
    | refl =>
      have g8 := Nat.pow_le_pow_left hu 8
      change 256 ≤ u^8 at g8
      omega
    | @step k hk ih =>
      rw [Nat.pow_succ]
      have := Nat.mul_le_mul ih hu
      omega
  have low := pow b (by omega)
  refine ⟨u^b,start.trans (r.num (by omega)),?_,by omega,?_⟩
  · cases b with
    | zero => omega
    | succ b => simp [Nat.pow_succ,Nat.mul_mod,ev]
  · intro x hx
    have l : A x ≤ a := g.row_le (by decide) x x hx (by omega)
    omega
