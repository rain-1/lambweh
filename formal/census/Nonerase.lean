import BLC.Core

/-! Non-erasing lambda terms. A leftmost normalization derivation gives a bound
on the length of *every* beta sequence, including reductions under lambdas. -/
namespace BLC

open Term

def uses : Term → Nat → Bool
  | var j, i => j == i
  | lam b, i => uses b (i+1)
  | app f a, i => uses f i || uses a i

def nonErase : Term → Bool
  | var _ => true
  | lam b => uses b 0 && nonErase b
  | app f a => nonErase f && nonErase a

private theorem uses_ren {t i} (h : uses t i = true) (r) : uses (ren r t) (r i) = true := by
  induction t generalizing i r with
  | var j => simp [uses] at h; simp [ren, uses, h]
  | lam b ih => exact ih h (upr r)
  | app f a ihf iha =>
    simp only [uses, ren, Bool.or_eq_true] at h ⊢
    exact h.imp (fun k => ihf k _) (fun k => iha k _)

private theorem uses_sub {t i j s} (h : uses t i = true) (k : uses (s i) j = true) :
    uses (sub s t) j = true := by
  induction t generalizing i j s with
  | var l => simp [uses] at h; simp [sub, h, k]
  | lam b ih => exact ih (i := i+1) (s := up s) h (uses_ren k Nat.succ)
  | app f a ihf iha =>
    simp only [uses, sub, Bool.or_eq_true] at h ⊢
    exact h.imp (fun q => ihf q k) (fun q => iha q k)

private theorem ne_ren {t} (h : nonErase t = true) (r) : nonErase (ren r t) = true := by
  induction t generalizing r with
  | var i => rfl
  | lam b ih =>
    simp only [nonErase, ren, Bool.and_eq_true] at h ⊢
    exact ⟨uses_ren h.1 (upr r), ih h.2 _⟩
  | app f a ihf iha =>
    simp only [nonErase, ren, Bool.and_eq_true] at h ⊢
    exact ⟨ihf h.1 _, iha h.2 _⟩

private theorem ne_sub {t s} (h : nonErase t = true) (k : ∀ i, nonErase (s i) = true) :
    nonErase (sub s t) = true := by
  induction t generalizing s with
  | var i => exact k i
  | lam b ih =>
    simp only [nonErase, sub, Bool.and_eq_true] at h ⊢
    refine ⟨uses_sub (s := up s) h.1 rfl, ih h.2 ?_⟩
    intro i
    cases i with
    | zero => rfl
    | succ i => exact ne_ren (k i) _
  | app f a ihf iha =>
    simp only [nonErase, sub, Bool.and_eq_true] at h ⊢
    exact ⟨ihf h.1 k, iha h.2 k⟩

private theorem uses_beta {t u} (p : Beta t u) (h : nonErase t = true) {i}
    (k : uses t i = true) : uses u i = true := by
  induction p generalizing i with
  | root b a =>
    simp only [nonErase, Bool.and_eq_true, uses, Bool.or_eq_true] at h k
    rcases k with k | k
    · exact uses_sub (s := scons a var) k (by simp [scons, uses])
    · exact uses_sub (s := scons a var) h.1.1 k
  | lam _ ih =>
    simp only [nonErase, Bool.and_eq_true] at h
    exact ih h.2 k
  | fn _ ih =>
    simp only [nonErase, Bool.and_eq_true, uses, Bool.or_eq_true] at h k ⊢
    exact k.imp (ih h.1) id
  | arg _ ih =>
    simp only [nonErase, Bool.and_eq_true, uses, Bool.or_eq_true] at h k ⊢
    exact k.imp id (ih h.2)

