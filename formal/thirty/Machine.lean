import Core
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app
def B := lam (lam (var 1 ⬝ var 0 ⬝ var 1))
def L := B ⬝ B
def P := lam (var 0 ⬝ (var 0 ⬝ var 0)) ⬝ B
theorem literal : Closed P ∧ bits P = 30 ∧ encode P =
    "010001100110100000010111010110".toList.map (· == '1') := by
  constructor
  · simp [Closed,P,B,Scoped]
  · decide
def X (u i : Nat) := iter B i (C u)
@[simp] theorem shX (u i k d : Nat) : shift k d (X u i) = X u i := by
  simp [X,B,shift,show 1 < d+1+1 by omega]
@[simp] theorem suX (u i d : Nat) (x : T) : sub x d (X u i) = X u i := by
  simp [X,B,sub,show 1 < d+1+1 by omega]
theorem Bact (t x : T) : Red (B ⬝ t ⬝ x) (t ⬝ x ⬝ t) := by
  have h := Red.beta (lam (var 1 ⬝ var 0 ⬝ var 1)) t
  simp [sub] at h
  exact (h.left _).trans (by simpa [sub] using Red.beta (shift 1 0 t ⬝ var 0 ⬝ shift 1 0 t) x)
theorem next (u i : Nat) (x : T) :
    Red (X u (i+1) ⬝ x) (X u i ⬝ x ⬝ X u i) := Bact _ _
theorem Lstep (x : T) : Red (L ⬝ x) (x ⬝ B ⬝ x) :=
  (Bact B x).trans (Bact x B)
theorem first (u : Nat) : Red (L ⬝ C u) (X u u) :=
  (Lstep _).trans (C_iter _ _ _)

def W (u i b : Nat) := lam (iter (X u i) b (var 0))
def Rep (u i b : Nat) (t : T) := (b = 1 ∧ Red t (X u i)) ∨ Red t (W u i b)
variable {u i j a b : Nat} {t v : T}
theorem base (u i : Nat) : Rep u i 1 (X u i) := .inl ⟨rfl,.refl _⟩
theorem Rep.pre (p : Rep u i b t) (h : Red v t) : Rep u i b v := by
  rcases p with ⟨e,q⟩|q
  · exact .inl ⟨e,h.trans q⟩
  · exact .inr (h.trans q)
theorem Rep.act (p : Rep u i b t) (x : T) : Red (t ⬝ x) (iter (X u i) b x) := by
  rcases p with ⟨rfl,q⟩|q
  · exact q.left _
  · exact (q.left _).trans (by simpa [sub,W] using Red.beta (iter (X u i) b (var 0)) x)
theorem Rep.mul (p : Rep u i b t) (m : Nat) : Rep u i (b*m) (C m ⬝ t) := by
  right
  rcases p with ⟨rfl,q⟩|q
  · rw [Nat.one_mul]
    apply (Red.right _ q).trans
    simpa [W] using C_one_arg m (X u i)
  · apply (Red.right _ q).trans
    have h := C_one_arg m (W u i b)
    have sh : shift 1 0 (W u i b) = W u i b := by simp [W,shift]
    rw [sh] at h
    exact h.trans (.under (iter_mul (Rep.act (u:=u) (i:=i) (b:=b)
      (t:=W u i b) (.inr (.refl _))) _ _))
theorem Rep.num (p : Rep u 0 b t) (hb : b > 0) : Red t (C (u^b)) := by
  rcases p with ⟨rfl,q⟩|q
  · rw [Nat.pow_one]; exact q
  cases b with
  | zero => omega
  | succ m =>
    apply q.trans
    apply Red.under
    have h := C_one_arg u (iter (C u) m (var 0))
    rw [shift_iter,shift_C,shift] at h
    apply h.trans
    rw [Nat.pow_succ]
    exact .under (iter_mul (iter_C_pow u m (var 1)) u (var 0))

theorem pack (u i a : Nat) : Rep u i a (C a ⬝ X u i) := by
  right
  simpa [W] using C_one_arg a (X u i)
