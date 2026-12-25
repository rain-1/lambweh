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
    | some u => chk n u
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
    · rename_i u e; exact .head e (ih u h)
    · rename_i e
      split at h
      · exact .var _
      · exact .lam (ih _ h)
      · simp only [Bool.and_eq_true] at h
        exact .ne (neutral_of_hs_none _ _ e) (ih _ h.1) (ih _ h.2)

theorem ren_fix' (a : Term) : ren (fun j => j + 0) a = a := by
  have h : ∀ (t : Term) r, (∀ i, r i = i) → ren r t = t := by
    intro t
    induction t with
    | var i => intro r h; simp [ren, h]
    | lam b ih =>
      intro r h; simp only [ren]; rw [ih]
      intro i; cases i with
      | zero => rfl
      | succ i => simp [upr, h]
    | app f g i j => intro r h; simp only [ren, i r h, j r h]
  exact h a _ (fun _ => rfl)

/- Kernel-friendly evaluator: raw recursors and first-order substitution. -/
noncomputable def kshift (d : Nat) (t : Term) : Nat → Term :=
  Term.rec (motive := fun _ => Nat → Term)
    (fun i c => bif Nat.blt i c then var i else var (Nat.add i d))
    (fun _ r c => lam (r (Nat.succ c)))
    (fun _ _ f a c => app (f c) (a c)) t

noncomputable def ksub (a : Term) (t : Term) : Nat → Term :=
  Term.rec (motive := fun _ => Nat → Term)
    (fun i k => bif Nat.blt i k then var i
      else bif Nat.beq i k then (bif Nat.beq k 0 then a else kshift k a 0) else var (Nat.sub i 1))
    (fun _ r k => lam (r (Nat.succ k)))
    (fun _ _ f g k => app (f k) (g k)) t

theorem kshift_eq (d : Nat) (t : Term) : ∀ c, kshift d t c = ren (fun i => if i < c then i else i + d) t := by
  induction t with
  | var i =>
    intro c
    show (bif Nat.blt i c then var i else var (Nat.add i d)) = var (if i < c then i else i + d)
    by_cases h : i < c
    · have : Nat.blt i c = true := by simpa [Nat.blt_eq] using h
      simp [this, h]
    · have : Nat.blt i c = false := by
        cases e : Nat.blt i c with
        | false => rfl
        | true => exact absurd (by simpa [Nat.blt_eq] using e) h
      simp [this, h]
  | lam b ih =>
    intro c
    show lam (kshift d b (c+1)) = lam (ren (upr fun i => if i < c then i else i + d) b)
    rw [ih]; congr 2; funext i
    cases i with
    | zero => simp [upr]
    | succ i => simp only [upr, Nat.succ_lt_succ_iff]; split <;> omega
  | app f a i j =>
    intro c
    show app (kshift d f c) (kshift d a c) = app _ _
    rw [i, j]

/-- The substitution that `k` binders deep replaces index `k`. -/
def atk (a : Term) : Nat → Nat → Term
  | 0 => scons a var
  | k+1 => up (atk a k)

