import BLC.Open

/-! Six programs first met at 33 bits. Each proof names a family of states that is closed under
one or more steps of `Below`, so no member has a normal form. -/
namespace BLC
open Term

theorem not_acc_of_step (S : Term → Prop) (step : ∀ t, S t → ∃ u, S u ∧ Relation.TransGen Below u t)
    (t : Term) (a : Acc (Relation.TransGen Below) t) : S t → False := by
  induction a with
  | intro t _ ih =>
    intro h
    obtain ⟨u, su, lt⟩ := step t h
    exact ih u lt su

theorem not_N_of_step (S : Term → Prop) (step : ∀ t, S t → ∃ u, S u ∧ Relation.TransGen Below u t)
    (t : Term) (h : S t) : ¬ N t :=
  fun k => not_acc_of_step S step t k.acc.transGen h

theorem hs_foldl (l : List Term) : ∀ f g, hs f = some g → hs (l.foldl app f) = some (l.foldl app g) := by
  induction l with
  | nil => intro f g h; exact h
  | cons a l ih => intro f g h; exact ih _ _ (hs_app h)

theorem step1 {t u : Term} (h : hs t = some u) : Relation.TransGen Below u t := .single (below_hs h)

theorem step2 {t u v : Term} (h : hs t = some u) (k : hs u = some v) : Relation.TransGen Below v t :=
  .trans (step1 k) (step1 h)

/-! ### `M M` with `M = λx. x (λy. f (x y))`, `f` free -/

/-- `M`, with the free variable `f` at index `k`. -/
def X3 (k : Nat) : Term := lam (app (var 0) (lam (app (var (k+2)) (app (var 1) (var 0)))))

/-- `M` and the values `λy. f (u y)`. -/
inductive V3 : Nat → Term → Prop where
  | base (k) : V3 k (X3 k)
  | val {k u} : V3 (k+1) u → V3 k (lam (app (var (k+1)) (app u (var 0))))

theorem V3.ren {k u} (h : V3 k u) : ∀ r : Nat → Nat, r k = k+1 → V3 (k+1) (BLC.ren r u) := by
  induction h with
  | base k =>
    intro r e
    have : BLC.ren r (X3 k) = X3 (k+1) := by simp [X3, BLC.ren, upr, e]
    rw [this]; exact .base _
  | @val k u _ ih =>
    intro r e
    have : BLC.ren r (lam (app (var (k+1)) (app u (var 0))))
        = lam (app (var (k+2)) (app (BLC.ren (upr r) u) (var 0))) := by simp [BLC.ren, upr, e]
    rw [this]; exact .val (ih (upr r) (by simp [upr, e]))

theorem V3.sub {j u} (h : V3 j u) : ∀ k s, j = k+1 → s (k+1) = var k → V3 k (BLC.sub s u) := by
  induction h with
  | base j =>
    intro k s e es
    subst e
    have : BLC.sub s (X3 (k+1)) = X3 k := by simp [X3, BLC.sub, up, es, BLC.ren]
    rw [this]; exact .base _
  | @val j u _ ih =>
    intro k s e es
    subst e
    have : BLC.sub s (lam (app (var (k+2)) (app u (var 0))))
        = lam (app (var (k+1)) (app (BLC.sub (up s) u) (var 0))) := by simp [BLC.sub, up, es, BLC.ren]
    rw [this]; exact .val (ih (k+1) (up s) rfl (by simp [up, es, BLC.ren]))

