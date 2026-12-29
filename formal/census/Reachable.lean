import InfinitePrefix
import BLC.Nonerase

/-! A grammar of reachable arguments for 45-A. See Lambweh note 189.
    Every reduction in the certificate is forward. -/
namespace Scan.Reachable
open BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def star (s t : Term) := lam (ren Nat.succ s ◇ var 0 ◇ ren Nat.succ t)
local infixl:74 " ⋆ " => star
def H (s : Term) := lam (lam (ren Nat.succ (ren Nat.succ s) ◇ (var 0 ⋆ var 1)))
def F := lam (var 0 ◇ H (var 0))
def program := lam (var 0 ◇ (var 0 ◇ var 0)) ◇ F
def A := H F
def B := H A
def C (x : Term) := A ◇ x
def V (t : Term) := H (B ⋆ t)
def W (t : Term) := H (B ⋆ t ⋆ B)
def P (t : Term) := t ⋆ V t
def S (t : Term) := t ⋆ W t
def R (t : Term) := P (S t)
def T := H (H (C B) ⋆ B)
def u := S T
def G (y : Term) := W T ⋆ y
def d (y z : Term) := T ⋆ (y ⋆ z)

theorem input : enc program = InfinitePrefix.a ∧ fvb program = 0 ∧ size program = 45 :=
  by decide +kernel

theorem shiftSub (s : Nat → Term) (t : Term) :
    sub (up s) (ren Nat.succ t) = ren Nat.succ (sub s t) := by
  rw [sub_ren, ren_sub]; rfl

theorem instShift (s t : Term) : inst (ren Nat.succ s) t = s := by
  unfold inst
  rw [sub_ren]; exact sub_var s

theorem subStar (σ : Nat → Term) (s t : Term) :
    sub σ (s ⋆ t) = sub σ s ⋆ sub σ t := by
  simp only [star, sub, shiftSub]; rfl

theorem starStep (s t a : Term) : Beta (s ⋆ t ◇ a) (s ◇ a ◇ t) := by
  refine Eq.mp (congrArg (Beta (s ⋆ t ◇ a)) ?_) (Beta.root _ _)
  change inst (ren Nat.succ s) a ◇ a ◇ inst (ren Nat.succ t) a = _
  rw [instShift, instShift]

theorem starRed (s t a : Term) : Red (s ⋆ t ◇ a) (s ◇ a ◇ t) :=
  .one (starStep s t a)

theorem firstH (s a : Term) :
    Beta (H s ◇ a) (lam (ren Nat.succ s ◇ (var 0 ⋆ ren Nat.succ a))) := by
  refine Eq.mp (congrArg (Beta (H s ◇ a)) ?_) (Beta.root _ _)
  simp only [inst, sub, shiftSub, subStar]
  rw [show sub (scons a var) (ren Nat.succ s) = s from instShift s a]
  rfl

theorem HRed (s a b : Term) : Red (H s ◇ a ◇ b) (s ◇ (b ⋆ a)) := by
  refine .step (.fn (firstH s a)) (.step (.root _ _) ?_)
  simp only [inst, sub, subStar]
  rw [show sub (scons b var) (ren Nat.succ s) = s from instShift s b,
      show sub (scons b var) (ren Nat.succ a) = a from instShift a b]
  exact .refl _

theorem FRed (s : Term) : Red (F ◇ s) (s ◇ H s) := by
  refine .step (.root _ _) ?_
  simp only [H, inst, sub, shiftSub, subStar]
  exact .refl _

theorem CRed (x y : Term) : Red (C x ◇ y) (y ◇ H (y ⋆ x) ◇ x) :=
  (HRed F x y).trans ((FRed _).trans (starRed _ _ _))

theorem BRed (x y : Term) : Red (B ◇ x ◇ y) (C (y ⋆ x)) := HRed A x y

theorem CB (x : Term) : Red (C x ◇ B) (C (P x)) :=
  (CRed x B).trans (BRed _ _)

