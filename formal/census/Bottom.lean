import Delays
namespace Scan.Bottom
open Limb.Trap Limb.Trap.Term Limb.Height
open Scan.Delay (Fixed)
local infixl:70 " ◇ " => Term.app

def src := "010001101000011000010111001110011100011000110"
def K (x : Term) := lam x
def H (x : Term) := lam (x ◇ (x ◇ (x ◇ K (var 1))) ◇ K (var 1))
def F := lam (var 0 ◇ H (var 1))
def program := lam (var 0 ◇ var 0) ◇ F

structure Row where
  i : Nat
  j : Nat
  r : Nat
  a : Nat
  u : Nat
  v : Nat
  w : Nat

structure Table where
  val : Array (Nat × Nat)
  rows : List Row

def Table.atId (d : Table) (i : Nat) := d.val[i]?.getD (0,0)
def call (d : Table) (i j r : Nat) :=
  (i == 0 && r == 0) || d.rows.any (fun z => z.i == i && z.j == j && z.r == r)
def valid (d : Table) (z : Row) : Bool :=
  let (op,x) := d.atId z.i
  if op = 1 then
    0 < z.a && d.atId z.a == (2,z.j) && call d z.j z.a z.r
  else if op = 2 then
    0 < z.a && d.atId z.a == (3,z.j) && call d x z.a z.u && call d x z.u z.v &&
      call d x z.v z.w && call d z.w z.a z.r
  else op == 3 && z.r == x

inductive G (d : Table) : Term → Nat → Prop
  | f : d.atId 1 = (1,0) → G d F 1
  | h : G d x i → 0 < k → d.atId k = (2,i) → G d (H x) k
  | k : G d x i → 0 < k → d.atId k = (3,i) → G d (K x) k
  | ap : G d x i → G d y j → call d i j r → G d (x ◇ y) r

theorem fixedG (g : G d t i) : Fixed t := by
  induction g with
  | f => constructor <;> intros <;> simp [F,H,K,lift,subst] <;> omega
  | h _ _ _ a => constructor <;> intros <;> simp [H,K,lift,subst,a.1,a.2] <;> omega
  | k _ _ _ a => constructor <;> intros <;> simp [K,lift,subst,a.1,a.2]
  | ap _ _ _ a b => constructor <;> intros <;> simp [lift,subst,a.1,a.2,b.1,b.2]

theorem lookup (ck : d.rows.all (valid d)) (nz : 0 < i) (h : call d i j r) :
    ∃ a u v w, valid d ⟨i,j,r,a,u,v,w⟩ := by
  simp [call,Nat.ne_of_gt nz] at h
  obtain ⟨⟨i,j,r,a,u,v,w⟩,m,⟨hi,hj⟩,hr⟩ := h
  simp only at hi hj hr
  subst_vars
  exact ⟨_,_,_,_,List.all_eq_true.mp ck _ m⟩

def Active (d : Table) (t : Term) (i : Nat) :=
  0 < i ∧ ∀ {y j r}, G d y j → call d i j r → ∃ u, Head (t ◇ y) u ∧ G d u r

theorem progress (ck : d.rows.all (valid d)) (g : G d t i) :
    Active d t i ∨ ∃ u, Head t u ∧ G d u i := by
  induction g with
  | f e =>
    left
    refine ⟨by decide,?_⟩
    intro y j r gy p
    obtain ⟨a,u,v,w,z⟩ := lookup ck (by decide) p
    simp [valid,e] at z
    have s := Head.root (b := var 0 ◇ H (var 1)) (a := y)
    exact ⟨_,by simpa [F,H,K,subst,(fixedG gy).1] using s,
      G.ap gy (.h gy z.1.1 z.1.2) z.2⟩
  | @h x i k gx n e _ =>
    left
    refine ⟨n,?_⟩
    intro y j r gy p
    obtain ⟨a,u,v,w,z⟩ := lookup ck n p
    simp [valid,e] at z
    obtain ⟨⟨⟨⟨⟨na,ea⟩,pu⟩,pv⟩,pw⟩,pr⟩ := z
    have ka := G.k gy na ea
    have s := Head.root (b := x ◇ (x ◇ (x ◇ K (var 1))) ◇ K (var 1)) (a := y)
    exact ⟨_,by simpa [H,K,subst,(fixedG gy).1,(fixedG gx).2] using s,
      G.ap (.ap gx (.ap gx (.ap gx ka pu) pv) pw) ka pr⟩
  | @k x i k gx n e _ =>
    left
    refine ⟨n,?_⟩
    intro y j r gy p
    obtain ⟨a,u,v,w,z⟩ := lookup ck n p
    simp [valid,e] at z
    subst r
    exact ⟨x,by simpa [K,(fixedG gx).2] using (Head.root (b := x) (a := y)),gx⟩
  | ap _ gy p ih _ =>
    right
    rcases ih with a|⟨_,h,g⟩
    · exact a.2 gy p
    · exact ⟨_,.left h,.ap g gy p⟩

theorem sound (d : Table) (ck : d.rows.all (valid d)) (e : d.atId 1 = (1,0))
    (p : call d 1 1 0) : ¬ HasNormalForm program := by
  have bad (n) : ∀ t, G d t 0 → ¬ Stops t n := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro t g s
      rcases progress ck g with a|⟨u,h,f⟩
      · exact Nat.lt_irrefl _ a.1
      obtain ⟨k,l,w⟩ := s.tail h
      exact ih k l u f w
  intro hn
  obtain ⟨_,s⟩ := standard hn
  have h : Head program (F ◇ F) := .root
  obtain ⟨n,_,v⟩ := s.tail h
  exact bad n _ (.ap (.f e) (.f e) p) v

def data (s : String) := (s.splitOn "\n").map fun l => (l.splitOn " ").filterMap String.toNat?
def pair : List Nat → Option (Nat × Nat)
  | [a,b] => some (a,b)
  | _ => none
def row : List Nat → Option Row
  | [a,b,c,d,e,f,g] => some ⟨a,b,c,d,e,f,g⟩
  | _ => none

def db : Table where
  val := ((data (include_str "values.txt")).filterMap pair).toArray
  rows := (data (include_str "bottom.txt")).filterMap row

def ready (d : Table) :=
  d.rows.all (valid d) = true ∧ d.atId 1 = (1,0) ∧ call d 1 1 0 = true
instance (d : Table) : Decidable (ready d) := by unfold ready; infer_instance

theorem checked : ready db := by native_decide
theorem divergent : ¬ HasNormalForm program :=
  sound db checked.1 checked.2.1 checked.2.2
#print axioms sound
#print axioms divergent
end Scan.Bottom
