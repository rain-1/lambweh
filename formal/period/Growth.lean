import Action

/-!
Two nested iterations in every four indices of the period-four table.

The proof tracks lower bounds on the length parameter of a value. Once a
large numeral appears, the remaining computation need only preserve the
bound. No long orbit is evaluated here.
-/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

/-- The hierarchy from note 264b. -/
def G : Nat → Nat → Nat
  | 0, t => t * t
  | i+1, t => iter (G i) t 2

namespace Growth

theorem G_succ (i t : Nat) : G (i+1) t = iter (G i) t 2 := rfl

theorem iter_grows {u : Nat → Nat} (h : ∀ t, 2 ≤ t → t < u t)
    (n : Nat) : 2 + n ≤ iter u n 2 := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [iter_succ]
    exact Nat.le_trans (Nat.succ_le_succ ih) (h _ (by omega))

theorem G_grows (i t : Nat) (ht : 2 ≤ t) : t < G i t := by
  induction i generalizing t with
  | zero =>
    change t < t * t
    have := Nat.mul_le_mul_right t ht
    omega
  | succ i ih =>
    rw [G_succ]
    have := iter_grows ih t
    omega

theorem G_mono (i : Nat) {s t : Nat} (hst : s ≤ t) : G i s ≤ G i t := by
  cases i with
  | zero => exact Nat.mul_le_mul hst hst
  | succ i =>
    rw [G_succ, G_succ]
    induction hst with
    | refl => exact Nat.le_refl _
    | @step t _ ih =>
      rw [iter_succ]
      have := iter_grows (G_grows i) t
      exact Nat.le_trans ih (Nat.le_of_lt (G_grows i _ (by omega)))

private abbrev A (i : Nat) := x (4*i + 1)
private abbrev B (i : Nat) := x (4*i + 2)
private abbrev K (i : Nat) := x (4*i + 3)
private abbrev L (i : Nat) := x (4*i + 4)

private def Num (u : Term) (b : Nat) := ∃ n, Good 0 n ∧ b ≤ n ∧ Conv u (C n)
private def Blk (u v : Term) (b : Nat) := ∃ n, Big n ∧ b ≤ n ∧ Conv u (block v n)

private theorem num_move {u v : Term} {b c : Nat} (uv : Conv u v)
    (h : Num v c) (hle : b ≤ c) : Num u b := by
  obtain ⟨n, hn, hcn, hv⟩ := h
  exact ⟨n, hn, Nat.le_trans hle hcn, uv.trans hv⟩

private theorem A_num (i t : Nat) (ht : Good 0 t) :
    ∃ n, Big n ∧ t*t ≤ n ∧ 2*t ≤ n ∧ Conv (A i ◇ C t) (C n) := by
  have ha := action (4*i+1) 0 t (by omega) ht
  rw [show T (4*i+1) 0 = 0 by unfold T; grind] at ha
  exact ha

private theorem A_self (i : Nat) : Num (A i ◇ A i) 2 := by
  have ha := Vatom (4*i+1) (by omega)
  obtain ⟨n, hn, _, _, h⟩ := action (4*i+1) (4*i+1) 1 (by omega) (by simp [Good])
  rw [show T (4*i+1) (4*i+1) = 0 by unfold T; grind] at h
  exact ⟨n, hn.good 0, by have := hn.1; omega, (ha.right _).trans h⟩

private theorem B_num (i t : Nat) (ht : Good 0 t) :
    Blk (B i ◇ C t) (A i) (2*t) := by
  obtain ⟨n, hn, _, hl, hconv⟩ := action (4*i+2) 0 t (by omega) ht
  rw [show T (4*i+2) 0 = 4*i+1 by unfold T; grind] at hconv
  exact ⟨n, hn, hl, hconv⟩

private def Raises (op : Term) (calls level : Nat) :=
  ∀ t, Good 0 t → Num (nest op calls (C t)) (G level t)