theorem open3_not_N : ¬ N (app (X3 0) (X3 0)) := by
  apply not_N_of_step (fun t => ∃ a b, V3 0 a ∧ V3 0 b ∧ t = app a b)
  · rintro t ⟨a, b, ha, hb, rfl⟩
    cases ha with
    | base =>
      have s : hs (app (X3 0) b)
          = some (app b (lam (app (var 1) (app (BLC.ren Nat.succ b) (var 0))))) := by
        simp [X3, hs, inst, BLC.sub, up, scons, BLC.ren]
      exact ⟨_, ⟨_, _, hb, .val (hb.ren Nat.succ rfl), rfl⟩, step1 s⟩
    | @val _ u hu =>
      have s : hs (app (lam (app (var 1) (app u (var 0)))) b)
          = some (app (var 0) (app (BLC.sub (scons b var) u) b)) := by
        simp [hs, inst, BLC.sub, scons]
      have a : Below (app (BLC.sub (scons b var) u) b) (app (var 0) (app (BLC.sub (scons b var) u) b)) := by
        simp [Below, succs, hs]
      exact ⟨_, ⟨_, _, hu.sub 0 _ rfl rfl, hb, rfl⟩, .trans (.single a) (step1 s)⟩
  · exact ⟨_, _, .base 0, .base 0, rfl⟩

/-! ### `M M` with `M = λx. x (λy. x y f)`, `f` free -/

def X4 (k : Nat) : Term := lam (app (var 0) (lam (app (app (var 1) (var 0)) (var (k+2)))))

inductive V4 : Nat → Term → Prop where
  | base (k) : V4 k (X4 k)
  | val {k u} : V4 (k+1) u → V4 k (lam (app (app u (var 0)) (var (k+1))))

theorem V4.ren {k u} (h : V4 k u) : ∀ r : Nat → Nat, r k = k+1 → V4 (k+1) (BLC.ren r u) := by
  induction h with
  | base k =>
    intro r e
    have : BLC.ren r (X4 k) = X4 (k+1) := by simp [X4, BLC.ren, upr, e]
    rw [this]; exact .base _
  | @val k u _ ih =>
    intro r e
    have : BLC.ren r (lam (app (app u (var 0)) (var (k+1))))
        = lam (app (app (BLC.ren (upr r) u) (var 0)) (var (k+2))) := by simp [BLC.ren, upr, e]
    rw [this]; exact .val (ih (upr r) (by simp [upr, e]))

theorem V4.sub {j u} (h : V4 j u) : ∀ k s, j = k+1 → s (k+1) = var k → V4 k (BLC.sub s u) := by
  induction h with
  | base j =>
    intro k s e es
    subst e
    have : BLC.sub s (X4 (k+1)) = X4 k := by simp [X4, BLC.sub, up, es, BLC.ren]
    rw [this]; exact .base _
  | @val j u _ ih =>
    intro k s e es
    subst e
    have : BLC.sub s (lam (app (app u (var 0)) (var (k+2))))
        = lam (app (app (BLC.sub (up s) u) (var 0)) (var (k+1))) := by simp [BLC.sub, up, es, BLC.ren]
    rw [this]; exact .val (ih (k+1) (up s) rfl (by simp [up, es, BLC.ren]))

theorem open4_not_N : ¬ N (app (X4 0) (X4 0)) := by
  apply not_N_of_step (fun t => ∃ a b l, V4 0 a ∧ V4 0 b ∧ t = List.foldl app (app a b) l)
  · rintro t ⟨a, b, l, ha, hb, rfl⟩
    cases ha with
    | base =>
      have s : hs (app (X4 0) b)
          = some (app b (lam (app (app (BLC.ren Nat.succ b) (var 0)) (var 1)))) := by
        simp [X4, hs, inst, BLC.sub, up, scons, BLC.ren]
      exact ⟨_, ⟨_, _, l, hb, .val (hb.ren Nat.succ rfl), rfl⟩, step1 (hs_foldl l _ _ s)⟩
    | @val _ u hu =>
      have s : hs (app (lam (app (app u (var 0)) (var 1))) b)
          = some (app (app (BLC.sub (scons b var) u) b) (var 0)) := by
        simp [hs, inst, BLC.sub, scons]
      exact ⟨_, ⟨_, _, var 0 :: l, hu.sub 0 _ rfl rfl, hb, rfl⟩, step1 (hs_foldl l _ _ s)⟩
  · exact ⟨_, _, [], .base 0, .base 0, rfl⟩

