import Parity
import Std.Data.HashMap.Lemmas
import Theory.LambdaI
namespace Scan.Returns
open Limb.Trap Limb.Trap.Term Limb.Theory.LambdaI
open Scan.Parity (left right)
local infixl:70 " ◇ " => Term.app

def src2 := "010001101000010110000001111000011110011101010"
def src10 := "010001101000011001100000011110000111100110110"
def src11 := "010001101000011001100000011110000111100111010"
def B (p : Bool) (x y : Term) :=
  lam (lift 0 x ◇ (if p then lift 0 y ◇ var 0 else var 0 ◇ lift 0 y))
def J (p : Bool) (x y : Term) := lam (lift 0 x ◇ B p (lift 0 y) (var 0))
def H (p : Bool) (x : Term) := lam (J p (lift 0 x) (var 0))
def F (p fan : Bool) :=
  lam (if fan then var 0 ◇ H p (var 0) ◇ var 0 else var 0 ◇ (var 0 ◇ H p (var 0)))
def program (p fan : Bool) := lam (var 0 ◇ var 0) ◇ F p fan

theorem shL (x : Term) (i : Nat) :
    lift (i+1) (lift 0 x) = lift 0 (lift i x) := (lift_lift x (Nat.zero_le i)).symm
theorem shS (x a : Term) (i : Nat) :
    subst (i+1) (lift 0 a) (lift 0 x) = lift 0 (subst i a x) :=
  (lift_sub_lo x a (Nat.zero_le i)).symm
theorem bl (p x y i) : lift i (B p x y) = B p (lift i x) (lift i y) := by
  cases p <;> simp [B,lift,shL]
theorem bs (p x y i a) : subst i a (B p x y) = B p (subst i a x) (subst i a y) := by
  cases p <;> simp [B,subst,shS]
theorem jl (p x y i) : lift i (J p x y) = J p (lift i x) (lift i y) := by
  simp [J,lift,shL,bl]
theorem js (p x y i a) : subst i a (J p x y) = J p (subst i a x) (subst i a y) := by
  simp [J,subst,shS,bs]
theorem hl (p x i) : lift i (H p x) = H p (lift i x) := by simp [H,lift,shL,jl]
theorem hs (p x i a) : subst i a (H p x) = H p (subst i a x) := by simp [H,subst,shS,js]
abbrev Tags := List Nat
structure Shape where
  op : Nat
  x : Nat
  y : Nat
deriving DecidableEq, Hashable
structure DB where
  p : Bool
  fan : Bool
  vs : Std.HashMap Nat (List Shape)
  ids : Std.HashMap Shape Nat
  cs : Std.HashMap (Nat × Nat) Tags

def get (d : DB) (i j : Nat) := d.cs[(i,j)]?.getD []
def idOf (d : DB) (op x y : Nat) := d.ids[Shape.mk op x y]?.getD 0
def entry (d : DB) (i op x y : Nat) := 2 < i ∧ (⟨op,x,y⟩ : Shape) ∈ d.vs[i]?.getD []
def needs (d : DB) (is js rs : Tags) :=
  ∀ i ∈ is, ∀ j ∈ js, d.cs[(i,j)]? = some (get d i j) ∧ ∀ k ∈ get d i j, k ∈ rs
def nest (d : DB) (x a b : Nat) (rs : Tags) :=
  needs d [a] [b] (get d a b) ∧ needs d [x] (get d a b) rs
def good (d : DB) (i j : Nat) (r : Tags) :=
  (i = 1 → (j = 1 ∧ 1 ∈ r) ∨ (j ≠ 1 ∧ nest d 1 j 1 r)) ∧
  (i = 2 →
    let a := idOf d 2 j 0
    entry d a 2 j 0 ∧ needs d [j] [a] (get d j a) ∧
      (if d.fan then needs d (get d j a) [j] r else needs d [j] (get d j a) r)) ∧
  (∀ v ∈ d.vs[i]?.getD [],
    (v.op = 2 → ∃ k ∈ r, entry d k 3 v.x j) ∧
    (v.op = 3 → entry d (idOf d 4 v.y j) 4 v.y j ∧ needs d [v.x] [idOf d 4 v.y j] r) ∧
    (v.op = 4 → if d.p then nest d v.x v.y j r else nest d v.x j v.y r))