theorem atk_eq (a : Term) (k : Nat) : ∀ i, atk a k i =
    if i < k then var i else if i = k then ren (fun j => j + k) a else var (i - 1) := by
  induction k with
  | zero =>
    intro i
    cases i with
    | zero => simp [atk, scons]; exact (ren_fix' a).symm
    | succ i => simp [atk, scons]
  | succ k ih =>
    intro i
    cases i with
    | zero => simp [atk, up]
    | succ i =>
      simp only [atk, up, ih, Nat.succ_lt_succ_iff, Nat.add_right_cancel_iff]
      split
      · rfl
      · split
        · rw [ren_ren]; rfl
        · rename_i h1 h2
          simp only [ren]; congr 1; omega

theorem ksub_eq (a : Term) (t : Term) : ∀ k, ksub a t k = sub (atk a k) t := by
  induction t with
  | var i =>
    intro k
    show (bif Nat.blt i k then var i
      else bif Nat.beq i k then (bif Nat.beq k 0 then a else kshift k a 0) else var (Nat.sub i 1)) = atk a k i
    rw [atk_eq]
    by_cases h : i < k
    · have : Nat.blt i k = true := by simpa [Nat.blt_eq] using h
      simp [this, h]
    · have : Nat.blt i k = false := by
        cases e : Nat.blt i k with
        | false => rfl
        | true => exact absurd (by simpa [Nat.blt_eq] using e) h
      simp only [this, Bool.cond_false, h, ite_false]
      by_cases e : i = k
      · subst e
        simp only [Nat.beq_refl, Bool.cond_true, ite_true]
        cases i with
        | zero => exact (ren_fix' a).symm
        | succ i =>
          show kshift (i+1) a 0 = _
          rw [kshift_eq]; simp
      · have : Nat.beq i k = false := by
          cases q : Nat.beq i k with
          | false => rfl
          | true => exact absurd (Nat.eq_of_beq_eq_true q) e
        simp [this, e]
  | lam b ih =>
    intro k
    show lam (ksub a b (k+1)) = lam (sub (up (atk a k)) b)
    rw [ih]; rfl
  | app f g i j =>
    intro k
    show app (ksub a f k) (ksub a g k) = app _ _
    rw [i, j]

theorem ksub_inst (b a : Term) : ksub a b 0 = inst b a := ksub_eq a b 0

/-- Head step of `app f a`. -/
noncomputable def khsa (f : Term) : Term → Option Term :=
  Term.rec (motive := fun _ => Term → Option Term)
    (fun _ _ => none)
    (fun b _ a => some (ksub a b 0))
    (fun _ g ih _ a => Option.rec none (fun r => some (app r a)) (ih g)) f

theorem khsa_eq (f : Term) : ∀ a, khsa f a = hs (app f a) := by
  induction f with
  | var => intro a; rfl
  | lam b => intro a; show some (ksub a b 0) = _; rw [ksub_inst]; rfl
  | app x y ih _ =>
    intro a
    show Option.rec none (fun r => some (app r a)) (khsa x y) = (hs (app x y)).map (fun g => app g a)
    rw [ih y]; cases hs (app x y) <;> rfl

noncomputable def kchk (n : Nat) : Term → Bool :=
  Nat.rec (motive := fun _ => Term → Bool) (fun _ => false)
    (fun _ ih t =>
      Term.rec (motive := fun _ => Bool)
        (fun _ => true)
        (fun b _ => ih b)
        (fun f a _ _ => Option.rec (motive := fun _ => Bool) (ih f && ih a) (fun u => ih u) (khsa f a)) t) n

theorem kchk_eq (n : Nat) : ∀ t, kchk n t = chk n t := by
  induction n with
  | zero => intro t; rfl
  | succ n ih =>
    intro t
    cases t with
    | var => rfl
    | lam b => show kchk n b = chk n b; exact ih b
    | app f a =>
      show Option.rec (motive := fun _ => Bool) (kchk n f && kchk n a) (fun u => kchk n u) (khsa f a) = chk (n+1) (app f a)
      rw [khsa_eq]
      simp only [chk]
      cases hs (app f a) with
      | none => show (kchk n f && kchk n a) = _; rw [ih, ih]
      | some u => show kchk n u = chk n u; exact ih u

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
noncomputable def good (F : Nat) (cert : Term → Bool) (t : Term) : Bool :=
  match hs t with
  | some _ => cert t || kchk F t
  | none => true

noncomputable def ksize (t : Term) : Nat :=
  Term.rec (motive := fun _ => Nat) (fun i => Nat.add i 2) (fun _ r => Nat.add r 2) (fun _ _ f a => Nat.add (Nat.add f a) 2) t

theorem ksize_eq (t : Term) : ksize t = size t := by
  induction t with
  | var => rfl
  | lam b ih => show Nat.add (ksize b) 2 = _; rw [ih]; rfl
  | app f a i j => show Nat.add (Nat.add (ksize f) (ksize a)) 2 = _; rw [i, j]; rfl

noncomputable def kshr (f a : Term) : Bool :=
  Term.rec (motive := fun _ => Bool) (fun _ => false)
    (fun b _ => Nat.blt (ksize (ksub a b 0)) (Nat.add (Nat.add (ksize b) (ksize a)) 4))
    (fun _ _ _ _ => false) f

theorem kshr_eq (f a : Term) : kshr f a = shrinks f a := by
  cases f with
  | var => rfl
  | app => rfl
  | lam b =>
    show Nat.blt (ksize (ksub a b 0)) (Nat.add (Nat.add (ksize b) (ksize a)) 4) = Nat.blt (size (inst b a)) (size b + size a + 4)
    rw [ksub_inst, ksize_eq, ksize_eq, ksize_eq]; rfl

/-- Enumerate, without building lists, the terms of size n in context d with no shrinking redex. -/
noncomputable def all (g : Nat) : Nat → Nat → (Term → Bool) → Bool :=
  Nat.rec (motive := fun _ => Nat → Nat → (Term → Bool) → Bool) (fun _ _ _ => false)
    (fun _ ih n d p =>
      (bif Nat.ble 2 n && Nat.blt (Nat.sub n 2) d then p (var (Nat.sub n 2)) else true) &&
      (bif Nat.ble 4 n then
        ih (Nat.sub n 2) (Nat.succ d) (fun b => p (lam b)) &&
        (List.range (Nat.sub n 5)).all (fun k =>
          ih (Nat.add k 2) d (fun f => ih (Nat.sub (Nat.sub n 4) k) d (fun a => kshr f a || p (app f a))))
       else true)) g

theorem all_succ (g n d p) : all (g+1) n d p =
    ((bif Nat.ble 2 n && Nat.blt (n - 2) d then p (var (n - 2)) else true) &&
    (bif Nat.ble 4 n then
      all g (n - 2) (d+1) (fun b => p (lam b)) &&
      (List.range (n - 5)).all (fun k =>
        all g (k + 2) d (fun f => all g (n - 4 - k) d (fun a => kshr f a || p (app f a))))
     else true)) := rfl

def pl (p : Term → Bool) : Term → Bool := fun b => p (lam b)
noncomputable def pf (g m d : Nat) (p : Term → Bool) : Term → Bool :=
  fun f => all g m d (fun a => kshr f a || p (app f a))
noncomputable def pa (f : Term) (p : Term → Bool) : Term → Bool := fun a => kshr f a || p (app f a)

/- Named unfoldings, so the elaborator never has to run the enumerator to match a goal. -/
theorem of_pl {p : Term → Bool} {t} (h : p (lam t) = true) : pl p t = true := h
theorem of_pf {g m d p t} (h : all g m d (pa t p) = true) : pf g m d p t = true := h
theorem of_pa {f p t} (h : p (app f t) = true) : pa f p t = true := by simp [pa, h]

theorem all_split (g n d : Nat) (p : Term → Bool) (h4 : 4 ≤ n)
    (hv : n - 2 < d → p (var (n - 2)) = true)
    (hl : all g (n - 2) (d+1) (pl p) = true)
    (ha : ∀ k, k < n - 5 → all g (k+2) d (pf g (n-4-k) d p) = true) : all (g+1) n d p = true := by
  rw [all_succ, Bool.and_eq_true]
  have c : Nat.ble 4 n = true := by simp only [Nat.ble_eq]; omega
  refine ⟨?_, ?_⟩
  · cases e : (Nat.ble 2 n && Nat.blt (n - 2) d) with
    | false => rfl
    | true =>
      simp only [Bool.and_eq_true, Nat.blt_eq] at e
      exact hv e.2
  · rw [c, Bool.cond_true, Bool.and_eq_true]
    exact ⟨hl, List.all_eq_true.mpr fun k hk => ha k (List.mem_range.mp hk)⟩

theorem two_le_size (t : Term) : 2 ≤ size t := by
  induction t <;> simp only [size] <;> omega

theorem all_complete (g : Nat) : ∀ n d p, all g n d p = true →
    ∀ t, size t = n → fvb t ≤ d → shrink t = none → p t = true := by
  induction g with
  | zero => intro n d p h; exact absurd h Bool.false_ne_true
  | succ g ih =>
    intro n d p h t hn hd hs
    rw [all_succ, Bool.and_eq_true] at h
    obtain ⟨hv, hr⟩ := h
    cases t with
    | var i =>
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 2 n = true ∧ Nat.blt (n - 2) d = true := by
        simp only [Nat.ble_eq, Nat.blt_eq]; omega
      have c2 : (Nat.ble 2 n && Nat.blt (n - 2) d) = true := by rw [Bool.and_eq_true]; exact c
      rw [c2, Bool.cond_true] at hv
      have : n - 2 = i := by omega
      rwa [this] at hv
    | lam b =>
      have := two_le_size b
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 4 n = true := by simp only [Nat.ble_eq]; omega
      rw [c, Bool.cond_true, Bool.and_eq_true] at hr
      refine ih _ _ _ hr.1 b (by omega) (by omega) ?_
      simpa [shrink] using hs
    | app f a =>
      have := two_le_size f
      have := two_le_size a
      simp only [size] at hn
      simp only [fvb] at hd
      have c : Nat.ble 4 n = true := by simp only [Nat.ble_eq]; omega
      rw [c, Bool.cond_true, Bool.and_eq_true] at hr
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
      rw [kshr_eq, parts.1] at h2; simpa using h2

/-- Kernel obligation for one bit length `n` under total bound `B`. -/
noncomputable def checkLen (F : Nat) (cert : Term → Bool) (B n : Nat) : Bool := all (n + 1) n ((B - n) / 2) (good F cert)

theorem classification (F B : Nat) (cert : Term → Bool) (hc : ∀ t, cert t = true → ¬ N t)
    (H : ∀ n, n ≤ B → checkLen F cert B n = true) :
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
          simp only [good, eh, Bool.or_eq_true] at c
          rw [kchk_eq] at c
          cases k : chk F t with
          | true => simp [chk_sound F t k]
          | false =>
            simp only [k, Bool.false_eq_true, or_false] at c
            simp [hc t c]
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

theorem verdict (F B : Nat) (cert : Term → Bool) (hc : ∀ t, cert t = true → ¬ N t)
    (H : ∀ n, n ≤ B → checkLen F cert B n = true) (t : Term) (h : size t + 2 * fvb t ≤ B) :
    diverges F t = false ↔ WN t := by
  have k := classification F B cert hc H t h
  cases e : diverges F t with
  | false =>
    refine ⟨fun _ => ?_, fun _ => rfl⟩
    exact Classical.byContradiction (fun c => by have := k.mpr c; rw [e] at this; cases this)
  | true => exact ⟨fun q => (by cases q), fun w => absurd w (k.mp e)⟩

end BLC