theorem VRed (s a b : Term) : Red (V s ◇ a ◇ b) (C (s ⋆ (b ⋆ a))) :=
  (HRed _ a b).trans ((starRed _ _ _).trans (BRed _ _))

theorem WRed (s a b : Term) : Red (W s ◇ a ◇ b) (C (P (s ⋆ (b ⋆ a)))) :=
  (HRed _ a b).trans ((starRed _ _ _).trans
    ((((starRed _ _ _).trans (BRed _ _)).app (.refl _)).trans (CB _)))

theorem TRed (a b : Term) : Red (T ◇ a ◇ b) (C (R (b ⋆ a))) := by
  refine (HRed _ a b).trans ((starRed _ _ _).trans ((HRed _ _ _).trans ?_))
  refine (CRed _ _).trans (((starRed _ _ _).app (.refl _)).trans ?_)
  exact ((BRed _ _).app (.refl _)).trans (CB _)

theorem launch : Red program (C (P u)) := by
  refine .step (.root _ _) ?_
  change Red (F ◇ (F ◇ F)) _
  refine ((Red.refl F).app ((FRed F).trans (FRed A))).trans ?_
  refine (FRed (C B)).trans ((CRed _ _).trans ((HRed _ _ _).trans ?_))
  refine (CRed _ _).trans (((starRed _ _ _).app (.refl _)).trans ?_)
  exact ((BRed _ _).app (.refl _)).trans (CB _)

-- A non-strict obligation can pass to any subterm, and a strict one
-- must spend at least one contraction. No assumption of normality here.
def Pass (s t : Term) := ∀ {n}, Bound n s → Bound n t
def Drop (s t : Term) := ∀ {n}, Bound n s → ∃ m, m < n ∧ Bound m t

theorem spend {s t v} (p : Beta s t) (q : Pass t v) : Drop s v := by
  intro n h
  cases n with
  | zero => exact False.elim (h _ p)
  | succ n => exact ⟨n, Nat.lt_succ_self _, q (h _ p)⟩

theorem Drop.thenPass {s t v} (p : Drop s t) (q : Pass t v) : Drop s v := by
  intro n h
  obtain ⟨m,l,b⟩ := p h
  exact ⟨m,l,q b⟩

theorem hDrop (s a b : Term) : Drop (H s ◇ a ◇ b) (s ◇ (b ⋆ a)) := by
  apply spend (.fn (firstH s a))
  intro n h
  apply h.red
  refine .step (.root _ _) ?_
  simp only [inst, sub, subStar]
  rw [show sub (scons b var) (ren Nat.succ s) = s from instShift s b,
      show sub (scons b var) (ren Nat.succ a) = a from instShift a b]
  exact .refl _

-- Opening a star and identifying the fresh rigid name with free index 0
-- preserves the budget. Bound.ren lifts any step back through a renaming.
theorem openStar {s t n} (h : Bound n (s ⋆ t)) : Bound n (s ◇ var 0 ◇ t) := by
  have b := h.body.ren Nat.pred
  have unshift (r : Term) : ren Nat.pred (ren Nat.succ r) = r := by
    rw [ren_ren]
    exact ren_fix' r
  simp only [ren, unshift] at b
  exact b

/-- A finite description of an argument. Parameters are previously built trees. -/
inductive Tree (U : Term → Term) (J : Term → Term → Term) : Term → Prop where
  | seed {k} : (∀ a b, Drop (k ◇ a ◇ b) (U (b ⋆ a))) → Tree U J k
  | next {k y} : Tree U J y →
      (∀ a b, Drop (k ◇ a ◇ b) (J y (b ⋆ a))) → Tree U J k
  | fork {k y z} : Tree U J y → Tree U J z →
      (∀ a b, Drop (k ◇ a ◇ b) (y ◇ (b ⋆ a) ◇ z)) → Tree U J k
  | join {s t} : Tree U J s → Tree U J t → Tree U J (s ⋆ t)

