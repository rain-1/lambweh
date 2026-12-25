import BLC.Decide
import BLC.Par

/-! Two open terms reach a free head variable for ever: they have head normal forms, so only the
full normal-order order `Below` (which enters the arguments of a variable) shows divergence. -/
namespace BLC
open Term

theorem below_hs {t u : Term} (h : hs t = some u) : Below u t := by simp [Below, succs, h]

/-! ### `X X` with `X = λa. y (a (λb. a b))` -/

/-- `X`, with the free variable `y` at index `k`. -/
def X1 (k : Nat) : Term := lam (app (var (k+1)) (app (var 0) (lam (app (var 1) (var 0)))))

/-- `X` and its repeated eta expansions. -/
inductive V1 : Nat → Term → Prop where
  | base (k) : V1 k (X1 k)
  | eta {k u} : V1 (k+1) u → V1 k (lam (app u (var 0)))

theorem V1.ren {k u} (h : V1 k u) : ∀ r : Nat → Nat, r k = k+1 → V1 (k+1) (BLC.ren r u) := by
  induction h with
  | base k =>
    intro r e
    have : BLC.ren r (X1 k) = X1 (k+1) := by simp [X1, BLC.ren, upr, e]
    rw [this]; exact .base _
  | eta _ ih =>
    intro r e
    exact .eta (ih (upr r) (by simp [upr, e]))

theorem V1.sub {j u} (h : V1 j u) : ∀ k s, j = k+1 → s (k+1) = var k → V1 k (BLC.sub s u) := by
  induction h with
  | base j =>
    intro k s e es
    subst e
    have : BLC.sub s (X1 (k+1)) = X1 k := by simp [X1, BLC.sub, up, es, BLC.ren]
    rw [this]; exact .base _
  | @eta j u _ ih =>
    intro k s e es
    subst e
    exact .eta (ih (k+1) (up s) rfl (by simp [up, es, BLC.ren]))

theorem V1.diverges : ∀ t, Acc (Relation.TransGen Below) t → ∀ v w, V1 0 v → V1 0 w → t = app v w → False := by
  intro t h
  induction h with
  | intro t _ ih =>
    intro v w hv hw e
    subst e
    cases hv with
    | base =>
      have s : hs (app (X1 0) w) = some (app (var 0) (app w (lam (app (BLC.ren Nat.succ w) (var 0))))) := by
        simp [X1, hs, inst, BLC.sub, up, scons]
      have a : Below (app w (lam (app (BLC.ren Nat.succ w) (var 0))))
          (app (var 0) (app w (lam (app (BLC.ren Nat.succ w) (var 0))))) := by
        simp [Below, succs, hs]
      exact ih _ (.trans (.single a) (.single (below_hs s))) _ _ hw (.eta (hw.ren Nat.succ rfl)) rfl
    | @eta _ u hu =>
      have s : hs (app (lam (app u (var 0))) w) = some (app (BLC.sub (scons w var) u) w) := by
        simp [hs, inst, BLC.sub, scons]
      exact ih _ (.single (below_hs s)) _ _ (hu.sub 0 _ rfl rfl) hw rfl

theorem open1_not_N : ¬ N (app (X1 0) (X1 0)) :=
  fun k => V1.diverges _ k.acc.transGen _ _ (.base 0) (.base 0) rfl

/-! ### `X X` with `X = λa. a y (a (λb. a))` -/

def X2 : Term := lam (app (app (var 0) (var 1)) (app (var 0) (lam (var 1))))

/-- Terms that head reduce to `X`. -/
inductive A2 : Term → Prop where
  | base : A2 X2
  | k {a} (b) : A2 a → A2 (app (lam (BLC.ren Nat.succ a)) b)

theorem inst_lift (a b : Term) : inst (BLC.ren Nat.succ a) b = a := by
  show BLC.sub (scons b var) (BLC.ren Nat.succ a) = a
  rw [sub_ren]; exact sub_var a

theorem hs_k (a b : Term) : hs (app (lam (BLC.ren Nat.succ a)) b) = some a := by
  simp only [hs, inst_lift]

theorem A2.reach {b} (h : A2 b) (z : Term) : Relation.TransGen Below z (app (app b (var 0)) z) := by
  induction h with
  | base =>
    have s : hs (app X2 (var 0)) = some (app (app (var 0) (var 0)) (app (var 0) (lam (var 1)))) := by
      simp [X2, hs, inst, BLC.sub, up, scons, BLC.ren]
    have a : Below z (app (app (app (var 0) (var 0)) (app (var 0) (lam (var 1)))) z) := by
      simp [Below, succs, hs]
    exact .trans (.single a) (.single (below_hs (hs_app s)))
  | k c _ ih => exact .trans ih (.single (below_hs (hs_app (hs_app (hs_k _ c)))))

theorem A2.diverges : ∀ t, Acc (Relation.TransGen Below) t → ∀ a b, A2 a →
    (A2 b ∨ ∃ c, A2 c ∧ b = lam (BLC.ren Nat.succ c)) → t = app a b → False := by
  intro t h
  induction h with
  | intro t _ ih =>
    intro a b ha hb e
    subst e
    cases ha with
    | @k a' c ha' =>
      exact ih _ (.single (below_hs (hs_app (hs_k a' c)))) _ _ ha' hb rfl
    | base =>
      have s : hs (app X2 b) = some (app (app b (var 0)) (app b (lam (BLC.ren Nat.succ b)))) := by
        simp [X2, hs, inst, BLC.sub, up, scons]
      rcases hb with hb | ⟨c, hc, e⟩
      · exact ih _ (.trans (hb.reach _) (.single (below_hs s))) _ _ hb (.inr ⟨b, hb, rfl⟩) rfl
      · have s2 : hs (app (app b (var 0)) (app b (lam (BLC.ren Nat.succ b))))
            = some (app c (app b (lam (BLC.ren Nat.succ b)))) :=
          hs_app (by rw [e]; exact hs_k c _)
        have hz : A2 (app b (lam (BLC.ren Nat.succ b))) := by
          have q := A2.k (lam (BLC.ren Nat.succ b)) hc
          rw [← e] at q; exact q
        exact ih _ (.trans (.single (below_hs s2)) (.single (below_hs s))) _ _ hc (.inl hz) rfl

theorem open2_not_N : ¬ N (app X2 X2) :=
  fun k => A2.diverges _ k.acc.transGen _ _ .base (.inl .base) rfl

end BLC

