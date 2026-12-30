import Growth

/-!
Comparison of the period-four bound with the scores from formal/square.

Every expression built from small constants, variables, multiplication,
exponentiation and iteration admits a simple upper bound by a finite G row.
The assigned row only describes a proof of an upper bound. No claim is
made that this row is close to minimal.
-/
namespace Period.Bounds

open Square Growth

variable {i j k t : Nat}

theorem G_index (i : Nat) (ht : 2 ≤ t) : G i t < G (i+1) t := by
  have hl := iter_grows (G_grows i) (t-1)
  have he : G (i+1) t = G i (iter (G i) (t-1) 2) := by
    rw [G_succ, ← iter_succ (G i), Nat.sub_add_cancel (by omega)]
  have strict (u : Nat) (hu : 2 ≤ u) : G i u < G i (u+1) := by
    cases i with
    | zero =>
      change u*u < (u + 1)*(u+1)
      exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self u) (by omega : 0 < u))
        (Nat.mul_le_mul_left _ (Nat.le_succ u))
    | succ i =>
      rw [G_succ, G_succ, iter_succ]
      have := iter_grows (G_grows i) u
      exact G_grows i _ (by omega)
  rw [he]
  exact Nat.lt_of_lt_of_le (strict _ ht) (G_mono i (by omega))

theorem levels (h : i ≤ j) (ht : 2 ≤ t) : G i t ≤ G j t := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (Nat.le_of_lt (G_index _ ht))

theorem sq (i : Nat) (ht : 2 ≤ t) : t*t ≤ G i t :=
  levels (Nat.zero_le i) ht

theorem exp (t : Nat) : 2^t ≤ G 1 t := by
  rw [G_succ]
  induction t with
  | zero => exact (by decide : 2^0 ≤ 2)
  | succ t ih =>
    rw [iter_succ, Nat.pow_succ]
    have := iter_grows (G_grows 0) t
    exact Nat.mul_le_mul ih (by omega : 2 ≤ iter (G 0) t 2)

theorem compose (i : Nat) (ht : 2 ≤ t) :
    G i (G i t) ≤ G (i+2) t := by
  have hl := iter_grows (G_grows (i+1)) (t-1)
  have he : G (i+2) t = G (i+1) (iter (G (i+1)) (t-1) 2) := by
    rw [G_succ, ← iter_succ (G (i+1)), Nat.sub_add_cancel (by omega)]
  rw [he]
  apply Nat.le_trans _ (G_mono (i+1) (show t+1 ≤ iter (G (i+1)) (t-1) 2 by omega))
  change G i (G i t) ≤ G i (G (i+1) t)
  exact G_mono i (Nat.le_of_lt (G_index i ht))

/-- At each input t an expression is bounded for all arguments at most t.
This avoids any lower input restriction on intermediate quantities. -/
def Dom (f : Nat → Nat) (i : Nat) := ∀ n t, n ≤ t → 2 ≤ t → f n ≤ G i t

variable {u v w : Nat → Nat}

theorem Dom.up (h : Dom u i) (le : i ≤ j) : Dom u j :=
  fun n t nt ht => Nat.le_trans (h n t nt ht) (levels le ht)

theorem identity : Dom (fun n => n) 0 :=
  fun _ _ h ht => Nat.le_trans h (Nat.le_of_lt (G_grows 0 _ ht))

theorem small (k : Nat) (hk : k ≤ 32) : Dom (fun _ => k) 2 := by
  intro _ t _ ht
  have h2 : 32 ≤ G 2 2 := by
    change 32 ≤ G 1 (G 1 2)
    have h1 : G 1 2 = 16 := by decide
    rw [h1]
    exact Nat.le_trans (by decide : 32 ≤ 16*16) (sq _ (by decide))
  exact Nat.le_trans hk (Nat.le_trans h2 (G_mono _ ht))

theorem Dom.mul (a : Dom u i) (b : Dom v j) :
    Dom (fun n => u n * v n) (max i j + 2) := by
  intro n t nt ht
  have ha := a.up (Nat.le_max_left i j) n t nt ht
  have hb := b.up (Nat.le_max_right i j) n t nt ht
  have := G_grows (max i j) t ht
  exact Nat.le_trans (Nat.mul_le_mul ha hb)
    (Nat.le_trans (sq _ (by omega)) (compose _ ht))

