import Std

/-! Arithmetic of the 46-bit nested square and the 48-bit spine.
The comparison never evaluates either large index. Four iterations of
`h`, starting at one, successively exceed 16, k3, k4 and k5. -/
namespace Square

def iter (u : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => u (iter u n x)

theorem iter_zero (u : Nat → Nat) (x : Nat) : iter u 0 x = x := rfl
theorem iter_succ (u : Nat → Nat) (n x : Nat) :
    iter u (n+1) x = u (iter u n x) := rfl

def f (x : Nat) := x ^ (2 ^ x)
def g (x : Nat) := x * iter f x 2
def R (x : Nat) := iter f x x
def h (x : Nat) := x * iter R x 2
def k3 := iter g (16-1) 16
def k4 := iter g (k3-1) 16
def k5 := iter g (k4-1) 16
def e := iter h k3 1

variable {u : Nat → Nat} {b n m x y : Nat}

private theorem lower (hu : ∀ i, b ≤ i → i < u i) (hx : b ≤ x) (n : Nat) :
    x + n ≤ iter u n x := by
  induction n with
  | zero => exact Nat.le_refl x
  | succ n ih =>
    rw [iter_succ]
    have := hu _ (show b ≤ iter u n x by omega)
    omega

private theorem more (hu : ∀ i, b ≤ i → i < u i) (hx : b ≤ x) (hm : m ≤ n) :
    iter u m x ≤ iter u n x := by
  induction hm with
  | refl => exact Nat.le_refl _
  | step h ih =>
    rw [iter_succ]
    exact Nat.le_trans ih (Nat.le_of_lt (hu _ (Nat.le_trans hx
      (Nat.le_trans (Nat.le_add_right _ _) (lower hu hx _)))))

private theorem f_square (hx : 2 ≤ x) : x * x ≤ f x := by
  have p := Nat.lt_two_pow_self (n := x)
  rw [← Nat.pow_two]
  exact Nat.pow_le_pow_right (by omega) (by omega)

private theorem f_grows (x : Nat) (hx : 2 ≤ x) : x < f x := by
  have h := Nat.mul_le_mul_right x hx
  have := f_square hx
  omega

private theorem f_mono (hx : 2 ≤ x) (hxy : x ≤ y) : f x ≤ f y :=
  Nat.le_trans (Nat.pow_le_pow_left hxy _)
    (Nat.pow_le_pow_right (by omega) (Nat.pow_le_pow_right (by decide) hxy))

theorem g_grows (x : Nat) (hx : 2 ≤ x) : x < g x := by
  have a := lower f_grows (Nat.le_refl 2) x
  exact Nat.lt_of_lt_of_le (by omega : x < iter f x 2)
    (Nat.le_mul_of_pos_left _ (by omega))

private theorem g_mono (hxy : x ≤ y) : g x ≤ g y :=
  Nat.mul_le_mul hxy (more f_grows (Nat.le_refl 2) hxy)

/-- Starting at 16 covers one extra f step, paying for the multiplier in g. -/
theorem g_lt_R (hx : 16 ≤ x) : g x < R x := by
  have step (i : Nat) : iter f (i+1) 2 ≤ iter f i x := by
    induction i with
    | zero => exact hx
    | succ i ih =>
      rw [iter_succ, iter_succ f i x]
      have h := lower f_grows (Nat.le_refl 2) (i+1)
      exact f_mono (by omega) ih
  have a := lower f_grows (Nat.le_refl 2) x
  refine Nat.lt_of_lt_of_le ?_ (step x)
  rw [iter_succ]
  exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (by omega) (by omega))
    (f_square (by omega))

private theorem jump (i : Nat) : iter g i 16 < iter R (i+1) 2 := by
  induction i with
  | zero =>
    rw [iter_zero, iter_succ, iter_zero, R, iter_succ f 1, iter_succ f 0, iter_zero]
    exact f_grows (f 2) (by decide)
  | succ i ih =>
    rw [iter_succ, iter_succ R (i+1) 2]
    have h := lower g_grows (by decide : 2 ≤ 16) i
    exact Nat.lt_of_le_of_lt (g_mono (Nat.le_of_lt ih)) (g_lt_R (by omega))

theorem next_lt_h (hx : 1 ≤ x) (hxy : x ≤ y) : iter g (x-1) 16 < h y := by
  have a := jump (y-1)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ y)] at a
  exact Nat.lt_of_le_of_lt (more g_grows (by decide : 2 ≤ 16) (by omega))
    (Nat.lt_of_lt_of_le a (Nat.le_mul_of_pos_left _ (by omega)))

theorem h_grows (x : Nat) (hx : 1 ≤ x) : x < h x := by
  have p := lower g_grows (by decide : 2 ≤ 16) (x-1)
  exact Nat.lt_of_le_of_lt (by omega) (next_lt_h hx (Nat.le_refl x))

theorem k3_large : 16 ≤ k3 :=
  Nat.le_trans (Nat.le_add_right _ _) (lower g_grows (by decide : 2 ≤ 16) _)
theorem k4_large : 16 ≤ k4 :=
  Nat.le_trans (Nat.le_add_right _ _) (lower g_grows (by decide : 2 ≤ 16) _)
theorem k5_large : 16 ≤ k5 :=
  Nat.le_trans (Nat.le_add_right _ _) (lower g_grows (by decide : 2 ≤ 16) _)