/-- Repeating an established numerical lower bound on even inputs. -/
private theorem raises_iter {op : Term} {c l : Nat} (h : Raises op c l)
    {u : Term} (hu : Num u 2) (k : Nat) : Num (nest op (c*k) u) (G (l+1) k) := by
  rw [G_succ]
  induction k with
  | zero =>
    rw [Nat.mul_zero]
    exact hu
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm (c*k), nest_add, iter_succ]
    obtain ⟨v,hv,hl,hconv⟩ := ih
    exact num_move (liftNest _ _ hconv) (h v hv) (G_mono l hl)

private theorem num_D : Num D 2 :=
  ⟨2, by unfold Good; decide, Nat.le_refl _, Conv.refl _⟩

/-- Two B calls on an even numeral suffice for the first new level.
The first returns a block of A. The second runs that block many times,
with a numeral available after the very first A call. -/
private theorem B_pair (i l : Nat) (h : Raises (A i) 1 l) :
    Raises (B i) 2 (l+1) := by
  intro t ht
  obtain ⟨b, _, hlen, hb⟩ := B_num i t ht
  obtain ⟨m, hm, _, _, hD⟩ := A_num i 2 (by unfold Good; decide)
  have he : Conv (nest (B i) 2 (C t)) (nest (A i) (b*m) (A i)) :=
    (hb.right (B i)).trans ((unfoldX (4*i+1) (block (A i) b)).trans
      (((hD.left _).left _).trans (Conv.ofRed ((church_apply m _ _).trans
        (nest_mul (church_apply b (A i)) m (A i))))))
  have hbm : t+1 ≤ b*m := by
    have := Nat.le_mul_of_pos_right b (show 0 < m by have := hm.1; omega)
    have := goodPos ht
    omega
  have hstep := raises_iter h (A_self i) (b*m-1)
  rw [Nat.one_mul] at hstep
  rw [show b*m = (b*m-1) + 1 by omega, nest_add] at he
  exact num_move he hstep (G_mono _ (by omega))

/-- The base A calls a B-block four times. Repeated pairs then yield
the second new level. -/
private theorem first_A (i l : Nat) (h : Raises (B i) 2 l) (b : Nat) :
    Num (A 0 ◇ block (B i) b) (G (l+1) b) := by
  have he : Conv (A 0 ◇ block (B i) b) (nest (B i) (b*4) D) :=
    (unfoldX 0 _).trans (((Conv.ofRed (church_pow 2 2 (by decide) (by decide))).left _ |>.left _).trans
    (Conv.ofRed ((church_apply 4 _ _).trans (nest_mul (church_apply b (B i)) 4 D))))
  rw [show b*4 = 2*(2*b) by omega] at he
  exact num_move he (raises_iter h num_D (2*b)) (G_mono _ (by omega))

private theorem A_more (i : Nat) {y : Term} {l : Nat}
    (h : Num (A i ◇ y) l) (n : Nat) (hn : 0 < n) :
    Num (nest (A i) n y) l := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · subst n
      exact h
    obtain ⟨t,ht,hl,hy⟩ := ih (by omega)
    obtain ⟨a,ha,_,hle,hs⟩ := A_num i t ht
    exact ⟨a,ha.good 0,by omega,(hy.right _).trans hs⟩

/-- K is the third row of the group of four (called Cᵢ in the paper).
Its very first A call suffices for the block length bound. -/
private theorem K_first (i : Nat) {y : Term} {l : Nat}
    (h : Num (A i ◇ y) l) : Blk (K i ◇ y) (B i) l := by
  obtain ⟨r, hr, _, hD⟩ := B_num i 2 (by unfold Good; decide)
  have hpos := hr.1
  obtain ⟨a, ha, hl, hprev⟩ := A_more i h (r-1) (by omega)
  obtain ⟨t, ht, _, hlen, hs⟩ := A_num i a ha
  have hy : Conv (nest (A i) r y) (C t) := by
    rw [show r = (r-1)+1 by omega]
    exact (hprev.right _).trans hs
  have he : Conv (K i ◇ y) (block (B i) t) :=
    (unfoldX (4*i+2) _).trans (((hD.left _).left _).trans
      (((Conv.ofRed (church_apply r _ _)).left _).trans (hy.left _)))
  exact ⟨t, ht, by omega, he⟩