def correct (d : DB) := ∀ c ∈ d.cs.toList, good d c.1.1 c.1.2 c.2
instance (d : DB) (i j r : Tags) : Decidable (needs d i j r) := by unfold needs; infer_instance
instance (d : DB) (i o x y : Nat) : Decidable (entry d i o x y) := by unfold entry; infer_instance
instance (d : DB) (x a b : Nat) (r : Tags) : Decidable (nest d x a b r) := by unfold nest; infer_instance
instance (d : DB) (i j : Nat) (r : Tags) : Decidable (good d i j r) := by unfold good; infer_instance
instance (d : DB) : Decidable (correct d) := by unfold correct; infer_instance

theorem lookup (ck : correct d) (q : needs d is jsTags rs) (hi : i ∈ is) (hj : j ∈ jsTags) :
    good d i j (get d i j) ∧ ∀ k ∈ get d i j, k ∈ rs :=
  ⟨ck _ (Std.HashMap.mem_toList_iff_getElem?_eq_some.mpr (q _ hi _ hj).1),(q _ hi _ hj).2⟩

inductive V (d : DB) : Term → Nat → Prop
  | rigid : V d x 1
  | f : V d (F d.p d.fan) 2
  | h : V d x i → entry d k 2 i 0 → V d (H d.p x) k
  | j : V d x i → V d y j → entry d k 3 i j → V d (J d.p x y) k
  | b : V d x i → V d y j → entry d k 4 i j → V d (B d.p x y) k

theorem V.up (h : V d t i) : V d (lift 0 t) i := by
  induction h with
  | rigid => exact .rigid
  | f => rw [show lift 0 (F d.p d.fan) = F d.p d.fan by cases d.fan <;> simp [F,hl,lift]]; exact .f
  | h _ e a => rw [hl]; exact .h a e
  | j _ _ e a b => rw [jl]; exact .j a b e
  | b _ _ e a b => rw [bl]; exact .b a b e

inductive E (d : DB) : Term → Tags → Prop
  | val : V d x i → E d x [i]
  | incl : V d x i → i ∈ is → E d x is
  | ap : E d x i → E d y j → needs d i j r → E d (x ◇ y) r

theorem body (vx : V d t i) (vy : V d y j) (ne : i ≠ 1)
    (ok : good d i j r) : ∃ b, t = lam b ∧ E d (subst 0 y b) r := by
  cases vx with
  | rigid => contradiction
  | f =>
    obtain ⟨a,b,c⟩ := ok.2.1 rfl
    refine ⟨_,rfl,?_⟩
    split at c
    · rename_i e
      simp [subst,hs,e]
      exact .ap (.ap (.val vy) (.val (.h vy a)) b) (.val vy) c
    · rename_i e
      simp [subst,hs,e]
      exact .ap (.val vy) (.ap (.val vy) (.val (.h vy a)) b) c
  | h x e =>
    obtain ⟨_,m,a⟩ := (ok.2.2 _ e.2).1 rfl
    refine ⟨_,rfl,?_⟩
    simp [js,subst,sub_lift]
    exact .incl (.j x vy a) m
  | j x z e =>
    obtain ⟨a,b⟩ := (ok.2.2 _ e.2).2.1 rfl
    refine ⟨_,rfl,?_⟩
    simp [bs,subst,sub_lift]
    exact .ap (.val x) (.val (.b z vy a)) b
  | b x z e =>
    have a := (ok.2.2 _ e.2).2.2 rfl
    refine ⟨_,rfl,?_⟩
    split at a
    · rename_i eq
      simp [subst,sub_lift,eq]
      exact .ap (.val x) (.ap (.val z) (.val vy) a.1) a.2
    · rename_i eq
      simp [subst,sub_lift,eq]
      exact .ap (.val x) (.ap (.val vy) (.val z) a.1) a.2

theorem openSame (t : Term) (i : Nat) : subst i (var i) (lift (i+1) t) = t := by
  induction t generalizing i with
  | var k =>
    simp only [lift,subst]
    congr 1
    repeat' first | omega | split | (congr 1 <;> omega)
  | app _ _ a b => simp [lift,subst,a,b]
  | lam _ a => simp [lift,subst,a]

theorem quote (vx : V d t i) (ne : i ≠ 1)
    (q : good d i 1 r) : ∃ b, t = lam b ∧ E d b r := by
  obtain ⟨b,h,e⟩ := body vx.up (V.rigid (x := var 0)) ne q
  cases t with
  | lam a =>
    simp [lift] at h
    subst b
    rw [openSame] at e
    exact ⟨_,rfl,e⟩
  | _ => simp [lift] at h

def Result (d : DB) (s : Term) (i : Nat) :=
  ∃ x, Steps s x ∧ V d x i ∧ ∀ r, good d 1 i r → 1 ∈ r

