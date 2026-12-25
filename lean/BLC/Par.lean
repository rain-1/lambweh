import BLC.Head

/-! Head normalization survives parallel reduction without getting longer, so a loop may simplify
internal redexes between its head steps. -/
namespace BLC
open Term

def isLam : Term → Bool
  | lam _ => true
  | _ => false

theorem hs_of_hh {f} (h : isLam f = false) : hs f = hh f := by
  cases f with
  | var => rfl
  | lam => cases h
  | app => rfl

theorem par_stuck {t u} (p : Par t u) : hh t = none → hh u = none ∧ (isLam u = true → isLam t = true) := by
  induction p with
  | var => intro h; exact ⟨h, id⟩
  | lam _ ih =>
    intro h
    simp only [hh, Option.map_eq_none_iff] at h
    exact ⟨by simp [hh, (ih h).1], fun _ => rfl⟩
  | @app f g a b _ _ ih _ =>
    intro h
    have nl : isLam f = false := by
      cases f with
      | var => rfl
      | app => rfl
      | lam => simp [hh, hs] at h
    have e : hh f = none := by
      cases f with
      | var => rfl
      | lam => cases nl
      | app x y =>
        have : hs (app (app x y) a) = (hs (app x y)).map (fun g => app g a) := rfl
        simp only [hh] at h ⊢
        rw [this, Option.map_eq_none_iff] at h
        exact h
    have ⟨e', l⟩ := ih e
    have nl' : isLam g = false := by
      cases k : isLam g with
      | false => rfl
      | true => rw [l k] at nl; cases nl
    refine ⟨?_, fun k => by cases k⟩
    rw [← hs_of_hh nl'] at e'
    cases g with
    | var => rfl
    | lam => cases nl'
    | app x y =>
      show (hs (app x y)).map (fun g => app g b) = none
      rw [e']; rfl
  | beta => intro h; simp [hh, hs] at h

theorem par_hh {t u} (p : Par t u) : ∀ v, hh t = some v →
    Par v u ∨ ∃ w, hh u = some w ∧ Par v w ∧ (isLam u = true → isLam t = true) := by
  induction p with
  | var => intro v h; simp [hh] at h
  | lam _ ih =>
    intro v h
    simp only [hh, Option.map_eq_some_iff] at h
    obtain ⟨x, e, rfl⟩ := h
    rcases ih x e with p | ⟨w, ew, p, _⟩
    · exact .inl (.lam p)
    · exact .inr ⟨lam w, by simp [hh, ew], .lam p, fun _ => rfl⟩
  | @app f g a b pf pa ih _ =>
    intro v h
    cases hf : isLam f with
    | true =>
      cases f with
      | var => cases hf
      | app => cases hf
      | lam c =>
        cases pf with
        | @lam _ c' pc =>
          simp only [hh, hs, Option.some.injEq] at h
          subst h
          exact .inr ⟨inst c' b, rfl, pc.inst pa, fun k => by cases k⟩
    | false =>
      have q : ∃ x, hh f = some x ∧ v = app x a := by
        cases f with
        | var => simp [hh, hs] at h
        | lam => cases hf
        | app p r =>
          have : hs (app (app p r) a) = (hs (app p r)).map (fun g => app g a) := rfl
          simp only [hh] at h ⊢
          rw [this, Option.map_eq_some_iff] at h
          obtain ⟨x, e, k⟩ := h
          exact ⟨x, e, k.symm⟩
      obtain ⟨x, e, rfl⟩ := q
      rcases ih x e with p | ⟨w, ew, p, l⟩
      · exact .inl (.app p pa)
      · have nl : isLam g = false := by
          cases k : isLam g with
          | false => rfl
          | true => rw [l k] at hf; cases hf
        refine .inr ⟨app w b, ?_, .app p pa, fun k => by cases k⟩
        rw [← hs_of_hh nl] at ew
        cases g with
        | var => simp [hs] at ew
        | lam => cases nl
        | app x y =>
          show (hs (app x y)).map (fun g => app g b) = some (app w b)
          rw [ew]; rfl
  | beta pt pa _ _ =>
    intro v h
    simp only [hh, hs, Option.some.injEq] at h
    subst h
    exact .inl (pt.inst pa)

theorem H.par (n : Nat) : ∀ t u, H n t → Par t u → ∃ m, m ≤ n ∧ H m u := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro t u h p
    cases h with
    | done d => exact ⟨0, Nat.le_refl _, .done (par_stuck p d).1⟩
    | @step _ v k d hv =>
      rcases par_hh p v d with q | ⟨w, ew, q, _⟩
      · obtain ⟨m, le, hm⟩ := ih k (Nat.lt_succ_self _) _ _ hv q
        exact ⟨m, Nat.le_succ_of_le le, hm⟩
      · obtain ⟨m, le, hm⟩ := ih k (Nat.lt_succ_self _) _ _ hv q
        exact ⟨m+1, Nat.succ_le_succ le, .step ew hm⟩

/-- Nodes left in the budget, or none once the term is larger than it. -/
def budget : Term → Nat → Option Nat
  | _, 0 => none
  | var _, n+1 => some n
  | lam b, n+1 => budget b n
  | app f a, n+1 => (budget f n).bind (budget a)

def small (t : Term) : Bool := (budget t 20000).isSome

/-- Up to `d` rounds of contracting every redex present, while the term stays small. -/
def devs : Nat → Term → Term
  | 0, t => t
  | d+1, t => if small t then devs d (dev t) else t

theorem H.devs {n} (d : Nat) : ∀ t, H n t → ∃ m, m ≤ n ∧ H m (BLC.devs d t) := by
  induction d generalizing n with
  | zero => exact fun t h => ⟨n, Nat.le_refl _, h⟩
  | succ d ih =>
    intro t h
    simp only [BLC.devs]
    split
    · obtain ⟨m, le, hm⟩ := H.par n t (dev t) h (Par.refl t).triangle
      obtain ⟨k, le', hk⟩ := ih (dev t) hm
      exact ⟨k, Nat.le_trans le' le, hk⟩
    · exact ⟨n, Nat.le_refl _, h⟩

/-- Like `hloop`, simplifying after every head step. -/
def sloop (d : Nat) : Nat → List Term → Term → Bool
  | 0, _, _ => false
  | n+1, hist, t =>
    (spine t).any (fun x => hist.any (fun h => isInstance h x)) ||
    match hh t with
    | some u => small u && sloop d n (t :: hist) (BLC.devs d u)
    | none => false

theorem sloop_sound (d f : Nat) : ∀ hist t, sloop d f hist t = true → ∀ n, H n t →
    (∀ h, h ∈ hist → ∃ k, n < k ∧ H k h) → False := by
  induction f with
  | zero => intro hist t h; simp [sloop] at h
  | succ f ih =>
    intro hist t h n ht old
    simp only [sloop, Bool.or_eq_true] at h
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
        | @step _ v n' dd hv =>
          rw [e] at dd; cases dd
          obtain ⟨m, le, hm⟩ := hv.devs d
          refine ih _ _ h.2 m hm ?_
          intro y my
          cases List.mem_cons.mp my with
          | inl q => subst q; exact ⟨n'+1, by omega, .step e hv⟩
          | inr my =>
            obtain ⟨k, lt, hk⟩ := old y my
            exact ⟨k, by omega, hk⟩
      · cases h

end BLC

