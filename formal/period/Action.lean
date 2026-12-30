import Table

/-! A simultaneous induction on the operand and operator indices. The
    induction hypotheses supply whole orbits, but only on the part of
    the table which is already justified. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def Entry (i j : Nat) : Prop := ∀ a, Good j a →
  ∃ b, Big b ∧ a*a ≤ b ∧ 2*a ≤ b ∧ Conv (x i ◇ V j a) (V (T i j) b)

private theorem repeated {k i j : Nat} (hi : 0 < i) (ik : i ≤ k) (jk : j ≤ k)
    (first : Entry i j) (more : ∀ t, t < k → Entry i t)
    (a m : Nat) (ha : Good j a) (hm : Big m) :
    ∃ b, Big b ∧ a*a ≤ b ∧ 2^m*a ≤ b ∧ Conv (nest (x i) m (V j a)) (V (O i j) b) := by
  suffices q : ∀ n : Nat, iter (T i) (n+1) j < k ∧
      ∃ b, Big b ∧ a*a ≤ b ∧ 2^(n+1)*a ≤ b ∧
        Conv (nest (x i) (n+1) (V j a)) (V (iter (T i) (n+1) j) b) by
    rw [← orbitIndex i j m hm]
    cases m with
    | zero => exact False.elim (by unfold Big at hm; omega)
    | succ n => exact (q n).2
  intro n
  induction n with
  | zero =>
    exact ⟨Nat.lt_of_lt_of_le (lowerT i j hi) (by omega), first a ha⟩
  | succ n ih =>
    obtain ⟨hk, b, hb, h1, h2, h⟩ := ih
    obtain ⟨c, hc, _, h3, g⟩ := more _ hk b (hb.good _)
    refine ⟨Nat.lt_of_lt_of_le (lowerT i _ hi) (by omega), c, hc, by omega, ?_,
      (h.right (x i)).trans g⟩
    rw [Nat.pow_succ, Nat.mul_comm _ 2, Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_left 2 h2) h3

theorem bigPow {a m : Nat} (ha : Good 0 a) (hm : Big m) :
    Big (a^m) ∧ a*a ≤ a^m ∧ 2*a ≤ a^m := by
  change 2 ≤ a ∧ a%2 = 0 at ha
  have sq : a*a ≤ a^m := by
    rw [← Nat.pow_two]
    exact Nat.pow_le_pow_right (by omega) (by have := hm.1; omega)
  have dbl := Nat.le_trans (Nat.mul_le_mul_right a ha.1) sq
  refine ⟨⟨by omega, ?_⟩, sq, dbl⟩
  rw [Nat.pow_mod, ha.2, Nat.zero_pow (by have := hm.1; omega)]

theorem numeralBlock (a m i : Nat) (hi : 0 < i) :
    Conv (nest (C a) m (x i)) (block (x i) (a^m)) := by
  induction m with
  | zero => rw [Nat.pow_zero]; exact atom i hi
  | succ m ih =>
    rw [Nat.pow_succ]
    exact (ih.right _).trans (blocks _ _ _)

theorem numeralD (a m : Nat) (ha : 0 < a) :
    Conv (nest (C a) m D) (C (2^(a^m))) := by
  induction m with
  | zero => rw [Nat.pow_zero, Nat.pow_one]; exact Conv.refl _
  | succ m ih =>
    rw [Nat.pow_succ, Nat.pow_mul]
    exact (ih.right _).trans (.ofRed (church_pow a _ ha (Nat.two_pow_pos _)))