/-! ### `W W` with `W = λx. λy. y (x (λz. x z))` -/

def X5 : Term := lam (lam (app (var 0) (app (var 1) (lam (app (var 2) (var 0))))))

/-- `W` and its repeated eta expansions, all closed. -/
inductive V5 : Term → Prop where
  | base : V5 X5
  | eta {u} : V5 u → V5 (lam (app u (var 0)))

theorem V5.ren {u} (h : V5 u) : ∀ r, BLC.ren r u = u := by
  induction h with
  | base => intro r; simp [X5, BLC.ren, upr]
  | eta _ ih => intro r; simp [BLC.ren, upr, ih]

theorem V5.sub {u} (h : V5 u) : ∀ s, BLC.sub s u = u := by
  induction h with
  | base => intro s; simp [X5, BLC.sub, up, BLC.ren]
  | eta _ ih => intro s; simp [BLC.sub, up, ih]

theorem open5_not_N : ¬ N (app X5 X5) := by
  apply not_N_of_step (fun t => ∃ a b, V5 a ∧ V5 b ∧ t = app a b)
  · rintro t ⟨a, b, ha, hb, rfl⟩
    cases ha with
    | base =>
      have s : hs (app X5 b) = some (lam (app (var 0) (app b (lam (app b (var 0)))))) := by
        simp [X5, hs, inst, BLC.sub, up, scons, hb.ren]
      have c : Below (app (var 0) (app b (lam (app b (var 0)))))
          (lam (app (var 0) (app b (lam (app b (var 0)))))) := by
        simp [Below, succs, hs]
      have a : Below (app b (lam (app b (var 0)))) (app (var 0) (app b (lam (app b (var 0))))) := by
        simp [Below, succs, hs]
      exact ⟨_, ⟨_, _, hb, .eta hb, rfl⟩, .trans (.single a) (.trans (.single c) (step1 s))⟩
    | @eta u hu =>
      have s : hs (app (lam (app u (var 0))) b) = some (app u b) := by
        simp [hs, inst, BLC.sub, scons, hu.sub]
      exact ⟨_, ⟨_, _, hu, hb, rfl⟩, step1 s⟩
  · exact ⟨_, _, .base, .base, rfl⟩

/-! ### `U U` with `U = λx. x (λy. λz. z (x y))` -/

def X6 : Term := lam (app (var 0) (lam (lam (app (var 0) (app (var 2) (var 1))))))

/-- `U` and the values `λy z. z (u y)`, all closed. -/
inductive V6 : Term → Prop where
  | base : V6 X6
  | val {u} : V6 u → V6 (lam (lam (app (var 0) (app u (var 1)))))

theorem V6.ren {u} (h : V6 u) : ∀ r, BLC.ren r u = u := by
  induction h with
  | base => intro r; simp [X6, BLC.ren, upr]
  | val _ ih => intro r; simp [BLC.ren, upr, ih]

theorem V6.sub {u} (h : V6 u) : ∀ s, BLC.sub s u = u := by
  induction h with
  | base => intro s; simp [X6, BLC.sub, up, BLC.ren]
  | val _ ih => intro s; simp [BLC.sub, up, ih, BLC.ren]

theorem open6_not_N : ¬ N (app X6 X6) := by
  apply not_N_of_step (fun t => ∃ a b, V6 a ∧ V6 b ∧ t = app a b)
  · rintro t ⟨a, b, ha, hb, rfl⟩
    cases ha with
    | base =>
      have s : hs (app X6 b) = some (app b (lam (lam (app (var 0) (app b (var 1)))))) := by
        simp [X6, hs, inst, BLC.sub, up, scons, BLC.ren, hb.ren]
      exact ⟨_, ⟨_, _, hb, .val hb, rfl⟩, step1 s⟩
    | @val u hu =>
      have s : hs (app (lam (lam (app (var 0) (app u (var 1))))) b)
          = some (lam (app (var 0) (app u b))) := by
        simp [hs, inst, BLC.sub, up, scons, hu.sub, hb.ren]
      have c : Below (app (var 0) (app u b)) (lam (app (var 0) (app u b))) := by
        simp [Below, succs, hs]
      have a : Below (app u b) (app (var 0) (app u b)) := by
        simp [Below, succs, hs]
      exact ⟨_, ⟨_, _, hu, hb, rfl⟩, .trans (.single a) (.trans (.single c) (step1 s))⟩
  · exact ⟨_, _, .base, .base, rfl⟩

