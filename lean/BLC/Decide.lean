import BLC.Head

namespace BLC
open Term

def size : Term → Nat
  | var i => i + 2
  | lam b => size b + 2
  | app f a => size f + size a + 2

/-- One more than the largest free index; 0 means closed. -/
def fvb : Term → Nat
  | var i => i + 1
  | lam b => fvb b - 1
  | app f a => max (fvb f) (fvb a)

theorem fvb_ren (t : Term) : ∀ r m, (∀ i, i < fvb t → r i < m) → fvb (ren r t) ≤ m := by
  induction t with
  | var i => intro r m h; exact h i (Nat.lt_succ_self i)
  | lam b ih =>
    intro r m h
    have : fvb (ren (upr r) b) ≤ m + 1 := by
      apply ih
      intro i hi
      cases i with
      | zero => exact Nat.succ_pos m
      | succ i => exact Nat.succ_lt_succ (h i (by simp only [fvb]; omega))
    simp only [ren, fvb]; omega
  | app f a i1 i2 =>
    intro r m h
    have h1 := i1 r m (fun i hi => h i (by simp only [fvb]; omega))
    have h2 := i2 r m (fun i hi => h i (by simp only [fvb]; omega))
    simp only [ren, fvb]; omega

theorem fvb_sub (t : Term) : ∀ s m, (∀ i, i < fvb t → fvb (s i) ≤ m) → fvb (sub s t) ≤ m := by
  induction t with
  | var i => intro s m h; exact h i (Nat.lt_succ_self i)
  | lam b ih =>
    intro s m h
    have : fvb (sub (up s) b) ≤ m + 1 := by
      apply ih
      intro i hi
      cases i with
      | zero => simp only [up, fvb]; omega
      | succ i =>
        have hs := h i (by simp only [fvb]; omega)
        exact fvb_ren _ _ _ (fun j hj => by simp only [Nat.succ_eq_add_one]; omega)
    simp only [sub, fvb]; omega
  | app f a i1 i2 =>
    intro s m h
    have h1 := i1 s m (fun i hi => h i (by simp only [fvb]; omega))
    have h2 := i2 s m (fun i hi => h i (by simp only [fvb]; omega))
    simp only [sub, fvb]; omega

theorem fvb_inst (b a : Term) : fvb (inst b a) ≤ fvb (app (lam b) a) := by
  apply fvb_sub
  intro i hi
  cases i with
  | zero => simp only [scons, fvb]; omega
  | succ i => simp only [scons, fvb]; omega

/-- Is `app f a` a redex whose contraction is strictly shorter? -/
def shrinks : Term → Term → Bool
  | lam b, a => Nat.blt (size (inst b a)) (size b + size a + 4)
  | _, _ => false

/-- Contract some redex that makes the term strictly shorter, if there is one. -/
def shrink : Term → Option Term
  | var _ => none
  | lam b => (shrink b).map lam
  | app f a =>
    if shrinks f a then
      match f with
      | lam b => some (inst b a)
      | _ => none
    else match shrink f with
      | some g => some (app g a)
      | none => (shrink a).map (app f)

theorem shrink_spec (t : Term) : ∀ u, shrink t = some u → Beta t u ∧ size u < size t ∧ fvb u ≤ fvb t := by
  induction t with
  | var => intro u h; simp [shrink] at h
  | lam b ih =>
    intro u h
    simp only [shrink, Option.map_eq_some_iff] at h
    obtain ⟨g, e, rfl⟩ := h
    obtain ⟨h1, h2, h3⟩ := ih g e
    exact ⟨.lam h1, by simp only [size]; omega, by simp only [fvb]; omega⟩
  | app f a i1 i2 =>
    intro u h
    simp only [shrink] at h
    split at h
    · rename_i c
      split at h
      · rename_i b
        cases h
        simp only [shrinks, Nat.blt_eq] at c
        exact ⟨.root _ _, by simp only [size]; omega, fvb_inst _ _⟩
      · cases h
    · split at h
      · rename_i g e
        cases h
        obtain ⟨h1, h2, h3⟩ := i1 g e
        exact ⟨.fn h1, by simp only [size]; omega, by simp only [fvb]; omega⟩
      · simp only [Option.map_eq_some_iff] at h
        obtain ⟨g, e, rfl⟩ := h
        obtain ⟨h1, h2, h3⟩ := i2 g e
        exact ⟨.arg h1, by simp only [size]; omega, by simp only [fvb]; omega⟩