private theorem smallLead {i j : Nat} (hi : 0 < i) (mode : i = 1 ∨ i%4 = 2)
    (lead : ∃ m, Big m ∧ Conv (x (i-1) ◇ D) (C m))
    (iters : 0 < j → ∀ m, Big m → ∃ b, Big b ∧ 2^m ≤ b ∧
      Conv (nest (x j) m (x (i-1))) (V (O j (i-1)) b)) : Entry i j := by
  obtain ⟨m, hm, h⟩ := lead
  intro a ha
  have rule := unfoldX (i-1) (V j a)
  rw [Nat.sub_add_cancel hi] at rule
  have base := (rule.trans ((h.left _).left _)).trans (.ofRed (church_apply m _ _))
  by_cases hj : j = 0
  · subst j
    obtain ⟨hb, sq, dbl⟩ := bigPow ha hm
    by_cases h1 : i = 1
    · subst i
      exact ⟨_, (bigPow (a := 2) (by unfold Good; decide) hb).1,
        Nat.le_trans sq (Nat.le_of_lt Nat.lt_two_pow_self),
        Nat.le_trans dbl (Nat.le_of_lt Nat.lt_two_pow_self),
        base.trans (numeralD a m (goodPos ha))⟩
    · have hT : T i 0 = i-1 := by unfold T; grind
      rw [hT]
      refine ⟨a^m, hb, sq, dbl, base.trans ?_⟩
      simp only [V, show i - 1 ≠ 0 by omega, ↓reduceIte]
      exact numeralBlock a m _ (by omega)
  · have ap := goodPos ha
    have large : 2*a ≤ a*m := by
      rw [Nat.mul_comm a m]
      exact Nat.mul_le_mul_right a (by have := hm.1; omega)
    have am : Big (a*m) := by
      refine ⟨Nat.le_trans hm.1 (Nat.le_mul_of_pos_left _ ap), ?_⟩
      rw [Nat.mul_mod, hm.2, Nat.mul_zero]
    obtain ⟨b, hb, pow, res⟩ := iters (by omega) _ am
    have sq : a*a ≤ 2^(a*m) := by
      have u := Nat.le_of_lt (Nat.lt_two_pow_self (n := a))
      refine Nat.le_trans (Nat.mul_le_mul u u) ?_
      rw [← Nat.pow_add]
      exact Nat.pow_le_pow_right (by decide) (by omega)
    rw [← numericalIndex i j hi (by omega) mode]
    refine ⟨b, hb, Nat.le_trans sq pow,
      Nat.le_trans large (Nat.le_trans (Nat.le_of_lt Nat.lt_two_pow_self) pow), base.trans ?_⟩
    rw [V, ite_eq_right hj]
    exact (Conv.ofRed (nest_mul (church_apply a (x j)) m _)).trans res

private theorem onAtom {k i j : Nat} (hi : 0 < i) (ik : i ≤ k) (jk : j ≤ k)
    (all : ∀ t, t < k → Entry i t) (hj : j < k)
    (m : Nat) (hm : Big m) :
    ∃ b, Big b ∧ 2^m ≤ b ∧ Conv (nest (x i) m (x j)) (V (O i j) b) := by
  by_cases h : j = 0
  · subst j
    obtain ⟨b, hb, _, h2, q⟩ :=
      repeated hi ik jk (all 0 hj) all 2 m (by unfold Good; decide) hm
    exact ⟨b, hb, by omega, q⟩
  · obtain ⟨b, hb, _, h2, q⟩ :=
      repeated hi ik jk (all j hj) all 1 m (by simp [Good,h]) hm
    exact ⟨b, hb, by omega, (liftNest _ _ (Vatom j (by omega))).trans q⟩