private theorem K_more (i : Nat) {y : Term} {l : Nat}
    (h : Num (A i ◇ y) l) (n : Nat) (hn : 0 < n) :
    Blk (nest (K i) n y) (B i) l := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n = 0
    · subst n
      exact K_first i h
    obtain ⟨t,ht,hl,hy⟩ := ih (by omega)
    obtain ⟨a,ha,_,hle,hs⟩ := action (4*i+3) (4*i+2) t (by omega) (ht.good _)
    rw [show T (4*i+3) (4*i+2) = 4*i+2 by unfold T; grind] at hs
    exact ⟨a,ha,by omega,(hy.right _).trans hs⟩

private theorem nextA_eq (i : Nat) (y : Term) :
    ∃ s, Big s ∧ Conv (A (i+1) ◇ y) (nest (K i) s y ◇ L i) := by
  obtain ⟨s,hs,_,_,hD⟩ := action (4*i+4) 0 2 (by omega) (by unfold Good; decide)
  rw [show T (4*i+4) 0 = 4*i+3 by unfold T; grind] at hD
  unfold A
  rw [show 4*(i+1)+1 = (4*i+4)+1 by omega]
  exact ⟨s, hs, (unfoldX (4*i+4) _).trans (((hD.left _).left _).trans
    ((Conv.ofRed (church_apply s (K i) y)).left _))⟩

private theorem append_L (i : Nat) {y : Term} {l : Nat}
    (h : Blk y (B i) l) : Num (y ◇ L i) l := by
  obtain ⟨b,hb,hl,hy⟩ := h
  obtain ⟨n,hn,_,hle,horbit⟩ := orbitAct (4*i+2) (4*i+4) 1 b (by omega) (by simp [Good]) hb
  rw [show O (4*i+2) (4*i+4) = 0 by unfold O; grind] at horbit
  have hp := Nat.lt_two_pow_self (n := b)
  rw [Nat.mul_one] at hle
  exact ⟨n,hn.good 0,by omega,(hy.left _).trans ((Conv.ofRed (church_apply b (B i) _)).trans
    ((liftNest _ _ (Vatom (4*i+4) (by omega))).trans horbit))⟩

-- Pull a bound on the same argument all the way up the A rows.
private theorem A_lower (i : Nat) {y : Term} {l : Nat}
    (h : Num (A 0 ◇ y) l) : Num (A i ◇ y) l := by
  induction i with
  | zero => exact h
  | succ i ih =>
    obtain ⟨s,hs,he⟩ := nextA_eq i y
    exact num_move he (append_L i (K_more i ih s (by have := hs.1; omega))) (Nat.le_refl l)

private theorem nextA (i l : Nat) (h : Raises (A i) 1 l) :
    Raises (A (i+1)) 1 (l+1+1) := by
  intro t ht
  obtain ⟨s,hs,he⟩ := nextA_eq i (C t)
  obtain ⟨n,hn,_,hlen,hnum⟩ := A_num i t ht
  obtain ⟨b,_,hbt,hK⟩ := K_first i (y := C t) (l := t) ⟨n,hn.good 0,by omega,hnum⟩
  have large := A_lower i (first_A i (l+1) (B_pair i l h) b)
  have tail := K_more i large (s-1) (by have := hs.1; omega)
  have hs' : s = (s-1) + 1 := by have := hs.1; omega
  rw [hs', nest_add] at he
  exact num_move (he.trans ((liftNest _ _ hK).left _)) (append_L i tail) (G_mono _ hbt)

theorem height (i : Nat) : Raises (A i) 1 (2*i) := by
  induction i with
  | zero =>
    intro t ht
    obtain ⟨n,hn,hlen,_,hnum⟩ := A_num 0 t ht
    exact ⟨n,hn.good 0,hlen,hnum⟩
  | succ i ih =>
    rw [Nat.mul_succ]
    exact nextA i (2*i) ih

end Growth

/-- Each four rows buy two hierarchy levels on every positive even input. -/
theorem growth (i t : Nat) (ht : Good 0 t) :
    ∃ n, Good 0 n ∧ G (2*i) t ≤ n ∧ Conv (x (4*i+1) ◇ C t) (C n) :=
  Growth.height i t ht

#print axioms growth

end Period