inductive State (U : Term → Term) (J : Term → Term → Term) : Term → Prop where
  | one {y} : Tree U J y → State U J (U y)
  | two {y z} : Tree U J y → Tree U J z → State U J (J y z)
  | call {y a b} : Tree U J y → Tree U J a → Tree U J b → State U J (y ◇ a ◇ b)

/-- A general divergence test for three families of calls. -/
theorem grammar (U : Term → Term) (J : Term → Term → Term)
    (stepU : ∀ y, ∃ k, Drop (U y) (J y k) ∧ ∀ a b, Drop (k ◇ a ◇ b) (J y (b ⋆ a)))
    (stepJ : ∀ y z, ∃ k, Drop (J y z) (y ◇ k ◇ z) ∧
                  ∀ a b, Drop (k ◇ a ◇ b) (y ◇ (b ⋆ a) ◇ z))
    {t} (init : ∃ k, Pass t (U k) ∧ ∀ a b, Drop (k ◇ a ◇ b) (U (b ⋆ a)))
    (ne : nonErase t = true) : ¬ WN t := by
  have nextState : ∀ {v}, State U J v → ∃ w, Drop v w ∧ State U J w := by
    intro v hv
    cases hv with
    | @one y hy =>
      obtain ⟨k,p,q⟩ := stepU y
      exact ⟨_,p,.two hy (.next hy q)⟩
    | @two y z hy hz =>
      obtain ⟨k,p,q⟩ := stepJ y z
      exact ⟨_,p,.call hy (.fork hy hz q) hz⟩
    | call hy ha hb =>
      cases hy with
      | seed f => exact ⟨_,f _ _,.one (.join hb ha)⟩
      | next h f => exact ⟨_,f _ _,.two h (.join hb ha)⟩
      | fork h g f => exact ⟨_,f _ _,.call h (.join hb ha) g⟩
      | join h g => exact ⟨_,spend (.fn (starStep _ _ _)) (fun b => b.fn),.call h ha g⟩
  have unbounded : ∀ n v, State U J v → ¬ Bound n v := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hv b
      obtain ⟨w,p,q⟩ := nextState hv
      obtain ⟨m,l,c⟩ := p b
      exact ih m l w q c
  intro wt
  obtain ⟨n,b⟩ := wt.bound ne
  obtain ⟨k,p,q⟩ := init
  exact unbounded n (U k) (.one (.seed q)) (p b)

-- P and S fit the same template. Wrap is either identity or P.
structure Gate (e w : Term) (wrap : Term → Term) : Prop where
  act : ∀ a b, Red (w ◇ a ◇ b) (C (wrap (e ⋆ (b ⋆ a))))
  expose : ∀ s, Pass (wrap s) s
  apply : ∀ s a, Pass (wrap s ◇ a) (s ◇ a)

theorem gateV (e) : Gate e (V e) id :=
  ⟨VRed e, fun _ {_} h => h, fun _ _ {_} h => h⟩

theorem gateW (e) : Gate e (W e) P :=
  ⟨WRed e, fun _ {_} h => (openStar h).fn.fn,
    fun _ _ {_} h => (h.red (starRed _ _ _)).fn⟩

def Returns (e : Term) := ∀ a, ∃ i, Red (e ◇ a) (C i)
def Twice (e : Term) := ∀ a, ∃ i, Red (e ◇ a) (C i) ∧ Returns i

theorem gateRed {e w wrap} (g : Gate e w wrap) {x p} (r : Red (e ◇ x) (C p)) :
    Red (e ◇ x ◇ w) (C (wrap (e ⋆ (p ⋆ H (w ⋆ p))))) :=
  (r.app (.refl _)).trans ((CRed p w).trans (g.act _ _))

theorem lifted {e w wrap} (g : Gate e w wrap) (h : Returns e) : Returns (e ⋆ w) := by
  intro a
  obtain ⟨_,r⟩ := h a
  exact ⟨_,(starRed _ _ _).trans (gateRed g r)⟩

