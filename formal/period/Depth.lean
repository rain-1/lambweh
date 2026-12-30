import Diagonal

/-! Counting whole diagonal iterations. A fixed finite-row change of
    scale can absorb the overhead of every call without accumulating
    a single extra diagonal call along the way. -/

namespace Period.Feedback
open Square Bounds Growth

def scale : Nat → Nat → Nat
  | 0 => fun n => G n n
  | k+1 => fun n => iter (scale k) n n

def Rising (f : Nat → Nat) : Prop :=
  (∀ n, 2 ≤ n → n < f n) ∧ (∀ x y, 2 ≤ x → x ≤ y → f x ≤ f y)

variable {f g : Nat → Nat} {n i j x y : Nat}

theorem Rising.start (h : Rising f) (hn : 2 ≤ n) (i : Nat) :
    n+i ≤ iter f i n := by
  induction i with
  | zero => exact Nat.le_refl _
  | succ i ih =>
    rw [iter_succ]
    have := h.1 _ (by omega : 2 ≤ iter f i n)
    omega

theorem Rising.more (h : Rising f) (hn : 2 ≤ n) (hij : i ≤ j) :
    iter f i n ≤ iter f j n := by
  induction hij with
  | refl => exact Nat.le_refl _
  | @step j _ ih =>
    rw [iter_succ]
    have := h.start hn j
    exact Nat.le_trans ih (Nat.le_of_lt (h.1 _ (by omega)))

theorem Rising.mono (h : Rising f) (hx : 2 ≤ x) (hxy : x ≤ y) (i : Nat) :
    iter f i x ≤ iter f i y := by
  induction i with
  | zero => exact hxy
  | succ i ih =>
    rw [iter_succ, iter_succ]
    have := h.start hx i
    exact h.2 _ _ (by omega) ih

theorem rising (k : Nat) : Rising (scale k) := by
  induction k with
  | zero =>
    exact ⟨fun n hn => G_grows n n hn, fun x y hx hxy =>
      Nat.le_trans (levels hxy hx) (G_mono y hxy)⟩
  | succ k ih =>
    constructor
    · intro n hn
      have := ih.start hn n
      change n < iter (scale k) n n
      omega
    · intro x y hx hxy
      exact Nat.le_trans (ih.mono hx hxy x) (ih.more (by omega) hxy)

theorem basic (k : Nat) (hn : 2 ≤ n) : G n n ≤ scale k n := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    exact Nat.le_trans ih ((rising k).more hn (show 1 ≤ n by omega))

def Tree.cost : Tree → Nat
  | .leaf => 0
  | .join l r => max r.cost l.cost + 4

theorem seed_cost (q : Tree) : Dom q.eval q.cost := by
  induction q with
  | leaf => exact identity
  | join l r hl hr => exact hr.pow hl

def rank (q : Tree) (i : Nat) := q.cost + 4 + 9*i

theorem pow_cap (h : x ≤ G i n) (hy : y ≤ G i n) (hn : 2 ≤ n) :
    x ^ y ≤ G (i+4) n := by
  have b := Nat.pow_le_pow_left (Nat.le_of_lt (Nat.lt_two_pow_self (n := x))) y
  rw [← Nat.pow_mul] at b
  have e : x*y ≤ G (i+2) n := Nat.le_trans (Nat.mul_le_mul h hy)
    (Nat.le_trans (sq i (by have := G_grows i n hn; omega)) (compose i hn))
  have ee := Nat.le_trans (exp (x*y)) (G_mono 1 e)
  have := G_grows (i+2) n hn
  exact Nat.le_trans b (Nat.le_trans ee
    (Nat.le_trans (levels (by omega) (by omega)) (compose (i+2) hn)))