/- Halting certificate: bounded normal-order evaluation. -/
def chk : Nat → Term → Bool
  | 0, _ => false
  | n+1, t =>
    match hs t with
    | some u => !(bigger 60 u) && chk n u
    | none =>
      match t with
      | var _ => true
      | lam b => chk n b
      | app f a => chk n f && chk n a

theorem neutral_of_hs_none (f : Term) : ∀ a, hs (app f a) = none → Neutral f = true := by
  induction f with
  | var => intros; rfl
  | lam b => intro a h; simp [hs] at h
  | app x y ih _ =>
    intro a h
    simp only [hs, Option.map_eq_none_iff] at h
    exact ih y h

theorem hs_none_of_neutral (f : Term) : Neutral f = true → hs f = none := by
  induction f with
  | var => intro; rfl
  | lam => intro h; simp [Neutral] at h
  | app x y ih _ =>
    intro h
    cases x with
    | var => rfl
    | lam => simp [Neutral] at h
    | app p q => simp only [hs] at ih ⊢; rw [ih h]; rfl

theorem chk_sound (n : Nat) : ∀ t, chk n t = true → N t := by
  induction n with
  | zero => intro t h; simp [chk] at h
  | succ n ih =>
    intro t h
    simp only [chk] at h
    split at h
    · rename_i u e; simp only [Bool.and_eq_true] at h; exact .head e (ih u h.2)
    · rename_i e
      split at h
      · exact .var _
      · exact .lam (ih _ h)
      · simp only [Bool.and_eq_true] at h
        exact .ne (neutral_of_hs_none _ _ e) (ih _ h.1) (ih _ h.2)

/- Divergence certificate: a cycle in the leftmost-evaluation graph. -/
def succs (t : Term) : List Term :=
  match hs t with
  | some u => [u]
  | none =>
    match t with
    | var _ => []
    | lam b => [b]
    | app f a => [f, a]

def Below (u v : Term) : Prop := u ∈ succs v

theorem N.acc {t} (h : N t) : Acc Below t := by
  induction h with
  | var i => exact ⟨_, fun u m => by simp [Below, succs, BLC.hs] at m⟩
  | lam _ ih =>
    refine ⟨_, fun u m => ?_⟩
    simp [Below, succs, BLC.hs] at m; subst m; exact ih
  | @ne f a nf _ _ i1 i2 =>
    refine ⟨_, fun u m => ?_⟩
    have e : BLC.hs (app f a) = none := hs_none_of_neutral (app f a) (by simpa [Neutral] using nf)
    simp [Below, succs, e] at m
    cases m with
    | inl m => subst m; exact i1
    | inr m => subst m; exact i2
  | head e _ ih =>
    refine ⟨_, fun u m => ?_⟩
    simp [Below, succs, e] at m; subst m; exact ih

theorem acc_no_cycle {t : Term} (h : Acc Below t) : ¬ Relation.TransGen Below t t := by
  have h' : Acc (Relation.TransGen Below) t := h.transGen
  clear h
  induction h' with
  | intro x _ ih => intro c; exact ih x c c

def cyc : Nat → List Term → Term → Bool
  | 0, hist, t => hist.contains t
  | n+1, hist, t => hist.contains t || (!(bigger 60 t) && (succs t).any (cyc n (t :: hist)))