-- The two uses of the same freshly opened variable can share its index
-- by openStar. Only the existence of *a* payload of each C matters.
theorem inside {e w wrap p} (g : Gate e w wrap) (r : Red (e ◇ var 0) (C p)) :
    Pass (e ⋆ w) (p ◇ H (p ⋆ H (w ⋆ p) ⋆ p) ◇ H (w ⋆ p) ◇ p) := by
  intro n h
  have b := g.expose _ ((openStar h).red (gateRed g r)).arg
  have c := (openStar b).red (r.app (.refl _))
  exact (c.red (CRed _ _)).red ((starRed _ _ _).app (.refl _))

theorem feedback {e w wrap} (g : Gate e w wrap) (h : Twice e) :
    ∃ k, Pass (e ⋆ w) (e ◇ k) ∧ ∀ a b, Drop (k ◇ a ◇ b) (e ◇ (b ⋆ a)) := by
  obtain ⟨p,r,l⟩ := h (var 0)
  let f := H (w ⋆ p)
  obtain ⟨i,ri⟩ := l (H (p ⋆ f ⋆ p))
  let j := i ⋆ H (f ⋆ i)
  let q := wrap (e ⋆ (p ⋆ j))
  obtain ⟨k,rk⟩ := l (H (p ⋆ q))
  have peel (v) : Pass (q ◇ v) (e ◇ v) := by
    intro n b
    exact ((g.apply _ _ b).red (starRed _ _ _)).fn
  refine ⟨H (q ⋆ k),?_,?_⟩
  · intro n b
    have b₁ := (inside g r b).red ((ri.app (.refl _)).app (.refl _))
    have b₂ := b₁.red ((CRed i f).app (.refl _))
    have b₃ := b₂.red ((HRed _ _ _).app (.refl _))
    have b₄ := b₃.red ((starRed _ _ _).app (.refl _))
    have b₅ : Bound n (C q ◇ p) := b₄.red ((g.act j p).app (.refl _))
    have b₆ := (b₅.red (CRed _ _)).red (rk.app (.refl _))
    exact peel _ (b₆.red (CRed _ _)).fn
  · intro a b
    refine Drop.thenPass (hDrop _ a b) ?_
    intro n hn
    exact peel _ (hn.red (starRed _ _ _)).fn

theorem dRed (y z a) : Red (d y z ◇ a) (C (R (y ⋆ z ⋆ a))) :=
  (starRed _ _ _).trans (TRed _ _)

theorem twiceG (y) : Twice (G y) := by
  intro z
  exact ⟨P (d y z), (starRed _ _ _).trans (WRed _ _ _),
    lifted (gateV _) (fun a => ⟨_,dRed y z a⟩)⟩

theorem twiceU : Twice u := by
  intro y
  have g : Returns (G y) := by
    intro z
    obtain ⟨i,r,_⟩ := twiceG y z
    exact ⟨i,r⟩
  exact ⟨R (G y), (starRed _ _ _).trans (TRed _ _),
    lifted (gateV _) (lifted (gateW _) g)⟩

theorem start :
    ∃ k, Pass program (u ◇ k) ∧ ∀ a b, Drop (k ◇ a ◇ b) (u ◇ (b ⋆ a)) := by
  obtain ⟨k,p,q⟩ := feedback (gateV u) twiceU
  refine ⟨k,?_,q⟩
  intro n h
  exact p (h.red launch).arg

theorem first (y) :
    ∃ k, Drop (u ◇ y) (G y ◇ k) ∧ ∀ a b, Drop (k ◇ a ◇ b) (G y ◇ (b ⋆ a)) := by
  obtain ⟨k,p,q⟩ := feedback (gateW _) (twiceG y)
  refine ⟨k,spend (starStep _ _ _) ?_,q⟩
  intro n h
  exact p (openStar (h.red (TRed _ _)).arg).fn.fn

theorem stripR (y z x v) : Pass (R (y ⋆ z ⋆ x) ◇ v) (y ◇ v ◇ z) := by
  intro n b
  have b₁ := (b.red (starRed _ _ _)).fn
  have b₂ := (b₁.red (starRed _ _ _)).fn
  exact ((b₂.red (starRed _ _ _)).fn).red (starRed _ _ _)