/-! ### Two programs built on `Z = λx. x (λy. x) (x x)` -/

def Z : Term := lam (app (app (var 0) (lam (var 1))) (app (var 0) (var 0)))

/-- Terms that head reduce to `Z`. -/
inductive HZ : Term → Prop where
  | base : HZ Z
  | k {a} (b) : HZ a → HZ (app (lam (BLC.ren Nat.succ a)) b)

theorem hs_Z (b : Term) : hs (app Z b) = some (app (app b (lam (BLC.ren Nat.succ b))) (app b b)) := by
  simp [Z, hs, inst, BLC.sub, up, scons]

/-- Either two leading terms of `HZ`, or one of them followed by a constant function into `HZ`. -/
def SZ (t : Term) : Prop :=
  ∃ a b l, HZ a ∧ HZ b ∧
    (t = List.foldl app (app a b) l ∨ t = List.foldl app (app a (lam (BLC.ren Nat.succ b))) l)

theorem SZ.step : ∀ t, SZ t → ∃ u, SZ u ∧ Relation.TransGen Below u t := by
  rintro t ⟨a, b, l, ha, hb, rfl | rfl⟩
  · cases ha with
    | @k a' c ha' =>
      exact ⟨_, ⟨_, _, l, ha', hb, .inl rfl⟩, step1 (hs_foldl l _ _ (hs_app (hs_k a' c)))⟩
    | base =>
      exact ⟨_, ⟨b, b, app b b :: l, hb, hb, .inr rfl⟩, step1 (hs_foldl l _ _ (hs_Z b))⟩
  · cases ha with
    | @k a' c ha' =>
      exact ⟨_, ⟨_, _, l, ha', hb, .inr rfl⟩, step1 (hs_foldl l _ _ (hs_app (hs_k a' c)))⟩
    | base =>
      have s1 := hs_Z (lam (BLC.ren Nat.succ b))
      have s2 : hs (app (app (lam (BLC.ren Nat.succ b))
            (lam (BLC.ren Nat.succ (lam (BLC.ren Nat.succ b)))))
            (app (lam (BLC.ren Nat.succ b)) (lam (BLC.ren Nat.succ b))))
          = some (app b (app (lam (BLC.ren Nat.succ b)) (lam (BLC.ren Nat.succ b)))) :=
        hs_app (hs_k _ _)
      exact ⟨_, ⟨b, _, l, hb, .k _ hb, .inl rfl⟩,
        step2 (hs_foldl l _ _ s1) (hs_foldl l _ _ s2)⟩

/-- `Z (Z Z)`, reached from `(λx. x (x x)) Z`: one step gives `Z Z` with two more arguments. -/
theorem open7_not_N : ¬ N (app Z (app Z Z)) := by
  intro k
  have m : SZ (app (app (app Z Z) (lam (BLC.ren Nat.succ (app Z Z)))) (app (app Z Z) (app Z Z))) :=
    ⟨Z, Z, [lam (BLC.ren Nat.succ (app Z Z)), app (app Z Z) (app Z Z)], .base, .base, .inl rfl⟩
  exact not_acc_of_step SZ SZ.step _ (k.acc.transGen.inv (step1 (hs_Z (app Z Z)))) m

/-- `Z Z Z`, reached from `(λx. x x x) Z`. -/
theorem open8_not_N : ¬ N (app (app Z Z) Z) :=
  not_N_of_step SZ SZ.step _ ⟨Z, Z, [Z], .base, .base, .inl rfl⟩

end BLC