private theorem step {i : Nat} (hx : 16 ≤ x) (le : x < iter h i 1) :
    iter g (x - 1) 16 < iter h (i+1) 1 := by
  rw [iter_succ]
  exact next_lt_h (Nat.le_trans (by decide : 1 ≤ 16) hx) (Nat.le_of_lt le)

theorem one_step : 16 < iter h 1 1 := by
  rw [iter_succ, iter_zero]
  exact next_lt_h (x := 1) (by decide) (Nat.le_refl 1)

theorem two_steps : k3 < iter h 2 1 := step (Nat.le_refl _) one_step

theorem three_steps : k4 < iter h 3 1 := step k3_large two_steps

theorem four_steps : k5 < iter h 4 1 := step k4_large three_steps

theorem index_lt : k5 < e :=
  Nat.lt_of_lt_of_le four_steps (more h_grows (Nat.le_refl 1)
    (Nat.le_trans (by decide : 4 ≤ 16) k3_large))

private theorem compare_scores (hxy : x < y) : 22*2^x-18 < 32*2^y-28 := by
  have p := Nat.pow_le_pow_right (by decide : 0 < 2) hxy
  rw [Nat.pow_succ] at p
  have q := Nat.pow_pos (by decide : 0 < 2) (n := x)
  omega

theorem score_lt : 22*2^k5-18 < 32*2^e-28 :=
  compare_scores index_lt

/- One more iteration beats an exponential in the whole 48-bit score. -/

private theorem tower_floor (i : Nat) : 2^i ≤ iter f i 2 := by
  induction i with
  | zero => exact (by decide : 2^0 ≤ 2)
  | succ i ih =>
    have base := lower f_grows (Nat.le_refl 2) i
    have a : 2 ≤ iter f i 2 := by omega
    rw [iter_succ, Nat.pow_succ]
    exact Nat.le_trans (Nat.mul_le_mul ih a) (f_square a)

private theorem spare (hx : 22 ≤ x) : 22*2^x ≤ iter g (x - 1) 16 := by
  have a : 22*2^x ≤ g x := Nat.mul_le_mul hx (tower_floor x)
  have b := lower g_grows (by decide : 2 ≤ 16) (x-2)
  rw [show x-1 = (x-2)+1 by omega, iter_succ]
  exact Nat.le_trans a (g_mono (by omega))

private theorem bigger {i : Nat} (hx : 22 ≤ x) (le : x < iter h i 1) :
    22 * 2^x < iter h (i+1) 1 :=
  Nat.lt_of_le_of_lt (spare hx) (step (by omega) le)

private theorem k5_bound : 22 ≤ k5 := by
  have b := lower g_grows (by decide : 2 ≤ 16) (k4-1)
  exact Nat.le_trans (by have := k4_large; omega : 22 ≤ 16 + (k4-1)) b

theorem five_steps : 22 * 2^k5 < iter h 5 1 := bigger k5_bound four_steps

theorem score_lt_index : 22 * 2^k5 < e :=
  Nat.lt_of_lt_of_le five_steps (more h_grows (Nat.le_refl 1)
    (Nat.le_trans (by decide : 5 ≤ 16) k3_large))

private theorem gap (hxy : 22*2^x < y) : 2^(22*2^x-18) < 32*2^y-28 := by
  have p := Nat.pow_le_pow_right (by decide : 0 < 2) (show 22*2^x - 18 ≤ y by omega)
  have q := Nat.pow_pos (by decide : 0 < 2) (n := y)
  omega

theorem exponential : 2^(22*2^k5-18) < 32*2^e-28 :=
  gap score_lt_index

private theorem first (x i : Nat) (hx : 2 ≤ x) (hi : 1 ≤ i) :
    x * 2^x ≤ iter g i x := by
  have a : x * 2^x ≤ g x := Nat.mul_le_mul_left x (tower_floor x)
  have b : g x ≤ iter g i x := more g_grows hx hi
  exact Nat.le_trans a b

/-- The extra tower height alone exceeds a million, using just the
    first of the fifteen steps defining k3. -/
theorem height : 1000000 ≤ k3-4 := by
  have b : 16*2^16 ≤ k3 := first 16 (16-1) (by decide : 2 ≤ 16) (by decide : 1 ≤ 16-1)
  have c : 1000000+4 ≤ 16*2^16 := by decide
  exact Nat.le_sub_of_add_le (Nat.le_trans c b)

theorem tower_prefix {i j : Nat} (a : Nat) (le : i ≤ j) :
    iter (fun z => 2^z) i a ≤ iter (fun z => 2^z) j a :=
  more (fun _ _ => Nat.lt_two_pow_self) (Nat.zero_le a) le

private theorem next_index (x : Nat) (hx : 16 ≤ x) : x < iter g (x-1) 16 := by
  have := lower g_grows (by decide : 2 ≤ 16) (x-1)
  omega

private theorem two_bits (hx : 16 ≤ x) (hxy : x < y) : 22*2^x-18+2 < 22*2^y-18 := by
  have a := Nat.pow_le_pow_right (by decide : 0 < 2) hxy
  rw [Nat.pow_succ] at a
  have b := Nat.lt_two_pow_self (n := x)
  omega

theorem listed46_lt : 22*2^k4-18+2 < 22*2^k5-18 :=
  two_bits k4_large (next_index k4 k4_large)

end Square
