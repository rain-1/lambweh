import Machine
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
variable {u i b : Nat} {t v : T}
def Rigid (t : T) := Normal t ∧ Scoped 1 t ∧ ∀ x, t ≠ lam x
def Big (t : T) (n : Nat) := ∃ v, Red t v ∧ Rigid v ∧ n ≤ bits v
theorem Big.pre {n : Nat} (h : Big v n) (r : Red t v) : Big t n := by
  obtain ⟨w,p,q,b⟩ := h
  exact ⟨w,r.trans p,q,b⟩
theorem Big.app {m : Nat} (p : Big t m) (q : ∃ w, Red v w ∧ Normal w ∧ Scoped 1 w) :
    Big (t ⬝ v) (m+1) := by
  obtain ⟨x,h,⟨a,b,c⟩,s⟩ := p
  obtain ⟨y,g,e,f⟩ := q
  refine ⟨x ⬝ y,(h.left _).trans (.right _ g),⟨?_,⟨b,f⟩,by simp⟩,?_⟩
  · cases x with
    | lam x => exact False.elim (c _ rfl)
    | _ => exact ⟨a,e⟩
  · simp [bits,encode] at s ⊢; omega
theorem Big.nf {m : Nat} (p : Big t m) : ∃ w, Red t w ∧ Normal w ∧ Scoped 1 w := by
  obtain ⟨x,h,⟨a,b,_⟩,_⟩ := p
  exact ⟨x,h,a,b⟩
theorem zbig : Big (var 0) 0 :=
  ⟨_,.refl _,⟨trivial,by simp [Scoped],by simp⟩,Nat.zero_le _⟩
theorem widen (x : T) (n : Nat) (h : Scoped n x) : Scoped (n+1) x := by
  induction x generalizing n with
  | var i => simp [Scoped] at *; omega
  | lam t ih => exact ih _ h
  | app a b ha hb => exact ⟨ha _ h.1,hb _ h.2⟩
theorem raw (u i : Nat) (hu : 0 < u) :
    (∃ w, Red (X u i) w ∧ Normal w ∧ Closed w) ∧
    (∀ {x m}, Big x m → Big (X u i ⬝ x ⬝ X u i) (m+1)) := by
  induction i with
  | zero =>
    refine ⟨⟨_,.refl _,numeral_normal u,numeral_closed u⟩,?_⟩
    intro x m p
    have q : ∀ k, Big (iter x (k+1) (C u)) (m+1) := by
      intro k
      induction k with
      | zero => exact p.app ⟨_,.refl _,numeral_normal u,widen _ 0 (numeral_closed u)⟩
      | succ k ih => exact p.app ih.nf
    apply Big.pre _ (C_iter u x (C u))
    exact (show u-1+1=u by omega) ▸ q (u-1)
  | succ i ih =>
    obtain ⟨_,act⟩ := ih
    obtain ⟨w,h,⟨a,b,_⟩,_⟩ := act zbig
    have r : Red (X u (i+1)) (lam w) := by
      have g := Red.beta (lam (var 1 ⬝ var 0 ⬝ var 1)) (X u i)
      simp [sub] at g
      exact g.trans (.under h)
    refine ⟨⟨_,r,a,b⟩,?_⟩
    intro x m p
    obtain ⟨y,e,f,g⟩ := ((act p).pre (next u i x)).app ⟨_,r,a,widen _ 0 b⟩
    exact ⟨y,e,f,by omega⟩

theorem readout (hu : 0 < u) (hi : 0 < i) (p : Rep u i b t) :
    ∃ w, Red t (lam w) ∧ Rigid w ∧ b ≤ bits (lam w) := by
  cases i with
  | zero => omega
  | succ i =>
    obtain ⟨_,act⟩ := raw u i hu
    have h : ∀ k, Big (iter (X u (i+1)) k (var 0)) k := by
      intro k
      induction k with
      | zero => exact zbig
      | succ k ih => exact (act ih).pre (next u i _)
    have r : ∃ w, Red t (lam w) ∧ Rigid w ∧ b ≤ bits w := by
      rcases p with ⟨rfl,q⟩|q
      · obtain ⟨w,l,a,b⟩ := act zbig
        have g := Red.beta (lam (var 1 ⬝ var 0 ⬝ var 1)) (X u i)
        simp [sub] at g
        exact ⟨_,q.trans (g.trans (.under l)),a,b⟩
      · obtain ⟨w,l,a,b⟩ := h b
        exact ⟨_,q.trans (.under l),a,b⟩
    obtain ⟨w,l,a,b⟩ := r
    exact ⟨_,l,a,by simp [bits,encode] at *; omega⟩