private theorem nextEntry {i j k : Nat} (hi : 0 < i) (ik : i ≤ k) (jk : j ≤ k)
    (old : ∀ u, 0 < u → u ≤ k → (u < k ∨ j = k) → ∀ v, v < k → Entry u v)
    (column : ∀ u, 0 < u → u < i → Entry u j) : Entry i j := by
  have prev (h : 1 < i) := old (i-1) (by omega) (by omega) (by omega) 0 (by omega)
    2 (by unfold Good; decide)
  by_cases mode : i = 1 ∨ i%4 = 2
  · apply smallLead hi mode
    · by_cases eq : i = 1
      · subst i
        exact ⟨4, by unfold Big; decide, .ofRed (church_pow 2 2 (by decide) (by decide))⟩
      obtain ⟨b, hb, _, _, h⟩ := prev (by omega)
      have ht : T (i-1) 0 = 0 := by unfold T; grind
      rw [ht] at h
      exact ⟨b, hb, h⟩
    · intro hj
      exact onAtom hj jk (show i-1 ≤ k by omega)
        (old j hj jk (by omega)) (by omega)
  · have hi3 : 3 ≤ i := by omega
    obtain ⟨m, hm, _, _, h⟩ := prev (by omega)
    have ht : T (i-1) 0 = i-2 := by unfold T; grind
    simp only [ht, V, show i - 2 ≠ 0 by omega, ↓reduceIte] at h
    intro a ha
    have rule := unfoldX (i-1) (V j a)
    rw [Nat.sub_add_cancel hi] at rule
    have base := (rule.trans ((h.left _).left _)).trans
      ((Conv.ofRed (church_apply m (x (i-2)) _)).left _)
    obtain ⟨c, hc, sq, p, q⟩ := repeated (show 0 < i-2 by omega) (by omega : i-2 ≤ k)
      jk (column _ (by omega) (by omega)) (old _ (by omega) (by omega) (by omega)) a m ha hm
    have dbl : 2*a ≤ c := Nat.le_trans
      (Nat.mul_le_mul_right a (by have := hm.1; have := Nat.lt_two_pow_self (n := m); omega : 2 ≤ 2^m)) p
    have mid := base.trans (q.left _)
    obtain ⟨lt, idx⟩ := trailingIndex i j hi mode
    rw [← idx]
    split
    next hz =>
      rw [hz] at mid
      refine ⟨c, hc, sq, dbl, mid.trans ?_⟩
      simp only [V, show i - 1 ≠ 0 by omega, ↓reduceIte]
      exact Conv.refl _
    next hz =>
      simp only [V, hz, ↓reduceIte] at mid
      obtain ⟨b, hb, pow, r⟩ := onAtom (show 0 < O (i-2) j by omega)
        (by omega : O (i-2) j ≤ k) (show i-1 ≤ k by omega)
        (old _ (by omega) (by omega) (by omega)) (by omega) c hc
      have step : c < 2^c := Nat.lt_two_pow_self
      exact ⟨b, hb, by omega, by omega, mid.trans ((Conv.ofRed (church_apply c _ _)).trans r)⟩

theorem action (i j a : Nat) (hi : 0 < i) (ha : Good j a) :
    ∃ b, Big b ∧ a*a ≤ b ∧ 2*a ≤ b ∧ Conv (x i ◇ V j a) (V (T i j) b) := by
  suffices core : ∀ k u v, 0 < u → u ≤ k → v ≤ k → Entry u v from
    core (max i j) i j hi (by omega) (by omega) a ha
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    have rows (u v : Nat) (hu : 0 < u) (uk : u ≤ k) (vk : v < k) : Entry u v := by
      apply nextEntry hu uk (Nat.le_of_lt vk)
      · intro r hr _ z t ht
        exact ih (max r t) (by omega) r t hr (by omega) (by omega)
      · intro r hr ru
        exact ih (max r v) (by omega) r v hr (by omega) (by omega)
    intro u v hu uk vk
    induction u using Nat.strongRecOn with
    | ind u recu =>
      apply nextEntry hu uk vk
      · intro r hr rk _ t tk
        exact rows r t hr rk tk
      · intro r hr ru
        exact recu r ru hr (by omega)

theorem orbitAct (i j a m : Nat) (hi : 0 < i) (ha : Good j a) (hm : Big m) :
    ∃ b, Big b ∧ a*a ≤ b ∧ 2^m*a ≤ b ∧ Conv (nest (x i) m (V j a)) (V (O i j) b) :=
  repeated hi (Nat.le_max_left i j) (Nat.le_max_right i j)
    (fun t => action i j t hi) (fun u _ t => action i u t hi) a m ha hm

end Period