def Spec (d : DB) (s : Term) := ∀ is, E d s is → ∃ i ∈ is, Result d s i

theorem onValue (ck : correct d) (v : V d t i)
    (ih : ∀ b, t = lam b → Spec d b) : Result d t i := by
  refine ⟨_,.refl,v,?_⟩
  intro r h
  rcases h.1 rfl with ⟨_,e⟩|⟨ne,a,b⟩
  · exact e
  obtain ⟨u,eq,g⟩ := quote v ne (lookup ck a (by simp) (by simp)).1
  obtain ⟨j,m,_,_,_,q⟩ := ih u eq _ g
  obtain ⟨o,le⟩ := lookup ck b (List.mem_singleton_self 1) m
  exact le _ (q _ o)

theorem verify (ck : correct d) (h : SN t) : ∀ s, Subterm s t → Spec d s := by
  have ht := h.toPlus
  induction ht with
  | intro t _ ih =>
    intro s
    induction s with
    | var n =>
      intro _ is e
      cases e with
      | val v => exact ⟨_,List.mem_singleton_self _,onValue ck v (by intros; contradiction)⟩
      | incl v m => exact ⟨_,m,onValue ck v (by intros; contradiction)⟩
    | lam a b =>
      intro sub is e
      have hh : ∀ u, lam a = lam u → Spec d u := by
        intro u eq
        cases eq
        exact b (Subterm.trans (.body .here) sub)
      cases e with
      | val v => exact ⟨_,List.mem_singleton_self _,onValue ck v hh⟩
      | incl v m => exact ⟨_,m,onValue ck v hh⟩
    | app f a lf la =>
      intro sub r e
      cases e with
      | val v => exact ⟨_,List.mem_singleton_self _,onValue ck v (by intros; contradiction)⟩
      | incl v m => exact ⟨_,m,onValue ck v (by intros; contradiction)⟩
      | ap ef ea q =>
        obtain ⟨i,mi,x,px,vx,_⟩ := lf (Subterm.trans (.left .here) sub) _ ef
        obtain ⟨j,mj,y,py,vy,qy⟩ := la (Subterm.trans (.right .here) sub) _ ea
        obtain ⟨ok,le⟩ := lookup ck q mi mj
        by_cases ne : i = 1
        · subst i
          exact ⟨1,le _ (qy _ ok),onValue ck V.rigid (by intros; contradiction)⟩
        obtain ⟨b,eq,g⟩ := body vx vy ne ok
        subst x
        have p := steps_trans_plus ((left px a).trans (right _ py)) (.single Beta.root)
        obtain ⟨_,pt,st⟩ := sub.plus_lift p
        obtain ⟨k,mk,u,w,z,o⟩ := ih _ pt (h.steps pt.steps) _ st _ g
        exact ⟨k,le _ mk,u,p.steps.trans w,z,o⟩

def ready (d : DB) := correct d ∧ needs d [2] [2] (get d 2 2) ∧ needs d [1] (get d 2 2) []
instance (d : DB) : Decidable (ready d) := by unfold ready; infer_instance

theorem sound (d : DB) (ck : ready d) : ¬ HasNormalForm (program d.p d.fan) := by
  intro hn
  have li : isLambdaI (program d.p d.fan) := by cases d.p <;> cases d.fan <;> decide +kernel
  have h := lambdaI_sn li hn
  have p : Beta (program d.p d.fan) (F d.p d.fan ◇ F d.p d.fan) := .root
  obtain ⟨_,m,_,_,_,q⟩ := verify ck.1 (h.step p) _ .here _ (.ap (.val .f) (.val .f) ck.2.1)
  obtain ⟨g,le⟩ := lookup ck.1 ck.2.2 (List.mem_singleton_self 1) m
  exact List.not_mem_nil (le _ (q _ g))
#print axioms sound

def insert (d : DB) : List Nat → DB
  | 0::i::j::r => {d with cs := d.cs.insert (i,j) r}
  | [i,o,x,y] =>
    let v := Shape.mk o x y
    {d with vs := d.vs.insert i (v :: d.vs[i]?.getD []), ids := d.ids.insert v i}
  | _ => d

def readTable (p fan : Bool) (s : String) : DB :=
  let ls := (s.splitOn "\n").map fun l => (l.splitOn " ").filterMap String.toNat?
  {ls.foldl insert ⟨p,fan,∅,∅,∅⟩ with p := p, fan := fan}
end Scan.Returns