theorem row_upper (q : Tree) (n i : Nat) :
    ∀ x t, x ≤ t → n ≤ t → 2 ≤ t → rows q n i x ≤ G (rank q i) t := by
  induction i with
  | zero =>
    intro x t hx hn ht
    exact pow_cap (Nat.le_trans hx (Nat.le_of_lt (G_grows _ _ ht))) (seed_cost q _ _ hn ht) ht
  | succ i ih =>
    intro x t hx hn ht
    let j := rank q i
    have hgt := G_grows j t ht
    have hr : Rising (G j) := ⟨G_grows j, fun _ _ _ l => G_mono j l⟩
    have hs := (seed_cost q).up (show q.cost ≤ j by unfold j rank; omega) _ _ hx ht
    have sim (k : Nat) : iter (rows q n i) k (q.eval x) ≤ iter (G j) k (G j t) := by
      induction k with
      | zero => exact hs
      | succ k hk =>
        rw [iter_succ, iter_succ]
        have := hr.start (by omega : 2 ≤ G j t) k
        exact ih _ _ hk (by omega) (by omega)
    have h : Dom (G j) j := fun _ _ le _ => G_mono j le
    have cap : iter (rows q n i) x (q.eval x) ≤ G (j+5) t := by
      have h' := (h.loop identity h) t t (Nat.le_refl _) ht
      rw [show max (j+3) (max 0 j) = j+3 by omega] at h'
      exact Nat.le_trans (sim x) (Nat.le_trans (hr.more (by omega) hx) h')
    rw [show rank q (i+1) = j+5+4 by unfold j rank; omega]
    exact pow_cap (Nat.le_trans hx (Nat.le_of_lt (G_grows _ _ ht))) cap ht

theorem power_gt (hn : 2 ≤ n) (y : Nat) : y < n^y :=
  Nat.lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_left hn y)

theorem iter_lower (h : Rising g) (hn : 2 ≤ n)
    (hx : n ≤ x) (le : ∀ t, n ≤ t → g t ≤ f t) (k : Nat) :
    iter g k n ≤ iter f k x := by
  induction k with
  | zero => exact hx
  | succ k ih =>
    rw [iter_succ, iter_succ]
    have := h.start hn k
    exact Nat.le_trans (h.2 _ _ (by omega) ih) (le _ (by omega))

theorem row_lower (q : Tree) (hn : 2 ≤ n) (i x : Nat) (hx : 2 ≤ x) :
    G i x ≤ rows q n i x := by
  induction i generalizing x with
  | zero =>
    have e := (seed q n (by omega)).1
    change x*x ≤ x^q.eval n
    rw [← Nat.pow_two]
    exact Nat.pow_le_pow_right (by omega) (by omega)
  | succ i ih =>
    have h : Rising (G i) := ⟨G_grows i, fun _ _ _ l => G_mono i l⟩
    exact Nat.le_trans (iter_lower h (Nat.le_refl 2)
      (Nat.le_trans hx (seed q x (by omega)).1) ih x) (Nat.le_of_lt (power_gt hx _))

def pad (q : Tree) := q.cost + 5
def cutoff (q : Tree) := q.cost + 16

/-- An upper simulation with one fixed change of coordinates at every step. -/
def Sim (q : Tree) (k : Nat) (f : Nat → Nat) : Prop :=
  ∀ x, cutoff q ≤ x → scale k x ≤ f x ∧ G (pad q) (f x) ≤ scale k (G (pad q) x)

theorem first (q : Tree) : Sim q 0 (answer q 0) := by
  intro x hx
  unfold cutoff at hx
  have ht : 2 ≤ x := by omega
  refine ⟨row_lower q ht _ _ ht, ?_⟩
  have h := row_upper q x x x x (Nat.le_refl _) (Nat.le_refl _) ht
  have h1 := G_grows (rank q x) x ht
  have h2 := G_grows (pad q) x ht
  have h3 := Nat.le_trans (Nat.mul_le_mul_right x (by omega : 16 ≤ x)) (sq (pad q) ht)
  have hr : rank q x + 2 ≤ G (pad q) x := by unfold rank; omega
  have hp : pad q ≤ rank q x := by unfold pad rank; omega
  exact Nat.le_trans (G_mono _ h) (Nat.le_trans (levels hp (by omega))
    (Nat.le_trans (compose _ ht) (Nat.le_trans (levels hr ht) (G_mono _ (by omega)))))

theorem shift (f : Nat → Nat) (n i : Nat) :
    iter f i (f n) = iter f (i+1) n := by
  induction i with
  | zero => exact rfl
  | succ i ih => exact congrArg f ih

