import Core

/-!
Parallel reduction, and the head-first normalization predicate N.
Adapted from Lambweh lean/BLC/Core.lean at
8760d16826f9338f510091d3fcf26fbbc85cad07, using Church.Beta.T directly.
See Unique.lean for the proof that inst agrees with Church.Beta.sub.
-/
namespace Thirty.Standard
open Church.Beta (T)
open Church.Beta.T
def upr (r : Nat → Nat) : Nat → Nat
  | 0 => 0
  | i+1 => r i + 1

def ren (r : Nat → Nat) : T → T
  | var i => var (r i)
  | lam b => lam (ren (upr r) b)
  | app f a => app (ren r f) (ren r a)

def up (s : Nat → T) : Nat → T
  | 0 => var 0
  | i+1 => ren Nat.succ (s i)

def sub (s : Nat → T) : T → T
  | var i => s i
  | lam b => lam (sub (up s) b)
  | app f a => app (sub s f) (sub s a)

def scons (a : T) (s : Nat → T) : Nat → T
  | 0 => a
  | i+1 => s i

/-- Contract the redex with body \`b\` and argument \`a\`. -/
def inst (b a : T) : T := sub (scons a var) b

/- Substitution algebra. -/
theorem upr_comp (r r' : Nat → Nat) : (fun i => upr r (upr r' i)) = upr (fun i => r (r' i)) := by
  funext i; cases i <;> rfl

theorem ren_ren (t : T) : ∀ r r', ren r (ren r' t) = ren (fun i => r (r' i)) t := by
  induction t with
  | var i => intros; rfl
  | lam b ih => intro r r'; simp only [ren, ih, upr_comp]
  | app f a ihf iha => intro r r'; simp only [ren, ihf, iha]

theorem up_upr (s : Nat → T) (r : Nat → Nat) : (fun i => up s (upr r i)) = up (fun i => s (r i)) := by
  funext i; cases i <;> rfl

theorem sub_ren (t : T) : ∀ s r, sub s (ren r t) = sub (fun i => s (r i)) t := by
  induction t with
  | var i => intros; rfl
  | lam b ih => intro s r; simp only [ren, sub, ih, up_upr]
  | app f a ihf iha => intro s r; simp only [ren, sub, ihf, iha]

theorem up_ren (s : Nat → T) (r : Nat → Nat) :
    (fun i => ren (upr r) (up s i)) = up (fun i => ren r (s i)) := by
  funext i; cases i with
  | zero => rfl
  | succ i => simp only [up, ren_ren]; rfl

theorem ren_sub (t : T) : ∀ s r, ren r (sub s t) = sub (fun i => ren r (s i)) t := by
  induction t with
  | var i => intros; rfl
  | lam b ih => intro s r; simp only [ren, sub, ih, up_ren]
  | app f a ihf iha => intro s r; simp only [ren, sub, ihf, iha]

theorem up_up (s s' : Nat → T) : (fun i => sub (up s) (up s' i)) = up (fun i => sub s (s' i)) := by
  funext i; cases i with
  | zero => rfl
  | succ i => simp only [up, sub_ren, ren_sub]

theorem sub_sub (t : T) : ∀ s s', sub s (sub s' t) = sub (fun i => sub s (s' i)) t := by
  induction t with
  | var i => intros; rfl
  | lam b ih => intro s s'; simp only [sub, ih, up_up]
  | app f a ihf iha => intro s s'; simp only [sub, ihf, iha]

theorem up_var : up var = var := by funext i; cases i <;> rfl

theorem sub_var (t : T) : sub var t = t := by
  induction t with
  | var i => rfl
  | lam b ih => simp only [sub, up_var, ih]
  | app f a ihf iha => simp only [sub, ihf, iha]

theorem ren_inst (r) (b a) : ren r (inst b a) = inst (ren (upr r) b) (ren r a) := by
  simp only [inst, ren_sub, sub_ren]; congr 1; funext i; cases i <;> rfl

theorem sub_inst (s) (b a) : sub s (inst b a) = inst (sub (up s) b) (sub s a) := by
  simp only [inst, sub_sub]; congr 1; funext i; cases i with
  | zero => rfl
  | succ i => simp only [scons, sub, up, sub_ren]; exact (sub_var _).symm

/- Beta reduction anywhere (no eta). -/
inductive Beta : T → T → Prop where
  | root (b a) : Beta (app (lam b) a) (inst b a)
  | lam {t u} : Beta t u → Beta (lam t) (lam u)
  | fn {f g a} : Beta f g → Beta (app f a) (app g a)
  | arg {f a b} : Beta a b → Beta (app f a) (app f b)

inductive Red : T → T → Prop where
  | refl (t) : Red t t
  | step {t u v} : Beta t u → Red u v → Red t v

def Normal (t : T) : Prop := ∀ u, ¬ Beta t u
def WN (t : T) : Prop := ∃ u, Red t u ∧ Normal u

theorem Red.trans {a b c} (h : Red a b) (k : Red b c) : Red a c := by
  induction h with
  | refl => exact k
  | step s _ ih => exact .step s (ih k)
theorem Red.one {a b} (h : Beta a b) : Red a b := .step h (.refl _)
theorem Red.lam {a b} (h : Red a b) : Red (lam a) (lam b) := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step (.lam s) ih
theorem Red.app {f g a b} (h : Red f g) (k : Red a b) : Red (app f a) (app g b) := by
  have h1 : Red (T.app f a) (T.app g a) := by
    induction h with
    | refl => exact .refl _
    | step s _ ih => exact .step (.fn s) ih
  refine h1.trans ?_
  clear h h1
  induction k with
  | refl => exact .refl _
  | step s _ ih => exact .step (.arg s) ih

/- Parallel reduction and confluence (Takahashi). -/
inductive Par : T → T → Prop where
  | var (i) : Par (var i) (var i)
  | lam {t u} : Par t u → Par (lam t) (lam u)
  | app {f g a b} : Par f g → Par a b → Par (app f a) (app g b)
  | beta {t u a b} : Par t u → Par a b → Par (app (lam t) a) (inst u b)

theorem Par.refl : ∀ t, Par t t
  | T.var i => .var i
  | T.lam b => .lam (Par.refl b)
  | T.app f a => .app (Par.refl f) (Par.refl a)

theorem Par.ren {t u} (h : Par t u) : ∀ r, Par (ren r t) (ren r u) := by
  induction h with
  | var i => intro r; exact .var _
  | lam _ ih => intro r; exact .lam (ih _)
  | app _ _ i1 i2 => intro r; exact .app (i1 r) (i2 r)
  | beta _ _ i1 i2 => intro r; rw [ren_inst]; exact .beta (i1 _) (i2 r)

theorem Par.up {s s' : Nat → T} (h : ∀ i, Par (s i) (s' i)) : ∀ i, Par (up s i) (up s' i)
  | 0 => .var 0
  | i+1 => (h i).ren _

theorem Par.sub {t u} (h : Par t u) : ∀ s s', (∀ i, Par (s i) (s' i)) → Par (sub s t) (sub s' u) := by
  induction h with
  | var i => intro s s' k; exact k i
  | lam _ ih => intro s s' k; exact .lam (ih _ _ (Par.up k))
  | app _ _ i1 i2 => intro s s' k; exact .app (i1 _ _ k) (i2 _ _ k)
  | beta _ _ i1 i2 => intro s s' k; rw [sub_inst]; exact .beta (i1 _ _ (Par.up k)) (i2 _ _ k)

theorem Par.inst {t u a b} (h : Par t u) (k : Par a b) : Par (inst t a) (inst u b) :=
  h.sub _ _ (fun i => match i with | 0 => k | i+1 => .var i)

def dev : T → T
  | var i => var i
  | lam b => lam (dev b)
  | app (lam b) a => inst (dev b) (dev a)
  | app f a => app (dev f) (dev a)

theorem Par.triangle {t u} (h : Par t u) : Par u (dev t) := by
  induction h with
  | var i => exact .var i
  | lam _ ih => exact .lam ih
  | @app f g a b h1 _ i1 i2 =>
    cases f with
    | var i => exact .app i1 i2
    | app x y => exact .app i1 i2
    | lam c =>
      cases h1 with
      | lam h1' =>
        cases i1 with
        | lam i1' => exact .beta i1' i2
  | beta _ _ i1 i2 => exact i1.inst i2

theorem Beta.par {t u} (h : Beta t u) : Par t u := by
  induction h with
  | root b a => exact .beta (Par.refl _) (Par.refl _)
  | lam _ ih => exact .lam ih
  | fn _ ih => exact .app ih (Par.refl _)
  | arg _ ih => exact .app (Par.refl _) ih

theorem Par.red {t u} (h : Par t u) : Red t u := by
  induction h with
  | var => exact .refl _
  | lam _ ih => exact ih.lam
  | app _ _ i1 i2 => exact i1.app i2
  | beta _ _ i1 i2 => exact (i1.lam.app i2).trans (.one (.root _ _))

inductive Pars : T → T → Prop where
  | refl (t) : Pars t t
  | step {t u v} : Par t u → Pars u v → Pars t v

theorem Red.pars {t u} (h : Red t u) : Pars t u := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step s.par ih

theorem Pars.strip {t u v} (h : Pars t u) : Par t v → ∃ w, Par u w ∧ Pars v w := by
  induction h generalizing v with
  | refl => intro k; exact ⟨v, k, .refl _⟩
  | step s _ ih =>
    intro k
    obtain ⟨w, h1, h2⟩ := ih s.triangle
    exact ⟨w, h1, .step k.triangle h2⟩

theorem Normal.par_eq {t u} (h : Par t u) : Normal t → u = t := by
  induction h with
  | var => intro; rfl
  | lam _ ih => intro n; rw [ih (fun x s => n _ (.lam s))]
  | app _ _ i1 i2 => intro n; rw [i1 (fun x s => n _ (.fn s)), i2 (fun x s => n _ (.arg s))]
  | beta => intro n; exact absurd (Beta.root _ _) (n _)

theorem WN.back {t u} (h : Beta t u) : WN u → WN t
  | ⟨v, p, n⟩ => ⟨v, .step h p, n⟩

theorem WN.forward {t u} (h : Beta t u) : WN t → WN u := by
  intro ⟨v, p, n⟩
  have key : ∀ {t v}, Pars t v → Normal v → ∀ u, Par t u → Red u v := by
    intro t v ps
    induction ps with
    | refl => intro n u k; rw [Normal.par_eq k n]; exact .refl _
    | step s _ ih => intro n u k; exact (Par.triangle k).red |> fun r => r.trans (ih n _ s.triangle)
  exact ⟨v, key p.pars n u h.par, n⟩

theorem WN.beta_iff {t u} (h : Beta t u) : WN t ↔ WN u := ⟨WN.forward h, WN.back h⟩

/- Leftmost (standard) normalization as an inductive predicate. -/
def Neutral : T → Bool
  | var _ => true
  | lam _ => false
  | app f _ => Neutral f

/-- One head step, if the term's head is a redex. -/
def hs : T → Option T
  | app (lam b) a => some (inst b a)
  | app f a => (hs f).map (fun g => app g a)
  | _ => none

inductive N : T → Prop where
  | var (i) : N (var i)
  | lam {b} : N b → N (lam b)
  | ne {f a} : Neutral f = true → N f → N a → N (app f a)
  | head {t u} : hs t = some u → N u → N t

theorem hs_app {f g a} (h : hs f = some g) : hs (app f a) = some (app g a) := by
  cases f with
  | var i => simp [hs] at h
  | lam b => simp [hs] at h
  | app x y => simp only [hs] at h ⊢; rw [h]; rfl

theorem hs_sub {t u} (s) (h : hs t = some u) : hs (sub s t) = some (sub s u) := by
  induction t generalizing u with
  | var i => simp [hs] at h
  | lam b => simp [hs] at h
  | app f a ih _ =>
    cases f with
    | var i => simp [hs] at h
    | lam b => simp [hs] at h; subst h; simp [sub, hs, sub_inst]
    | app x y =>
      simp only [hs] at h
      cases e : hs (app x y) with
      | none => simp [e] at h
      | some g =>
        simp [e] at h; subst h
        exact hs_app (ih e)

theorem hs_beta {t u} (h : hs t = some u) : Beta t u := by
  induction t generalizing u with
  | var i => simp [hs] at h
  | lam b => simp [hs] at h
  | app f a ih _ =>
    cases f with
    | var i => simp [hs] at h
    | lam b => simp [hs] at h; subst h; exact .root _ _
    | app x y =>
      simp only [hs] at h
      cases e : hs (app x y) with
      | none => simp [e] at h
      | some g => simp [e] at h; subst h; exact .fn (ih e)

theorem neutral_beta {f g} (s : Beta f g) : Neutral f = true → Neutral g = true := by
  induction s with
  | root => intro n; simp [Neutral] at n
  | lam => intro n; simp [Neutral] at n
  | fn _ i => exact i
  | arg => exact id

theorem neutral_red {f g} (h : Red f g) : Neutral f = true → Neutral g = true := by
  induction h with
  | refl => exact id
  | step s _ ih => exact fun n => ih (neutral_beta s n)

theorem neutral_normal_app {f a} (n : Neutral f = true) (hf : Normal f) (ha : Normal a) : Normal (app f a) := by
  intro u s
  cases s with
  | root => simp [Neutral] at n
  | fn s => exact hf _ s
  | arg s => exact ha _ s

theorem N.wn {t} (h : N t) : WN t := by
  induction h with
  | var i => exact ⟨_, .refl _, fun _ s => by cases s⟩
  | lam _ ih =>
    obtain ⟨u, p, n⟩ := ih
    exact ⟨_, p.lam, fun _ s => by cases s with | lam s => exact n _ s⟩
  | ne nf _ _ i1 i2 =>
    obtain ⟨u, p, n⟩ := i1
    obtain ⟨v, q, m⟩ := i2
    exact ⟨_, p.app q, neutral_normal_app (neutral_red p nf) n m⟩
  | head e _ ih => exact ih.back (hs_beta e)

theorem neutral_of_normal (f : T) : ∀ a, Normal (app f a) → Neutral f = true := by
  induction f with
  | var => intros; rfl
  | lam b => intro a n; exact absurd (Beta.root b a) (n _)
  | app x y ih _ => intro a n; exact ih y (fun _ s => n _ (.fn s))

theorem normal_N (t : T) : Normal t → N t := by
  induction t with
  | var i => intro; exact .var i
  | lam b ih => intro n; exact .lam (ih (fun _ s => n _ (.lam s)))
  | app f a ihf iha =>
    intro n
    have nf : Normal f := fun _ s => n _ (.fn s)
    have na : Normal a := fun _ s => n _ (.arg s)
    have : Neutral f = true := neutral_of_normal f a n
    exact .ne this (ihf nf) (iha na)

/- Standardization: N is closed under parallel expansion. -/
inductive HS : T → T → Prop where
  | refl (t) : HS t t
  | step {t u v} : hs t = some u → HS u v → HS t v

inductive Int' : T → T → Prop where
  | var (i) : Int' (var i) (var i)
  | lam {t u} : Par t u → Int' (lam t) (lam u)
  | app {f g a b} : Int' f g → Par a b → Int' (app f a) (app g b)

theorem Int'.par {t u} (h : Int' t u) : Par t u := by
  induction h with
  | var i => exact .var i
  | lam p => exact .lam p
  | app _ p ih => exact .app ih p

theorem HS.trans {a b c} (h : HS a b) (k : HS b c) : HS a c := by
  induction h with
  | refl => exact k
  | step s _ ih => exact .step s (ih k)
theorem HS.app {f g} (h : HS f g) (a) : HS (app f a) (app g a) := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step (hs_app s) ih
theorem HS.sub {t u} (h : HS t u) (s) : HS (sub s t) (sub s u) := by
  induction h with
  | refl => exact .refl _
  | step e _ ih => exact .step (hs_sub s e) ih

def P (t u : T) : Prop := Par t u ∧ ∃ w, HS t w ∧ Int' w u

theorem P.var (i) : P (var i) (var i) := ⟨.var i, _, .refl _, .var i⟩

theorem ren_eq_sub (x : T) : ∀ r, ren r x = sub (fun i => T.var (r i)) x := by
  induction x with
  | var => intros; rfl
  | lam b ih =>
    intro r
    simp only [ren, sub]; rw [ih (upr r)]; congr 2; funext i; cases i <;> rfl
  | app f a i1 i2 => intro r; simp only [ren, sub, i1, i2]

theorem Int'.ren {t u} (h : Int' t u) : ∀ r, Int' (Thirty.Standard.ren r t) (Thirty.Standard.ren r u) := by
  induction h with
  | var i => intro r; exact .var _
  | lam q => intro r; exact .lam (q.ren _)
  | app _ q ih => intro r; exact .app (ih r) (q.ren r)

theorem P.ren {t u} (h : P t u) (r) : P (Thirty.Standard.ren r t) (Thirty.Standard.ren r u) := by
  obtain ⟨p, w, hw, iw⟩ := h
  refine ⟨p.ren r, Thirty.Standard.ren r w, ?_, iw.ren r⟩
  rw [ren_eq_sub, ren_eq_sub]; exact hw.sub _

theorem P.sub {t u} (h : P t u) (s s' : Nat → T) (k : ∀ i, P (s i) (s' i)) : P (sub s t) (sub s' u) := by
  obtain ⟨p, w, hw, iw⟩ := h
  have kp : ∀ i, Par (s i) (s' i) := fun i => (k i).1
  refine ⟨p.sub _ _ kp, ?_⟩
  suffices h : ∃ x, HS (Thirty.Standard.sub s w) x ∧ Int' x (Thirty.Standard.sub s' u) by
    obtain ⟨x, h1, h2⟩ := h
    exact ⟨x, (hw.sub s).trans h1, h2⟩
  clear hw p
  induction iw with
  | var i => exact (k i).2
  | lam q => exact ⟨_, .refl _, .lam (q.sub _ _ (Par.up kp))⟩
  | app _ q ih =>
    obtain ⟨x, h1, h2⟩ := ih
    exact ⟨_, h1.app _, .app h2 (q.sub _ _ kp)⟩

theorem Par.toP {t u} (h : Par t u) : P t u := by
  induction h with
  | var i => exact P.var i
  | lam h _ => exact ⟨.lam h, _, .refl _, .lam h⟩
  | app h1 h2 i1 _ =>
    obtain ⟨_, w, hw, iw⟩ := i1
    exact ⟨.app h1 h2, _, hw.app _, .app iw h2⟩
  | @beta t u a b h1 h2 i1 i2 =>
    have q : P (Thirty.Standard.inst t a) (Thirty.Standard.inst u b) := by
      refine i1.sub _ _ (fun i => ?_)
      cases i with
      | zero => exact i2
      | succ i => exact P.var i
    obtain ⟨_, w, hw, iw⟩ := q
    exact ⟨.beta h1 h2, w, .step rfl hw, iw⟩

theorem HS.N {t u} (h : HS t u) : N u → N t := by
  induction h with
  | refl => exact id
  | step e _ ih => intro n; exact .head e (ih n)

theorem Int'.neutral {t u} (h : Int' t u) : Neutral u = true → Neutral t = true := by
  induction h with
  | var => exact id
  | lam => exact id
  | app _ _ ih => exact ih

theorem Int'.hs {t u u'} (h : Int' t u) (e : hs u = some u') : ∃ t', Thirty.Standard.hs t = some t' ∧ Par t' u' := by
  induction h generalizing u' with
  | var => simp [Thirty.Standard.hs] at e
  | lam => simp [Thirty.Standard.hs] at e
  | @app f g a b i q ih =>
    cases i with
    | var i => simp [Thirty.Standard.hs] at e
    | lam p => simp [Thirty.Standard.hs] at e; subst e; exact ⟨_, rfl, p.inst q⟩
    | @app f1 g1 a1 b1 i1 q1 =>
      simp only [Thirty.Standard.hs] at e
      cases e' : Thirty.Standard.hs (T.app g1 b1) with
      | none => simp [e'] at e
      | some x =>
        simp [e'] at e; subst e
        obtain ⟨y, ey, py⟩ := ih e'
        exact ⟨_, hs_app ey, .app py q⟩

theorem N.expand {u} (h : N u) : ∀ t, Par t u → N t := by
  induction h with
  | var i =>
    intro t p
    obtain ⟨_, w, hw, iw⟩ := p.toP
    cases iw; exact hw.N (.var i)
  | lam _ ih =>
    intro t p
    obtain ⟨_, w, hw, iw⟩ := p.toP
    cases iw with
    | lam q => exact hw.N (.lam (ih _ q))
  | ne nf _ _ i1 i2 =>
    intro t p
    obtain ⟨_, w, hw, iw⟩ := p.toP
    cases iw with
    | app i q => exact hw.N (.ne (i.neutral nf) (i1 _ i.par) (i2 _ q))
  | head e _ ih =>
    intro t p
    obtain ⟨_, w, hw, iw⟩ := p.toP
    obtain ⟨w', ew, pw⟩ := iw.hs e
    exact hw.N (.head ew (ih _ pw))

theorem wn_iff_N (t : T) : WN t ↔ N t := by
  constructor
  · intro ⟨u, p, n⟩
    induction p with
    | refl => exact normal_N _ n
    | step s _ ih => exact (ih n).expand _ s.par
  · exact N.wn

end Thirty.Standard
