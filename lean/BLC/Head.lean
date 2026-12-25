import BLC.Core

/-! Head-reduction loops: a head reduct that exposes an instance of an earlier term never normalizes. -/
namespace BLC
open Term

/-- Head reduction, also under head lambdas. -/
def hh : Term → Option Term
  | lam b => (hh b).map lam
  | var _ => none
  | app f a => hs (app f a)

/-- Head normalization in exactly `n` steps. -/
inductive H : Nat → Term → Prop where
  | done {t} : hh t = none → H 0 t
  | step {t u n} : hh t = some u → H n u → H (n+1) t

theorem H.det {n t} (h : H n t) : ∀ {m}, H m t → n = m := by
  induction h with
  | done e =>
    intro m k; cases k with
    | done => rfl
    | step e' _ => rw [e] at e'; cases e'
  | step e _ ih =>
    intro m k; cases k with
    | done e' => rw [e] at e'; cases e'
    | step e' k => rw [e] at e'; cases e'; rw [ih k]

theorem hh_sub (t : Term) : ∀ s u, hh t = some u → hh (sub s t) = some (sub s u) := by
  induction t with
  | var => intro s u h; simp [hh] at h
  | lam b ih =>
    intro s u h
    simp only [hh, Option.map_eq_some_iff] at h
    obtain ⟨v, e, rfl⟩ := h
    simp [sub, hh, ih (up s) v e]
  | app f a =>
    intro s u h
    have := hs_sub s (show hs (app f a) = some u from h)
    simpa [sub, hh] using this

theorem H.of_sub {n x} (h : H n x) : ∀ t s, x = sub s t → ∃ m, m ≤ n ∧ H m t := by
  induction h with
  | done e =>
    intro t s q; subst q
    cases k : hh t with
    | none => exact ⟨0, Nat.le_refl _, .done k⟩
    | some u => rw [hh_sub t s u k] at e; cases e
  | step e _ ih =>
    intro t s q; subst q
    cases k : hh t with
    | none => exact ⟨0, Nat.zero_le _, .done k⟩
    | some u =>
      rw [hh_sub t s u k] at e; cases e
      obtain ⟨m, le, hm⟩ := ih u s rfl
      exact ⟨m+1, Nat.succ_le_succ le, .step k hm⟩

theorem H.lam_iff {n b} : H n (lam b) ↔ H n b := by
  constructor
  · intro h
    generalize e : Term.lam b = t at h
    induction h generalizing b with
    | done d =>
      subst e
      simp only [hh, Option.map_eq_none_iff] at d
      exact .done d
    | step d _ ih =>
      subst e
      simp only [hh, Option.map_eq_some_iff] at d
      obtain ⟨v, ev, q⟩ := d
      exact .step ev (ih q)
  · intro h
    induction h with
    | done d => exact .done (by simp [hh, d])
    | step d _ ih => exact .step (by simp [hh, d]) ih

theorem H.fn {n x} (h : H n x) : ∀ f a, x = app f a → ∃ m, m ≤ n ∧ H m f := by
  induction h with
  | done e =>
    intro f a q; subst q
    cases f with
    | var => exact ⟨0, Nat.le_refl _, .done rfl⟩
    | lam b => simp [hh, hs] at e
    | app p r =>
      simp only [hh, hs] at e
      exact ⟨0, Nat.le_refl _, .done (by simpa [hh] using Option.map_eq_none_iff.mp e)⟩
  | @step t u n e k ih =>
    intro f a q; subst q
    cases f with
    | var => exact ⟨0, Nat.zero_le _, .done rfl⟩
    | lam b =>
      simp [hh, hs] at e; subst e
      obtain ⟨m, le, hm⟩ := k.of_sub b _ rfl
      exact ⟨m, Nat.le_succ_of_le le, H.lam_iff.mpr hm⟩
    | app p r =>
      cases d : hs (app p r) with
      | none => exact ⟨0, Nat.zero_le _, .done d⟩
      | some g =>
        have : hs (app (app p r) a) = some (app g a) := hs_app d
        simp only [hh] at e; rw [this] at e; cases e
        obtain ⟨m, le, hm⟩ := ih g a rfl
        exact ⟨m+1, Nat.succ_le_succ le, .step d hm⟩

theorem N.head_normalizes {t} (h : N t) : ∃ n, H n t := by
  induction h with
  | var => exact ⟨0, .done rfl⟩
  | lam _ ih =>
    obtain ⟨n, h⟩ := ih
    exact ⟨n, H.lam_iff.mpr h⟩
  | @ne f a nf _ _ _ _ =>
    have : hs (app f a) = none := by
      have q : Neutral (app f a) = true := nf
      revert q
      generalize app f a = x
      induction x with
      | var => intro; rfl
      | lam => intro h; simp [Neutral] at h
      | app x y ih _ =>
        intro h
        cases x with
        | var => rfl
        | lam => simp [Neutral] at h
        | app p r => simp only [hs] at ih ⊢; rw [ih h]; rfl
    exact ⟨0, .done this⟩
  | @head t u e _ ih =>
    obtain ⟨n, h⟩ := ih
    refine ⟨n+1, .step ?_ h⟩
    cases t with
    | var => simp [hs] at e
    | lam => simp [hs] at e
    | app => exact e