theorem cyc_acc {t} (h : Acc Below t) : ∀ n hist, (∀ x, x ∈ hist → Relation.TransGen Below t x) → cyc n hist t = false := by
  induction h with
  | intro t h ih =>
    intro n hist k
    have nm : hist.contains t = false := by
      cases e : hist.contains t with
      | false => rfl
      | true =>
        have m : t ∈ hist := by simpa using e
        exact absurd (k t m) (acc_no_cycle ⟨t, h⟩)
    cases n with
    | zero => exact nm
    | succ n =>
      simp only [cyc, nm, Bool.false_or, Bool.and_eq_false_imp, List.any_eq_false]
      intro _ u m
      rw [ih u m n (t :: hist)]
      · simp
      intro x mx
      cases List.mem_cons.mp mx with
      | inl e => subst e; exact .single m
      | inr mx => exact .trans (.single m) (k x mx)

theorem cyc_sound (n : Nat) (t : Term) (h : cyc n [] t = true) : ¬ N t := by
  intro k
  rw [cyc_acc k.acc n [] (by simp)] at h
  cases h

theorem N.succ {t u} (h : N t) (m : u ∈ succs t) : N u := by
  cases h with
  | var => simp [succs, BLC.hs] at m
  | lam h => simp [succs, BLC.hs] at m; subst m; exact h
  | @ne f a nf h1 h2 =>
    have e : BLC.hs (app f a) = none := hs_none_of_neutral (app f a) (by simpa [Neutral] using nf)
    simp [succs, e] at m
    cases m with
    | inl m => subst m; exact h1
    | inr m => subst m; exact h2
  | head e h =>
    simp [succs, e] at m; subst m; exact h

/-- Walk the leftmost-evaluation graph looking for a head loop. -/
def walk (L : Nat) : Nat → Term → Bool
  | 0, t => hloop L [] t
  | n+1, t => hloop L [] t || (!(bigger 60 t) && (succs t).any (walk L n))

theorem walk_sound (L n : Nat) : ∀ t, walk L n t = true → ¬ N t := by
  induction n with
  | zero => intro t h; exact hloop_not_N _ _ h
  | succ n ih =>
    intro t h k
    simp only [walk, Bool.or_eq_true, Bool.and_eq_true, List.any_eq_true] at h
    cases h with
    | inl h => exact hloop_not_N _ _ h k
    | inr h =>
      obtain ⟨_, u, m, w⟩ := h
      exact ih u w (k.succ m)

/-- The verdict: `true` means "no beta-normal form". `F` is the evaluation budget. -/
def dv (F : Nat) : Nat → Term → Bool
  | 0, _ => false
  | g+1, t =>
    match shrink t with
    | some u => dv F g u
    | none =>
      match hs t with
      | some _ => !(chk F t)
      | none =>
        match t with
        | var _ => false
        | lam b => dv F g b
        | app f a => dv F g f || dv F g a

def diverges (F : Nat) (t : Term) : Bool := dv F (size t) t

/-- The only thing the kernel has to check on a term with a non-shrinking head redex. -/
def good (F D : Nat) (t : Term) : Bool :=
  match hs t with
  | some _ => chk F t || walk F D t || cyc D [] t
  | none => true

/-- Enumerate, without building lists, the terms of size `n` in context `d` with no shrinking redex. -/
def all : Nat → Nat → Nat → (Term → Bool) → Bool
  | 0, _, _, _ => false
  | g+1, n, d, p =>
    (if Nat.ble 2 n && Nat.blt (n - 2) d then p (var (n - 2)) else true) &&
    (if Nat.ble 4 n then
      all g (n - 2) d.succ (fun b => p (lam b)) &&
      (List.range (n - 5)).all (fun k =>
        all g (k + 2) d (fun f => all g (n - 4 - k) d (fun a => shrinks f a || p (app f a))))
     else true)

theorem two_le_size (t : Term) : 2 ≤ size t := by
  induction t <;> simp only [size] <;> omega

