import Tags
import Machine
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
def it (f : Nat → Nat) (x : Nat) : Nat → Nat
 | 0 => x
 | k+1 => f (it f x k)
def row : Nat → Nat → Nat
 | 0, x => x+1
 | r+1, x => it (row r) x x
def A (x : Nat) := row x x

structure Good (u i j b c : Nat) : Prop where
  even : c%2 = 0
  big : 2*b ≤ c
  floor : u ≤ c
  extra : 0 < i → 2*u ≤ c
  -- A reset at k pays for a whole row at k+2.
  gain : ∀ k r x, 5*r+1 ≤ k → k+2 ≤ i → d k j = 0 →
    x ≤ max u b → row (r+1) x ≤ c

variable {u i j a b c : Nat} {t : T}
theorem Good.row_le (g : Good u i j b c) (hb : b > 0) (r x : Nat)
    (hi : 5*r+1 ≤ i) (hx : x ≤ max u b) : row r x ≤ c := by
  cases r with
  | zero =>
    have := g.extra (by omega)
    have := g.big
    rw [row]; omega
  | succ r =>
    obtain ⟨k,h,l,e⟩ := window i j (by omega)
    exact g.gain k r x (by omega) l e hx

def Works (u i j : Nat) := ∀ {b t}, b > 0 → Rep u j b t →
  ∃ c, Good u i j b c ∧ Rep u (d i j) c (X u i ⬝ t)

theorem itag (i j k : Nat) : (it (d i) j (2*k+2)) = D i j := by
  induction k with
  | zero => exact pair i j
  | succ k ih =>
    rw [show 2*(k+1)+2 = 2*k+2+1+1 by omega, it, it, ih, pair, stable]

theorem many (_hu : 2 ≤ u) (hw : ∀ l, l = j ∨ l < max i j → Works u i l)
    (p : Rep u j b t) (hb : b > 0) (ha : a ≥ 2) (he : a%2 = 0) :
    ∃ c, c%2 = 0 ∧ 2*a ≤ c ∧ u ≤ c ∧ Rep u (D i j) c (iter (X u i) a t) ∧
      ∀ r x, 5*r+1 ≤ i → 2*x ≤ a → row (r+1) x ≤ c := by
  have aux (n : Nat) :
      ∃ c, (0 < n → c%2 = 0 ∧ u ≤ c) ∧ 2*n ≤ c ∧ 0 < c ∧
        (it (d i) j n = j ∨ it (d i) j n < max i j) ∧ Rep u (it (d i) j n) c (iter (X u i) n t) ∧
        ∀ r x k, 5*r+1 ≤ i → x+k ≤ n → it (row r) x k ≤ c := by
    induction n with
    | zero =>
      refine ⟨b,by omega,by omega,hb,Or.inl rfl,p,?_⟩
      intro r x k _ h
      rw [show k=0 by omega, it]; omega
    | succ n ih =>
      obtain ⟨z,_,sz,hz,hj,q,g⟩ := ih
      obtain ⟨w,gw,v⟩ := hw _ hj hz q
      have s := gw.big
      refine ⟨w,fun _ => ⟨gw.even,gw.floor⟩,by omega,by omega,?_,v,?_⟩
      · rw [it]
        by_cases h : i = 0
        · simpa [h,d] using hj
        have := bounded i (it (d i) j n) (by omega)
        omega
      · intro r x k hr hk
        cases k with
        | zero => rw [it]; omega
        | succ k =>
          rw [it]
          exact gw.row_le hz _ _ hr (Nat.le_trans (g r x k hr (by omega)) (Nat.le_max_right _ _))
  obtain ⟨z,h,l,_,_,q,g⟩ := aux a
  have eq : it (d i) j a = D i j := by
    have h := itag i j ((a-2)/2)
    rwa [show 2*((a-2)/2)+2 = a by omega] at h
  rw [eq] at q
  exact ⟨z,(h (by omega)).1,l,(h (by omega)).2,q,fun r x hr hx => g r x x hr (by omega)⟩

theorem works (hu : 2 ≤ u) (ev : u%2 = 0) (i j : Nat) : Works u i j := by
  intro b t hb p
  have bu := Nat.mul_le_mul_left b hu
  have ub := Nat.mul_le_mul_right u hb
  have be : (b*u)%2 = 0 := by simp [Nat.mul_mod,ev]
  cases i with
  | zero =>
    exact ⟨b*u,⟨be,by omega,by omega,by omega,by intros; omega⟩,p.mul u⟩
  | succ i =>
    cases i with
    | zero =>
      have hw : ∀ l, l = 0 ∨ l < max j 0 → Works u j l := by
        intro l hl
        by_cases hj : j = 0
        · subst j
          exact works hu ev 0 l
        exact works hu ev j l
      obtain ⟨c,e,s,f,v,_⟩ := many (a:=b*u) hu hw (base u 0) (by decide) (by omega) be
      have h := (next u 0 t).trans ((C_iter u t (C u)).trans (iter_mul p.act u (C u)))
      exact ⟨c,⟨e,by omega,f,by omega,by intros; omega⟩,v.pre h⟩
    | succ i =>
      obtain ⟨z,g,q⟩ := works hu ev (i+1) j hb p
      have lt := bounded (i+1) j (by omega)
      have hw : ∀ l, l = i+1 ∨ l < max (d (i+1) j) (i+1) → Works u (d (i+1) j) l := by
        intro l hl
        exact works hu ev (d (i+1) j) l
      have big := g.big
      have low := g.extra (by omega)
      obtain ⟨c,e,s,f,v,gain⟩ := many (a:=z) hu hw (base u (i+1)) (by decide) (by omega) g.even
      rw [recur (i+1) j (by omega)]
      refine ⟨c,⟨e,by omega,f,by omega,?_⟩,v.pre ((next u _ t).trans (q.act _))⟩
      intro k r x hr hk he hx
      by_cases last : k = i
      · subst k
        have eq : d (i+1) j = i := by
          rw [recur i j (by omega),he]; rfl
        rw [eq] at gain
        exact gain r x hr (by omega)
      have := g.gain k r x hr (by omega) he hx
      omega
termination_by (max i j, j, i)
decreasing_by
  all_goals simp_wf
  all_goals simp only [Prod.lex_def]
  all_goals subst_vars
  all_goals try simp
  all_goals omega