/-- The term and everything on its head spine. -/
def spine : Term → List Term
  | var i => [var i]
  | lam b => lam b :: spine b
  | app f a => app f a :: spine f

theorem spine_le (t : Term) : ∀ x, x ∈ spine t → ∀ n, H n t → ∃ m, m ≤ n ∧ H m x := by
  induction t with
  | var => intro x m n h; simp [spine] at m; subst m; exact ⟨n, Nat.le_refl _, h⟩
  | lam b ih =>
    intro x m n h
    simp only [spine, List.mem_cons] at m
    cases m with
    | inl e => subst e; exact ⟨n, Nat.le_refl _, h⟩
    | inr m => exact ih x m n (H.lam_iff.mp h)
  | app f a ih _ =>
    intro x m n h
    simp only [spine, List.mem_cons] at m
    cases m with
    | inl e => subst e; exact ⟨n, Nat.le_refl _, h⟩
    | inr m =>
      obtain ⟨k, le, hk⟩ := h.fn f a rfl
      obtain ⟨j, le', hj⟩ := ih x m k hk
      exact ⟨j, Nat.le_trans le' le, hj⟩

/- Matching: guess a substitution; soundness comes from re-applying it. -/
def unshift (k : Nat) : Nat → Term → Term
  | c, var i => if i < c then var i else var (i - k)
  | c, lam b => lam (unshift k (c+1) b)
  | c, app f a => app (unshift k c f) (unshift k c a)

def binds : Nat → Term → Term → List (Nat × Term) → List (Nat × Term)
  | k, var i, x, acc => if i < k then acc else (i - k, unshift k 0 x) :: acc
  | k, lam b, lam c, acc => binds (k+1) b c acc
  | k, app f a, app g b, acc => binds k f g (binds k a b acc)
  | _, _, _, acc => acc

def lookup (l : List (Nat × Term)) (i : Nat) : Term :=
  match l.find? (fun p => Nat.beq p.1 i) with
  | some p => p.2
  | none => var i

def isInstance (h x : Term) : Bool := decide (sub (lookup (binds 0 h x [])) h = x)

def bigger : Nat → Term → Bool
  | 0, _ => true
  | _+1, var _ => false
  | n+1, lam b => bigger n b
  | n+1, app f a => bigger n f || bigger n a

def hloop : Nat → List Term → Term → Bool
  | 0, _, _ => false
  | n+1, hist, t =>
    (spine t).any (fun x => hist.any (fun h => isInstance h x)) ||
    match hh t with
    | some u => !(bigger 60 u) && hloop n (t :: hist) u
    | none => false

theorem hloop_sound (f : Nat) : ∀ hist t, hloop f hist t = true → ∀ n, H n t →
    (∀ h, h ∈ hist → ∃ k, n < k ∧ H k h) → False := by
  induction f with
  | zero => intro hist t h; simp [hloop] at h
  | succ f ih =>
    intro hist t h n ht old
    simp only [hloop, Bool.or_eq_true] at h
    cases h with
    | inl h =>
      obtain ⟨x, mx, h⟩ := List.any_eq_true.mp h
      obtain ⟨y, my, h⟩ := List.any_eq_true.mp h
      have e : sub (lookup (binds 0 y x [])) y = x := of_decide_eq_true h
      obtain ⟨m, le, hm⟩ := spine_le t x mx n ht
      obtain ⟨j, le', hj⟩ := hm.of_sub y _ e.symm
      obtain ⟨k, lt, hk⟩ := old y my
      have := hk.det hj
      omega
    | inr h =>
      split at h
      · rename_i u e
        simp only [Bool.and_eq_true] at h
        cases ht with
        | done d => rw [e] at d; cases d
        | @step _ v n' d hv =>
          rw [e] at d; cases d
          refine ih _ _ h.2 _ hv ?_
          intro y my
          cases List.mem_cons.mp my with
          | inl q => subst q; exact ⟨n'+1, Nat.lt_succ_self _, .step e hv⟩
          | inr my =>
            obtain ⟨k, lt, hk⟩ := old y my
            exact ⟨k, by omega, hk⟩
      · cases h

theorem hloop_not_N (f : Nat) (t : Term) (h : hloop f [] t = true) : ¬ N t := by
  intro k
  obtain ⟨n, hn⟩ := k.head_normalizes
  exact hloop_sound f [] t h n hn (by simp)

end BLC