theorem all_complete (g : Nat) : ∀ n d p, all g n d p = true →
    ∀ t, size t = n → fvb t ≤ d → shrink t = none → p t = true := by
  induction g with
  | zero => intro n d p h; simp [all] at h
  | succ g ih =>
    intro n d p h t hn hd hs
    simp only [all, Bool.and_eq_true] at h
    obtain ⟨hv, hr⟩ := h
    cases t with
    | var i =>
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 2 n = true ∧ Nat.blt (n - 2) d = true := by
        simp only [Nat.ble_eq, Nat.blt_eq]; omega
      rw [if_pos c] at hv
      have : n - 2 = i := by omega
      rwa [this] at hv
    | lam b =>
      have := two_le_size b
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 4 n = true := by simp only [Nat.ble_eq]; omega
      rw [if_pos c, Bool.and_eq_true] at hr
      refine ih _ _ _ hr.1 b (by omega) (by omega) ?_
      simpa [shrink] using hs
    | app f a =>
      have := two_le_size f
      have := two_le_size a
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 4 n = true := by simp only [Nat.ble_eq]; omega
      rw [if_pos c, Bool.and_eq_true] at hr
      have parts : shrinks f a = false ∧ shrink f = none ∧ shrink a = none := by
        simp only [shrink] at hs
        split at hs
        · rename_i c
          split at hs
          · cases hs
          · rename_i nl
            cases f with
            | lam b => exact absurd rfl (nl b)
            | var => simp [shrinks] at c
            | app => simp [shrinks] at c
        · rename_i c
          split at hs
          · cases hs
          · rename_i e
            simp only [Option.map_eq_none_iff] at hs
            exact ⟨by simpa using c, e, hs⟩
      have hk := List.all_eq_true.mp hr.2 (size f - 2) (List.mem_range.mpr (by omega))
      have h1 := ih _ _ _ hk f (by omega) (by omega) parts.2.1
      have h2 := ih _ _ _ h1 a (by omega) (by omega) parts.2.2
      simpa [parts.1] using h2

/-- Kernel obligation for one bit length `n` under total bound `B`. -/
def checkLen (F D B n : Nat) : Bool := all (n + 1) n ((B - n) / 2) (good F D)

theorem classification (F D B : Nat) (H : ∀ n, n ≤ B → checkLen F D B n = true) :
    ∀ t, size t + 2 * fvb t ≤ B → (diverges F t = true ↔ ¬ WN t) := by
  have main : ∀ g t, size t ≤ g → size t + 2 * fvb t ≤ B → (dv F g t = true ↔ ¬ N t) := by
    intro g
    induction g with
    | zero => intro t h; have := two_le_size t; omega
    | succ g ih =>
      intro t hg hB
      simp only [dv]
      split
      · rename_i u e
        obtain ⟨b, hs, hf⟩ := shrink_spec t u e
        rw [ih u (by omega) (by omega)]
        have : N t ↔ N u := by
          rw [← wn_iff_N, ← wn_iff_N]; exact WN.beta_iff b
        rw [this]
      · rename_i e
        split
        · rename_i u eh
          have c := all_complete _ _ _ _ (H (size t) (by omega)) t rfl (by omega) e
          simp only [good, eh, Bool.or_eq_true, or_assoc] at c
          cases k : chk F t with
          | true => simp [chk_sound F t k]
          | false =>
            simp only [k, Bool.false_eq_true, false_or] at c
            cases c with
            | inl c => simp [walk_sound F D t c]
            | inr c => simp [cyc_sound D t c]
        · rename_i eh
          split
          · simp [N.var]
          · rename_i b
            simp only [size] at hg hB
            simp only [fvb] at hB
            rw [ih b (by omega) (by omega)]
            have : N (lam b) ↔ N b := ⟨(fun h => by
              cases h with
              | lam h => exact h
              | head e => simp [BLC.hs] at e), N.lam⟩
            rw [this]
          · rename_i f a
            simp only [size] at hg hB
            simp only [fvb] at hB
            have nf := neutral_of_hs_none f a eh
            have : N (app f a) ↔ N f ∧ N a := ⟨(fun h => by
              cases h with
              | ne _ h1 h2 => exact ⟨h1, h2⟩
              | head e => rw [eh] at e; cases e), fun h => N.ne nf h.1 h.2⟩
            rw [this, Bool.or_eq_true, ih f (by omega) (by omega), ih a (by omega) (by omega)]
            exact Classical.not_and_iff_not_or_not.symm
  intro t hB
  rw [wn_iff_N]
  exact main _ t (Nat.le_refl _) hB

end BLC
