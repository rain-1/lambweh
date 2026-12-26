import Returns

namespace Scan.Letter
open Limb.Trap Limb.Trap.Term Limb.Theory.LambdaI
open Scan.Parity (left right)
open Scan.Returns (shL shS)
local infixl:70 " ◇ " => Term.app

def src := "010001101000011000011100111000000111001111010"
def C (x y : Term) := lam (lift 0 x ◇ (lift 0 y ◇ var 0))
def b (x : Term) := lam (C (var 0) (lift 0 x))
def h (x : Term) := lam (lift 0 x ◇ (lift 0 x ◇ b (var 0)))
def F := lam (var 0 ◇ h (var 0))
def program := lam (var 0 ◇ var 0) ◇ F
def P := h F
def Q := h P
def W (x : Term) := C (h (b x)) x
def T (x : Term) := h (W x)
def dbl (x y : Term) := C (C (b y) x) x
def box (v g : Term) := dbl (b v) (C g v)
def R (v : Term) := box v (T (b v))
def Y (v z : Term) := box v (box v (b z))
local notation "↑₀" x:max => lift 0 x

@[simp] theorem cl (x y i) : lift i (C x y) = C (lift i x) (lift i y) := by
  simp [C,lift,shL]
@[simp] theorem cs (x y i a) : subst i a (C x y) = C (subst i a x) (subst i a y) := by
  simp [C,subst,shS]
@[simp] theorem bl (x i) : lift i (b x) = b (lift i x) := by simp [b,lift,shL]
@[simp] theorem bs (x i a) : subst i a (b x) = b (subst i a x) := by simp [b,subst,shS]
@[simp] theorem hl (x i) : lift i (h x) = h (lift i x) := by simp [h,lift,shL]
@[simp] theorem hs (x i a) : subst i a (h x) = h (subst i a x) := by simp [h,subst,shS]
theorem sc (x y z) : Beta (C x y ◇ z) (x ◇ (y ◇ z)) := by
  simpa [C,subst,sub_lift] using (Beta.root (b := lift 0 x ◇ (lift 0 y ◇ var 0)) (a := z))
theorem sb (x z) : Beta (b x ◇ z) (C z x) := by
  simpa [b,subst,sub_lift] using (Beta.root (b := C (var 0) (lift 0 x)) (a := z))
theorem sh (x z) : Beta (h x ◇ z) (x ◇ (x ◇ b z)) := by
  simpa [h,subst,sub_lift] using
    (Beta.root (b := lift 0 x ◇ (lift 0 x ◇ b (var 0))) (a := z))
theorem sf (x) : Beta (F ◇ x) (x ◇ h x) := by
  simpa [F,subst] using (Beta.root (b := var 0 ◇ h (var 0)) (a := x))

def Reach (x y : Term) := ∃ t, Steps x t ∧ Subterm y t
local infix:50 " ↝ " => Reach
theorem seq (p : x ↝ y) (q : y ↝ z) : x ↝ z := by
  obtain ⟨_,u,v⟩ := p
  obtain ⟨_,w,h⟩ := q
  obtain ⟨_,a,e⟩ := v.steps_lift w
  exact ⟨_,u.trans a,h.trans e⟩
instance : Trans Reach Reach Reach := ⟨seq⟩
theorem red (p : Steps x y) : x ↝ y := ⟨_,p,.here⟩
theorem arg (x y) : x ◇ y ↝ y := ⟨_,.refl,.right .here⟩
theorem one (p : Beta x y) : x ↝ y := red (.next p .refl)

inductive Last : Term → Prop
  | q : Last Q
  | c : Last x → Last (C y x)
theorem Last.up (p : Last x) : Last (lift 0 x) := by
  induction p with
  | q => rw [show lift 0 Q = Q by decide +kernel]; exact .q
  | c _ ih => rw [cl]; exact .c ih
theorem Last.hit (p : Last x) (y) : x ◇ y ↝ Q ◇ y := by
  induction p with
  | q => exact red .refl
  | c _ ih => exact seq (one (sc _ _ _)) (seq (arg _ _) ih)

theorem first (x) : Steps (P ◇ x) (W x ◇ T x) := by
  have a : Steps (F ◇ b x) (W x) := .next (sf _) (.next (sb _ _) .refl)
  exact .next (sh _ _) ((right _ a).trans (.next (sf _) .refl))

theorem actW (x z) : Steps (W x ◇ z) (dbl x (x ◇ z)) :=
  .next (sc _ _ _) (.next (sh _ _) (.next (.right (sb _ _)) (.next (sb _ _) .refl)))

theorem actB (v z) : Steps (W (b v) ◇ z) (box v z) :=
  .next (sc _ _ _) (.next (.right (sb _ _)) (.next (sh _ _)
    (.next (.right (sb _ _)) (.next (sb _ _) .refl))))

