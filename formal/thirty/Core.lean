import Std

/-!
Directed β-reductions for the Church programs of reports 349 and 354.

Indices in terms are zero-based. The bit encoder uses i+1 ones followed by
a zero for index i. Reductions include congruence under λ and never use η.
-/

namespace Church.Beta

inductive T where
  | var (i : Nat)
  | lam (body : T)
  | app (f x : T)
  deriving DecidableEq, Repr

open T
local infixl:70 " ⬝ " => T.app

def shift (k d : Nat) : T → T
  | var i => if i < d then var i else var (i+k)
  | lam t => lam (shift k (d+1) t)
  | f ⬝ a => shift k d f ⬝ shift k d a

def sub (x : T) (d : Nat) : T → T
  | var i => if i < d then var i else if i = d then shift d 0 x else var (i-1)
  | lam t => lam (sub x (d+1) t)
  | f ⬝ a => sub x d f ⬝ sub x d a

def Scoped (d : Nat) : T → Prop
  | var i => i < d
  | lam t => Scoped (d+1) t
  | f ⬝ a => Scoped d f ∧ Scoped d a

def Closed := Scoped 0

def Normal : T → Prop
  | var _ => True
  | lam t => Normal t
  | (lam _) ⬝ _ => False
  | f ⬝ a => Normal f ∧ Normal a

def encode : T → List Bool
  | var i => List.replicate (i+1) true ++ [false]
  | lam t => false :: false :: encode t
  | f ⬝ a => false :: true :: (encode f ++ encode a)

def bits (t : T) : Nat := (encode t).length

inductive Red : T → T → Prop where
  | refl (a : T) : Red a a
  | beta (t x : T) : Red (lam t ⬝ x) (sub x 0 t)
  | trans {a b c} : Red a b → Red b c → Red a c
  | left {a b} : Red a b → (c : T) → Red (a ⬝ c) (b ⬝ c)
  | right {a b} (c : T) : Red a b → Red (c ⬝ a) (c ⬝ b)
  | under {a b} : Red a b → Red (lam a) (lam b)

@[simp] theorem shift_zero (d : Nat) (t : T) : shift 0 d t = t := by
  induction t generalizing d <;> simp_all [shift]

@[simp] theorem sub_shift (a : T) (k d : Nat) (t : T) :
    sub a (d+k) (shift (k+1) d t) = shift k d t := by
  induction t generalizing d with
  | var i =>
    by_cases h : i < d
    · simp [shift, sub, h, show i < d+k by omega]
    · simp [shift, sub, h, show ¬ i+(k+1) < d+k by omega,
        show i+(k+1) ≠ d+k by omega]
  | lam t ih => simp [shift, sub, show d+k+1=d+1+k by omega, ih]
  | app f x ihf ihx => simp [shift, sub, ihf, ihx]

@[simp] theorem sub_shift_one (a t : T) : sub a 0 (shift 1 0 t) = t := by
  simpa using sub_shift a 0 0 t

/-- Right-nested iteration, in contrast to successive arguments below. -/
def iter (f : T) : Nat → T → T
  | 0, x => x
  | k+1, x => f ⬝ (iter f k x)

@[simp] theorem shift_iter (k d : Nat) (f : T) (n : Nat) (x : T) :
    shift k d (iter f n x) = iter (shift k d f) n (shift k d x) := by
  induction n <;> simp_all [iter, shift]

@[simp] theorem sub_iter (a : T) (d : Nat) (f : T) (n : Nat) (x : T) :
    sub a d (iter f n x) = iter (sub a d f) n (sub a d x) := by
  induction n <;> simp_all [iter, sub]

theorem iter_add (f : T) (k m : Nat) (x : T) :
    iter f (k+m) x = iter f k (iter f m x) := by
  induction k <;> simp_all [iter, Nat.succ_add]

theorem iter_congr (f : T) (k : Nat) {a b : T} (h : Red a b) :
    Red (iter f k a) (iter f k b) := by
  induction k with
  | zero => exact h
  | succ k ih => exact Red.right _ ih

theorem iter_mul {f g : T} {k : Nat} (H : ∀ a, Red (f ⬝ a) (iter g k a))
    (n : Nat) (a : T) : Red (iter f n a) (iter g (k*n) a) := by
  induction n with
  | zero => rw [Nat.mul_zero]; exact Red.refl _
  | succ n ih =>
    rw [Nat.mul_succ, Nat.add_comm (k*n) k, iter_add g]
    exact (H _).trans (iter_congr _ _ ih)

def C (n : Nat) := lam (lam (iter (var 1) n (var 0)))

@[simp] theorem shift_C (k d n : Nat) : shift k d (C n) = C n := by
  simp [C, shift, show 1 < d+1+1 by omega]

@[simp] theorem sub_C (a : T) (d n : Nat) : sub a d (C n) = C n := by
  simp [C, sub, show 1 < d+1+1 by omega]

theorem numeral_closed (n : Nat) : Closed (C n) := by
  simp only [C, Closed, Scoped]
  induction n <;> simp_all [Scoped, iter]

theorem numeral_normal (n : Nat) : Normal (C n) := by
  simp only [C, Normal]
  induction n <;> simp_all [Normal, iter]

theorem numeral_bits (n : Nat) : bits (C n) = 5*n+6 := by
  have aux : (encode (iter (var 1) n (var 0))).length = 5*n+2 := by
    induction n with
    | zero => rfl
    | succ k ih => simp [iter, encode, ih]; omega
  simp [bits, C, encode, aux, Nat.add_assoc]

theorem C_one_arg (n : Nat) (f : T) :
    Red (C n ⬝ f) (lam (iter (shift 1 0 f) n (var 0))) := by
  simpa [C, sub] using Red.beta (lam (iter (var 1) n (var 0))) f

theorem C_iter (n : Nat) (f x : T) :
    Red (C n ⬝ f ⬝ x) (iter f n x) := by
  refine ((C_one_arg n f).left x).trans ?_
  simpa [sub] using Red.beta (iter (shift 1 0 f) n (var 0)) x

/-- (C_n iterated m times around f) applied to a is f iterated n^m times. -/
theorem iter_C_pow (n m : Nat) (f a : T) :
    Red (iter (C n) m f ⬝ a) (iter f (n^m) a) := by
  induction m generalizing a with
  | zero => exact Red.refl _
  | succ m ih =>
    rw [Nat.pow_succ]
    exact (C_iter _ _ _).trans (iter_mul ih _ _)

theorem C_pow (m n : Nat) :
    Red (C (m+1) ⬝ C n) (C (n^(m+1))) := by
  have h := C_one_arg (m+1) (C n)
  rw [shift_C, iter] at h
  apply h.trans
  apply Red.under
  have h' := C_one_arg n (iter (C n) m (var 0))
  rw [shift_iter, shift_C, shift] at h'
  apply h'.trans
  rw [C, Nat.pow_succ]
  apply Red.under
  exact iter_mul (iter_C_pow n m (var 1)) n (var 0)

end Church.Beta