theorem Dom.pow (a : Dom u i) (b : Dom v j) :
    Dom (fun n => u n ^ v n) (max i j + 4) := by
  intro n t nt ht
  have hm := (a.mul b) n t nt ht
  have hp := Nat.pow_le_pow_left (Nat.le_of_lt (Nat.lt_two_pow_self (n := u n))) (v n)
  rw [← Nat.pow_mul] at hp
  have he := Nat.le_trans (exp (u n * v n)) (G_mono 1 hm)
  have := G_grows (max i j + 2) t ht
  exact Nat.le_trans hp (Nat.le_trans he
    (Nat.le_trans (levels (by omega) (by omega)) (compose (max i j + 2) ht)))

private theorem iter_bound (h : Dom u i) {n a : Nat}
    (ht : 2 ≤ t) (ha : a ≤ t) (hn : n ≤ t) : iter u n a ≤ G (i+3) t := by
  -- The first t calls starting from two cover the seed. The next n
  -- calls bound the actual loop. A second G_(i+1) call fits all t+n.
  have hi (k : Nat) : iter u k a ≤ iter (G i) (t+k) 2 := by
    induction k with
    | zero =>
      have := iter_grows (G_grows i) t
      rw [iter_zero, Nat.add_zero]
      omega
    | succ k ih =>
      rw [iter_succ, Nat.add_succ, iter_succ]
      have := iter_grows (G_grows i) (t+k)
      exact h _ _ ih (by omega)
  have hc : t+n ≤ G (i+1) t := by
    have := sq (i+1) ht
    have := Nat.mul_le_mul_right t ht
    omega
  exact Nat.le_trans (hi n) (Nat.le_trans (G_mono (i+1) hc) (compose (i+1) ht))

theorem Dom.loop (h : Dom u i) (hc : Dom v j) (ha : Dom w k) :
    Dom (fun n => iter u (v n) (w n)) (max (i+3) (max j k) + 2) := by
  intro n t nt ht
  let m := max (i+3) (max j k)
  have lc := hc.up (show j ≤ m by unfold m; omega) n t nt ht
  have la := ha.up (show k ≤ m by unfold m; omega) n t nt ht
  have ht' : 2 ≤ G m t := Nat.le_trans ht (Nat.le_of_lt (G_grows _ _ ht))
  have hm := levels (show i+3 ≤ m by unfold m; omega) ht'
  exact Nat.le_trans (iter_bound h ht' la lc) (Nat.le_trans hm (compose m ht))

theorem rank_f : Dom f 10 :=
  identity.pow ((small 2 (by decide)).pow identity)

theorem rank_g : Dom g 17 :=
  identity.mul (rank_f.loop identity (small 2 (by decide)))

theorem rank_R : Dom R 15 := rank_f.loop identity identity

theorem rank_h : Dom h 22 :=
  identity.mul (rank_R.loop identity (small 2 (by decide)))

theorem rank_k3 : Dom (fun _ => k3) 22 :=
  rank_g.loop (small (16-1) (by decide)) (small 16 (by decide))

theorem rank_e : Dom (fun _ => e) 27 :=
  rank_h.loop rank_k3 (small 1 (by decide))

theorem rank_size : Dom (fun _ => 32 * 2^e) 33 :=
  (small 32 (by decide)).mul ((small 2 (by decide)).pow rank_e)

theorem square_bound : 32 * 2^e - 28 + 2 < G 32768 2 := by
  have cap := rank_size 2 2 (Nat.le_refl _) (Nat.le_refl _)
  have spare : 32 * 2^e - 28 + 2 < 32 * 2^e := by
    have low : 0 < 2^e := Nat.pow_pos (by decide)
    omega
  exact Nat.lt_of_lt_of_le spare (Nat.le_trans cap
    (levels (by decide : 33 ≤ 32768) (Nat.le_refl _)))

theorem spine_bound : 22*2^k5-18 < G 32768 2 :=
  Nat.lt_trans score_lt (Nat.lt_trans (Nat.lt_add_of_pos_right (by decide : 0 < 2)) square_bound)

open BLC BLC.Term

/-- Each of the two previous 48-bit witnesses falls below the row-404
lower bound. Instantiate with the actual term and a normal reduct. -/
theorem witnesses {v : Term} (hn : Normal v) (hr : Red p48 v ∨ Red pad v) :
    (Scan.enc v).length < G 32768 2 := by
  rcases hr with h | h
  · rw [spine_result.scores.2 v h hn]
    exact spine_bound
  · rw [padded.2.1.2 v h hn]
    exact square_bound

#print axioms witnesses

end Period.Bounds