theorem actT (v z) : Steps (T (b v) ◇ z) (Y v z) :=
  .next (sh _ _) ((right _ (actB _ _)).trans (actB _ _))

theorem expose (v) : P ◇ (P ◇ b v) ↝ R v ◇ T (R v) := by
  have a : Steps (P ◇ b v) (R v) := (first _).trans (actB _ _)
  exact seq (red ((right _ a).trans (first _))) (seq (one (sc _ _ _)) (arg _ _))

theorem pair (v g a) : ∃ z, box v g ◇ a ↝ lift 0 v ◇ (lift 0 g ◇ z) := by
  let d := C g v
  let w := C (C a v) v
  have p : Steps (box v g ◇ a) (C w d) :=
    .next (sc _ _ _) (.next (sc _ _ _) (.next (.right (.right (sb _ _)))
      (.next (.right (sb _ _)) (.next (sb _ _) .refl))))
  have u : C w d ↝ lift 0 w ◇ (lift 0 d ◇ var 0) := ⟨_,.refl,.body .here⟩
  simp only [w,d,cl] at u
  refine ⟨lift 0 v ◇ var 0,seq (red p) (seq u ?_)⟩
  exact seq (one (sc _ _ _)) (seq (arg _ _) (one (.right (sc _ _ _))))

theorem finish (h : Last v) (z a) : ∃ t, Last t ∧ Y v z ◇ a ↝ Q ◇ t := by
  obtain ⟨x,u⟩ := pair v (box v (b z)) a
  simp only [box,dbl,cl,bl] at u
  let k := C (b (lift 0 z)) (lift 0 v)
  let r := b (lift 0 v)
  have p : Steps (dbl r k ◇ x) (C (r ◇ (r ◇ x)) k) :=
    .next (sc _ _ _) (.next (sc _ _ _) (.next (sb _ _) .refl))
  exact ⟨_,.c (.c h.up),seq u (seq (h.up.hit _) (red (right Q p)))⟩

theorem again (h : Last v) : ∃ t, Last t ∧ P ◇ (P ◇ b v) ↝ Q ◇ t := by
  obtain ⟨z,p⟩ := pair v (T (b v)) (T (R v))
  simp only [T,W,hl,bl,cl] at p
  have a : P ◇ (P ◇ b v) ↝ Q ◇ Y (lift 0 v) z :=
    seq (expose v) (seq p (seq (h.up.hit _) (red (right Q (actT _ _)))))
  let y := Y (lift 0 v) z
  obtain ⟨x,r⟩ := pair y (T (b y)) (T (R y))
  have e : lift 0 y = Y (lift 0 (lift 0 v)) (lift 0 z) := by
    simp only [y,Y,box,dbl,cl,bl]
  rw [e] at r
  obtain ⟨t,l,s⟩ := finish h.up.up (lift 0 z) (lift 0 (T (b y)) ◇ x)
  exact ⟨t,l,seq a (seq (one (sh P y)) (seq (expose y) (seq r s)))⟩

theorem start : ∃ v, Last v ∧ program ↝ Q ◇ v := by
  have p : Steps program (P ◇ Q) := .next .root (.next (sf _) (.next (sf _) .refl))
  have a : program ↝ T Q := seq (red (p.trans (first _))) (arg _ _)
  have u : T Q ↝ W Q ◇ (W Q ◇ b (var 0)) := by
    have e : lift 0 (W Q) = W Q := by decide +kernel
    unfold T h
    rw [e]
    exact ⟨_,.refl,.body .here⟩
  refine ⟨dbl Q (Q ◇ b (var 0)),Last.c Last.q,seq a (seq u ?_)⟩
  exact seq (red (right _ (actW Q _))) (seq (one (sc _ _ _)) (arg _ _))

theorem endless (h : SN t) : ∀ v, Last v → ¬ t ↝ Q ◇ v := by
  induction h with
  | intro t _ ih =>
    intro v hv p
    obtain ⟨_,u,f⟩ := p
    obtain ⟨t',a,s⟩ := f.beta_lift (sh P v)
    obtain ⟨w,l,z⟩ := again hv
    have next : t' ↝ Q ◇ w := seq ⟨_,.refl,s⟩ z
    have later (x) (step : Beta t x) (tail : Steps x t') : False :=
      ih x step w l (seq (red tail) next)
    cases u with
    | refl => exact later _ a .refl
    | next b c => exact later _ b (c.trans (.next a .refl))

theorem divergent : ¬ HasNormalForm program := by
  intro hn
  obtain ⟨v,h,r⟩ := start
  exact endless (lambdaI_sn (by decide +kernel) hn) v h r
#print axioms divergent
end Scan.Letter
