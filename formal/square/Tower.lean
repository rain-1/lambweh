import Arithmetic

/-! After the first five iterations of h, each further iteration buys an
    extra exponential over the listed 48-bit score. The final normal-form
    size formula buys one more. -/
namespace Square

/-- R y iterates f exactly y times, each time gaining at least one. -/
private theorem R_twice (y : Nat) (hy : 2 ≤ y) : 2 * y ≤ R y := by
  have add (i : Nat) : y + i ≤ iter f i y := by
    induction i with
    | zero => exact Nat.le_refl y
    | succ i ih =>
      rw [iter_succ]
      have a : 2 ≤ iter f i y := by omega
      have p := Nat.lt_two_pow_self (n := iter f i y)
      have b : iter f i y * iter f i y ≤ f (iter f i y) := by
        rw [← Nat.pow_two]
        exact Nat.pow_le_pow_right (by omega) (by omega)
      have := Nat.mul_le_mul_right (iter f i y) a
      omega
  rw [Nat.two_mul]
  exact add y

theorem h_exceeds_pow (x : Nat) (hx : 1 ≤ x) : 2^x < h x := by
  have double (i : Nat) : 2 * 2^i ≤ iter R i 2 := by
    induction i with
    | zero => exact (by decide : 2 * 2^0 ≤ 2)
    | succ i ih =>
      have p := Nat.pow_pos (by decide : 0 < 2) (n := i)
      have a := R_twice (iter R i 2) (by omega)
      rw [iter_succ, Nat.pow_succ]
      omega
  have p := Nat.pow_pos (by decide : 0 < 2) (n := x)
  exact Nat.lt_of_lt_of_le (Nat.lt_of_lt_of_le (by omega) (double x))
    (Nat.le_mul_of_pos_left _ hx)

private theorem extend {x : Nat} (h0 : x < iter h 5 1) (n : Nat) :
    iter (fun z => 2^z) n x < iter h (5+n) 1 := by
  induction n with
  | zero => exact h0
  | succ n ih =>
    rw [iter_succ, Nat.add_succ, iter_succ h]
    exact Nat.lt_of_le_of_lt (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_lt ih))
      (h_exceeds_pow _ (Nat.le_trans (Nat.succ_pos _) ih))

private theorem finish {x y : Nat} (hxy : x < y) : 2^x < 32*2^y - 28 := by
  have p := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_lt hxy)
  have q := Nat.pow_pos (by decide : 0 < 2) (n := y)
  omega

private theorem combine {x k z : Nat} (hz : z = iter h k 1) (hk : 5 ≤ k) (hx : x < iter h 5 1) :
    iter (fun z => 2^z) (k-4) (x-18) < 32*2^z - 28 := by
  rw [hz]
  have a := extend (Nat.lt_of_le_of_lt (Nat.sub_le x 18) hx) (k-5)
  rw [show 5+(k-5) = k by omega] at a
  rw [show k-4 = (k-5)+1 by omega, iter_succ]
  exact finish a

theorem tower : iter (fun z => 2^z) (k3-4) (22*2^k5-18) < 32*2^e-28 :=
  combine (x := 22*2^k5) (k := k3) (z := e) (Eq.refl e)
    (Nat.le_trans (by decide : 5 ≤ 16) k3_large) five_steps

end Square