theorem nonErase_beta {t u} (p : Beta t u) (h : nonErase t = true) : nonErase u = true := by
  induction p with
  | root b a =>
    simp only [nonErase, Bool.and_eq_true] at h
    exact ne_sub h.1.2 (fun i => match i with | 0 => h.2 | _+1 => rfl)
  | lam b ih =>
    simp only [nonErase, Bool.and_eq_true] at h ⊢
    exact ⟨uses_beta b h.2 h.1, ih h.2⟩
  | fn _ ih =>
    simp only [nonErase, Bool.and_eq_true] at h ⊢
    exact ⟨ih h.1, h.2⟩
  | arg _ ih =>
    simp only [nonErase, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, ih h.2⟩

private theorem sub_beta {t u} (p : Beta t u) (s) : Beta (sub s t) (sub s u) := by
  induction p generalizing s with
  | root b a => rw [sub_inst]; exact .root _ _
  | lam _ ih => exact .lam (ih _)
  | fn _ ih => exact .fn (ih _)
  | arg _ ih => exact .arg (ih _)

private def Plus (t u : Term) : Prop := ∃ v, Beta t v ∧ Red v u

private theorem plus_sub {t s s' i} (h : uses t i = true) (k : Beta (s i) (s' i))
    (p : ∀ j, Par (s j) (s' j)) : Plus (sub s t) (sub s' t) := by
  induction t generalizing i s s' with
  | var j =>
    simp [uses] at h
    subst j
    exact ⟨_, k, .refl _⟩
  | lam b ih =>
    have kk : Beta (up s (i+1)) (up s' (i+1)) := by
      simp only [up, ren_eq_sub]
      exact sub_beta k _
    obtain ⟨v, l, r⟩ := ih h kk (Par.up p)
    exact ⟨_, .lam l, r.lam⟩
  | app f a ihf iha =>
    simp only [uses, Bool.or_eq_true] at h
    rcases h with hf | ha
    · obtain ⟨v, l, r⟩ := ihf hf k p
      exact ⟨_, .fn l, r.app ((Par.refl a).sub _ _ p).red⟩
    · obtain ⟨v, l, r⟩ := iha ha k p
      exact ⟨_, .arg l, ((Par.refl f).sub _ _ p).red.app r⟩

/-- Contracting away from the head leaves at least one beta step after
contracting the head. Here the non-erasure condition matters. -/
private theorem project {t u v} (h : hs t = some u) (k : nonErase t = true)
    (p : Beta t v) : v = u ∨ ∃ w, hs v = some w ∧ Plus u w := by
  induction p generalizing u with
  | root b a => left; exact Option.some.inj h
  | lam => simp [hs] at h
  | @fn f g a s ih =>
    simp only [nonErase, Bool.and_eq_true] at k
    cases f with
    | var => cases s
    | lam b =>
      cases s with
      | lam b' =>
        have e : inst b a = u := Option.some.inj h
        subst u
        exact .inr ⟨_, rfl, _, sub_beta b' _, .refl _⟩
    | app x y =>
      cases e : hs (app x y) with
      | none => simp [hs, e] at h
      | some z =>
        rw [hs_app e] at h
        have eq := Option.some.inj h
        subst u
        rcases ih e k.1 with h | ⟨w, hw, q, b, r⟩
        · exact .inl (congrArg (fun t => app t a) h)
        · exact .inr ⟨_, hs_app hw, _, .fn b, r.app (.refl _)⟩
  | @arg f a b s _ =>
    cases f with
    | var => simp [hs] at h
    | lam t =>
      simp only [nonErase, Bool.and_eq_true] at k
      have e : inst t a = u := Option.some.inj h
      subst u
      refine .inr ⟨inst t b, rfl, plus_sub (s := scons a var) (s' := scons b var) k.1.1 s ?_⟩
      intro i
      cases i with
      | zero => exact s.par
      | succ i => exact .var i
    | app x y =>
      cases e : hs (app x y) with
      | none => simp [hs, e] at h
      | some z =>
        rw [hs_app e] at h
        have eq := Option.some.inj h
        subst u
        exact .inr ⟨_, hs_app e, _, .arg s, .refl _⟩

/-- All reduction paths starting at the term take at most n contractions. -/
def Bound : Nat → Term → Prop
  | 0, t => ∀ u, ¬ Beta t u
  | n+1, t => ∀ u, Beta t u → Bound n u

theorem Bound.more {t n} (h : Bound n t) : Bound (n+1) t := by
  induction n generalizing t with
  | zero => exact fun u b => False.elim (h u b)
  | succ n ih => exact fun u b => ih (h u b)

theorem Bound.red {t u n} (h : Bound n t) (r : Red t u) : Bound n u := by
  induction r with
  | refl => exact h
  | step s _ ih => exact ih (h.more _ s)

private theorem Bound.expand {t u n} (k : Bound n u) (h : hs t = some u)
    (e : nonErase t = true) : Bound (n+1) t := by
  induction n generalizing t u with
  | zero =>
    intro v p
    rcases project h e p with rfl | ⟨w, _, q, s, _⟩
    · exact k
    · exact False.elim (k q s)
  | succ n ih =>
    intro v p
    rcases project h e p with rfl | ⟨w, l, q, s, r⟩
    · exact k
    · exact ih ((k q s).red r) l (nonErase_beta p e)

private theorem Bound.lam {t n} (k : Bound n t) : Bound n (lam t) := by
  induction n generalizing t with
  | zero =>
    intro u p
    cases p with
    | lam s => exact k _ s
  | succ n ih =>
    intro u p
    cases p with
    | lam s => exact ih (k _ s)

private theorem Bound.ne {f a n m} (k : Bound n f) (l : Bound m a)
    (e : Neutral f = true) : Bound (n+m) (app f a) := by
  induction n generalizing f a m with
  | zero =>
    rw [Nat.zero_add]
    induction m generalizing a with
    | zero =>
      intro u p
      cases p with
      | root => simp [Neutral] at e
      | fn s => exact k _ s
      | arg s => exact l _ s
    | succ m ih =>
      intro u p
      cases p with
      | root => simp [Neutral] at e
      | fn s => exact False.elim (k _ s)
      | arg s => exact ih (l _ s)
  | succ n ih =>
    rw [Nat.succ_add]
    induction m generalizing a with
    | zero =>
      intro u p
      cases p with
      | root => simp [Neutral] at e
      | fn s => exact ih (k _ s) l (neutral_beta s e)
      | arg s => exact False.elim (l _ s)
    | succ m ih' =>
      intro u p
      cases p with
      | root => simp [Neutral] at e
      | fn s => exact ih (k _ s) l (neutral_beta s e)
      | arg s => exact ih' (l _ s)

theorem WN.bound {t} (h : WN t) (e : nonErase t = true) : ∃ n : Nat, Bound n t := by
  have hn := (wn_iff_N t).mp h
  clear h
  induction hn with
  | var i => exact ⟨0, fun u p => by cases p⟩
  | lam _ ih =>
    simp only [nonErase, Bool.and_eq_true] at e
    obtain ⟨n,k⟩ := ih e.2
    exact ⟨_, k.lam⟩
  | ne nf _ _ ihf iha =>
    simp only [nonErase, Bool.and_eq_true] at e
    obtain ⟨n,k⟩ := ihf e.1
    obtain ⟨m,l⟩ := iha e.2
    exact ⟨_, k.ne l nf⟩
  | head b _ ih =>
    obtain ⟨n,k⟩ := ih (nonErase_beta (hs_beta b) e)
    exact ⟨_, k.expand b e⟩

def SN (t : Term) : Prop := Acc (fun u t => Beta t u) t

theorem Bound.sn {t n} (k : Bound n t) : SN t := by
  induction n generalizing t with
  | zero => exact Acc.intro t (fun u p => False.elim (k _ p))
  | succ n ih => exact Acc.intro t (fun u p => ih (k _ p))

theorem WN.sn {t} (h : WN t) (e : nonErase t = true) : SN t := by
  obtain ⟨_, k⟩ := h.bound e
  exact k.sn


theorem Bound.body {t n} (h : Bound n (Term.lam t)) : Bound n t := by
  induction n generalizing t with
  | zero => exact fun u b => h _ (.lam b)
  | succ n ih => exact fun u b => ih (h _ (.lam b))

theorem Bound.fn {f a n} (h : Bound n (app f a)) : Bound n f := by
  induction n generalizing f with
  | zero => exact fun u b => h _ (.fn b)
  | succ n ih => exact fun u b => ih (h _ (.fn b))

theorem Bound.arg {f a n} (h : Bound n (app f a)) : Bound n a := by
  induction n generalizing a with
  | zero => exact fun u b => h _ (.arg b)
  | succ n ih => exact fun u b => ih (h _ (.arg b))


private theorem lift_beta_ren {t r u} (p : Beta (ren r t) u) :
    ∃ v, Beta t v ∧ u = ren r v := by
  induction t generalizing r u with
  | var i =>
    simp only [ren] at p
    cases p
  | lam b ih =>
    simp only [ren] at p
    cases p with
    | lam q =>
      obtain ⟨v,h,rfl⟩ := ih q
      exact ⟨_, .lam h, rfl⟩
  | app f a ihf iha =>
    simp only [ren] at p
    generalize e : ren r f = g at p
    cases p with
    | root =>
      cases f with
      | var => cases e
      | app => cases e
      | lam b =>
        cases e
        exact ⟨_, .root b a, (ren_inst _ _ _).symm⟩
    | fn q =>
      subst g
      obtain ⟨v,h,rfl⟩ := ihf q
      exact ⟨_, .fn h, rfl⟩
    | arg q =>
      subst g
      obtain ⟨v,h,rfl⟩ := iha q
      exact ⟨_, .arg h, rfl⟩

theorem Bound.ren {t n} (h : Bound n t) (r) : Bound n (BLC.ren r t) := by
  induction n generalizing t with
  | zero =>
    intro u p
    obtain ⟨v,q,rfl⟩ := lift_beta_ren p
    exact h _ q
  | succ n ih =>
    intro u p
    obtain ⟨v,q,rfl⟩ := lift_beta_ren p
    exact ih (h _ q)

end BLC