variable {q : Tree} {k : Nat}

theorem band (hf : Sim q k f) (hn : cutoff q ≤ n) :
    iter (scale k) n n < step q f n ∧ step q f n < iter (scale k) (n+1) n := by
  have ht : 2 ≤ n := by unfold cutoff at hn; omega
  have hs := (seed q n (by omega)).1
  have lower (i : Nat) := iter_lower (rising k) ht hs
    (f := f) (fun _ l => (hf _ (Nat.le_trans hn l)).1) i
  have stay (i : Nat) : n ≤ iter f i (q.eval n) :=
    Nat.le_trans (Nat.le_add_right n i) (Nat.le_trans ((rising k).start ht i) (lower i))
  have run (i : Nat) :
      G (pad q) (iter f i (q.eval n)) ≤ iter (scale k) i (scale k n) := by
    induction i with
    | zero =>
      have s := (seed_cost q).up (show q.cost ≤ pad q by unfold pad; omega) _ _ (Nat.le_refl n) ht
      have j : pad q + 2 ≤ n := by unfold pad; unfold cutoff at hn; omega
      exact Nat.le_trans (G_mono _ s) (Nat.le_trans (compose _ ht)
        (Nat.le_trans (levels j ht) (basic k ht)))
    | succ i ih =>
      rw [iter_succ, iter_succ]
      have hp := Nat.le_trans ht (stay i)
      have := G_grows (pad q) _ hp
      exact Nat.le_trans (hf _ (Nat.le_trans hn (stay i))).2
        ((rising k).2 _ _ (by omega) ih)
  refine ⟨Nat.lt_of_le_of_lt (lower n) (power_gt ht _), ?_⟩
  rw [← shift]
  have h := stay n
  have hy : 2 ≤ iter f n (q.eval n) := by omega
  have b := (identity.pow identity) _ _ (Nat.le_refl _) hy
  have hb : n ^ iter f n (q.eval n) ≤ G 4 (iter f n (q.eval n)) :=
    Nat.le_trans (Nat.pow_le_pow_left h _) b
  exact Nat.lt_of_le_of_lt hb (Nat.lt_of_lt_of_le (G_index 4 hy)
    (Nat.le_trans (levels (show 5 ≤ pad q by unfold pad; omega) hy) (run n)))

theorem advance (hf : Sim q k f) : Sim q (k+1) (step q f) := by
  intro x hx
  obtain ⟨hl,hu⟩ := band hf hx
  have ht : 2 ≤ x := by unfold cutoff at hx; omega
  have h := (rising k).start ht (x+1)
  have he : x+2 ≤ G (pad q) x := by
    have := sq (pad q) ht
    have := Nat.mul_le_mul_right x ht
    omega
  have hp : pad q ≤ iter (scale k) (x+1) x := by unfold pad; unfold cutoff at hx; omega
  refine ⟨Nat.le_of_lt hl, ?_⟩
  have hi : 2 ≤ iter (scale k) (x+1) x := by omega
  have a : G (pad q) (step q f x) ≤ iter (scale k) (x+2) x :=
    Nat.le_trans (G_mono _ (Nat.le_of_lt hu)) (Nat.le_trans (levels hp hi) (basic k hi))
  exact Nat.le_trans a (Nat.le_trans ((rising k).more ht he)
    ((rising k).mono ht (by omega) _))

theorem all_levels (q : Tree) (k : Nat) : Sim q k (answer q k) := by
  induction k with
  | zero => exact first q
  | succ k ih => exact advance ih

/-- At every successor, the number of complete calls to the preceding
    diagonal that fit below the result is exactly n. -/
theorem depth (q : Tree) (k n : Nat) (hn : cutoff q ≤ n) :
    let z := answer q (k+1) n
    Result (BLC.Term.app (prog q (k+1)) (C n)) (C z) (5*z+6) ∧
    iter (scale k) n n < z ∧ z < iter (scale k) (n+1) n :=
  ⟨positive q _ _ (by unfold cutoff at hn; omega), band (all_levels q k) hn⟩

#print axioms depth
end Period.Feedback