theorem second (y z) :
    ∃ k, Drop (G y ◇ z) (y ◇ k ◇ z) ∧
        ∀ a b, Drop (k ◇ a ◇ b) (y ◇ (b ⋆ a) ◇ z) := by
  let r := R (y ⋆ z ⋆ var 0)
  let f := H (V (d y z) ⋆ r)
  refine ⟨H (r ⋆ f ⋆ r),spend (starStep _ _ _) ?_,?_⟩
  · intro n h
    have b := (h.red (WRed _ _ _)).arg
    exact stripR y z _ _ (inside (gateV _) (dRed y z _) b).fn.fn
  · intro a b
    refine Drop.thenPass (hDrop _ a b) ?_
    intro n h
    have c := (h.red (starRed _ _ _)).fn
    exact stripR y z _ _ (c.red (starRed _ _ _)).fn

theorem divergent : ¬ WN program :=
  grammar (fun y => u ◇ y) (fun y z => G y ◇ z) first second start (by decide +kernel)

theorem result : ∃ t, enc t = InfinitePrefix.a ∧ fvb t = 0 ∧ size t = 45 ∧ ¬ WN t :=
  ⟨program,input.1,input.2.1,input.2.2,divergent⟩

#print axioms result

/-- Add just the new decision to the earlier classifier. -/
def extend (old : String → Option Bool) (s : String) : Option Bool :=
  if s = InfinitePrefix.a then some false else old s

open InfinitePrefix in
theorem sound {old : String → Option Bool}
    (prior : ∀ {s b}, old s = some b → Valid s b)
    {s b} (h : extend old s = some b) : Valid s b := by
  unfold extend at h
  split at h
  · subst s
    cases h
    exact ⟨program,input.1,input.2.1,Nat.le_of_eq input.2.2,by simp [divergent]⟩
  · exact prior h

theorem remaining {old : String → Option Bool} {s : String} {other : Prop}
    (different : other → s ≠ InfinitePrefix.a)
    (prior : old s = none ↔ other ∨ s ∈ [InfinitePrefix.a, InfinitePrefix.c]) :
    extend old s = none ↔ other ∨ s = InfinitePrefix.c := by
  unfold extend
  split
  · subst s
    have no : ¬ other := fun h => different h rfl
    simp [no, show InfinitePrefix.a ≠ InfinitePrefix.c by decide +kernel]
  · rename_i h
    simp [prior,h]

-- Compose the two kernel proofs, parameterized by the earlier census.
def both (old : String → Option Bool) := extend (InfinitePrefix.extend old)

theorem soundBoth {old : String → Option Bool}
    (prior : ∀ {s b}, old s = some b → InfinitePrefix.Valid s b)
    {s b} (h : both old s = some b) : InfinitePrefix.Valid s b :=
  sound (InfinitePrefix.sound prior) h

theorem through45 {old : String → Option Bool} {s : String} {other : Prop}
    (diffA : other → s ≠ InfinitePrefix.a)
    (diffB : other → s ≠ InfinitePrefix.src)
    (prior : old s = none ↔ other ∨
      s ∈ [InfinitePrefix.a, InfinitePrefix.src, InfinitePrefix.c]) :
    both old s = none ↔ other ∨ s = InfinitePrefix.c :=
  remaining diffA (InfinitePrefix.remaining diffB prior)

theorem exact45 {old : String → Option Bool} {t : Term}
    (prior : old (enc t) = none ↔ enc t ∈
      [InfinitePrefix.a, InfinitePrefix.src, InfinitePrefix.c]) :
    both old (enc t) = none ↔ enc t = InfinitePrefix.c := by
  simpa only [false_or] using
    (through45 (other := False) (old := old) (s := enc t) False.elim False.elim
      (by simpa only [false_or] using prior))

#print axioms soundBoth
#print axioms through45
#print axioms exact45
end Scan.Reachable
