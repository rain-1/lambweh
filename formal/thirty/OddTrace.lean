import OddMachine
import Return

/-! Follow the original list of operands, both inside L and at final readout. -/
namespace Thirty.Odd
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
variable {u i j a b k x : Nat} {t : T}

def path (i : Nat) : Nat → Nat
 | 0 => i
 | k+1 => D (path i k) (k+1)

theorem pathBound (h : i ≤ u) (hk : k ≤ u) : path i k ≤ u := by
  induction k with
  | zero => exact h
  | succ k ih =>
    rw [path]
    have s := ih (by omega)
    simp only [D,E,decide_eq_true_eq]
    repeat' first | omega | split

def traceTag (k : Nat) : Nat :=
  if k=1 then 0 else if k=2 then 2 else if k=3 then 1 else if k%2=0 then 0 else k

theorem traceStep (k : Nat) (hk : 0 < k) : D (traceTag k) (k+1) = traceTag (k+1) := by
  by_cases h : k ≥ 6
  · have v : traceTag k = if k%2=0 then 0 else k := by
      unfold traceTag; repeat' first | omega | split
    rw [v]
    by_cases e : k%2=0
    · rw [ite_eq_left e, show traceTag (k+1)=k+1 by unfold traceTag; repeat' first | omega | split]
      rfl
    rw [ite_eq_right e,large k _ (by omega)]
    unfold traceTag
    repeat' first | omega | split
  have casesk : k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 := by omega
  rcases casesk with rfl|rfl|rfl|rfl|rfl <;> decide

theorem bottom (hu : 7 ≤ u) (eu : u%2=1) : path u (u-1) = 0 := by
  have g (k : Nat) (hk : 1 ≤ k) : path u k = traceTag k := by
    induction hk with
    | refl => change D u 1 = 0; rw [large _ _ hu,ite_eq_left eu]
    | @step k hk ih => rw [path,ih,traceStep k hk]
  rw [g _ (by omega)]
  unfold traceTag
  repeat' first | omega | split

theorem feed (cap : Cap u u) (hi : i ≤ u) (hk : k ≤ u) (pos : 0 < k)
    (hx : 9 ≤ x) (ux : u ≤ x) (ax : a ≤ x) (p : Rep u i a t)
    (mode : (a=1 ∧ d i 1 = D i 1) ∨ (3 ≤ a ∧ a%2=1)) :
    Out u (path i k) (chain u t k) (cost u x (8*k)) := by
  induction pos with
  | refl =>
    have h : 0 < a := by omega
    have o := cap hi hk h (by decide) (base u 1) hx ux ux ax (by omega)
    have tag : it (d i) 1 a = D i 1 := by
      rcases mode with ⟨rfl,e⟩|⟨l,e⟩
      · exact e
      · exact power i 1 a l e
    unfold Run at o
    rw [tag] at o
    exact o.pre (p.act _)
  | @step k _ ih =>
    obtain ⟨c,l,e,s,r⟩ := ih (by omega)
    have up := larger hx u (8*k)
    have o := cap (pathBound hi (by omega : k ≤ u)) hk (by omega : 0 < c)
      (by decide) (base u (k+1)) (by omega) (by omega) (by omega) s (by omega)
    unfold Run at o
    rw [power _ _ _ l e] at o
    rw [path, Nat.mul_succ, plus]
    exact o.pre (r.act _)

/-- X_i B always starts its list with X_u, even when i differs from u. -/
theorem onB (cap : Cap u u) (hi : i ≤ u) (ip : 0 < i)
    (hx : 9 ≤ x) (ux : u ≤ x) (eq : d u 1 = D u 1) :
    ∃ c, c%2=1 ∧ c ≤ cost u x (8*(i-1)) ∧ Rep u (path u (i-1)) c (X u i ⬝ B) := by
  have h := expand u (i-1) B
  rw [Nat.sub_add_cancel ip] at h
  by_cases q : i-1 = 0
  · rw [q] at h ⊢
    exact ⟨1,rfl,by simpa [cost,it] using (show 1 ≤ x by omega),(base u u).pre h⟩
  obtain ⟨c,_,e,s,r⟩ := feed cap (Nat.le_refl u) (by omega : i-1 ≤ u) (by omega)
    hx ux (by omega) (base u u) (.inl ⟨rfl,eq⟩)
  exact ⟨c,e,s,r.pre h⟩

def toll (u : Nat) := 8*u+16

theorem call (cap : Cap u u) (hi : i ≤ u) (ip : 0 < i)
    (hx : 9 ≤ x) (ux : u ≤ x) (eq : d u 1 = D u 1)
    (eb : b%2=1) (bx : b ≤ x) (p : Rep u i b t)
    (tag : it (d i) (path u (i-1)) (b-1) = j) (hj : j ≤ u) (isBig : i ≥ 2 ∨ b ≥ 3) :
    Out u (D j i) (L ⬝ t) (cost u x (toll u)) := by
  obtain ⟨c,ec,s,r⟩ := onB cap hi ip hx ux eq
  have g := larger hx u (8*(i-1))
  have red : Red (t ⬝ B) (iter (X u i) (b-1) (X u i ⬝ B)) := by
    have e := iter_add (X u i) (b-1) 1 B
    rw [Nat.sub_add_cancel (by omega : 1 ≤ b)] at e
    rw [← show iter (X u i) b B = iter (X u i) (b-1) (X u i ⬝ B) from e]
    exact p.act B
  have o : Out u j (t ⬝ B) (cost u x (8*(i-1)+8)) := by
    rw [plus]
    by_cases h : b = 1
    · subst b
      change path u (i-1) = j at tag
      subst j
      have l : 0 < i-1 := by omega
      have f := expand u (i-1) B
      rw [Nat.sub_add_cancel ip] at f
      have ans := feed cap (Nat.le_refl u) (by omega : i-1 ≤ u) l hx ux (by omega)
        (base u u) (.inl ⟨rfl,eq⟩)
      exact ((ans.pre f).pre red).weaken (larger (by omega) u 8)
    have w := cap hi (pathBound (Nat.le_refl u) (by omega : i-1 ≤ u)) (by omega : 0 < b-1)
      ec r (by omega) (by omega) (by omega) (by omega) s
    unfold Run at w
    rw [tag] at w
    exact w.pre red
  obtain ⟨a,l,e,v,q⟩ := o
  have up := larger hx u (8*(i-1)+8)
  have w := cap hj hi (by omega : 0 < a) eb p (by omega) (by omega) (by omega) v (by omega)
  unfold Run at w
  rw [power _ _ _ l e,← plus] at w
  exact (w.pre ((Lstep _).trans (q.act _))).weaken (spend hx (by unfold toll; omega))
