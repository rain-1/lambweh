import Delta

/-! A grade-zero call cannot expose a value. See Lambweh notes 119 and 179. -/
namespace Scan.Delay
open Limb.Trap Limb.Trap.Term Limb.Height
local infixl:70 " ◇ " => Term.app

def src := "010001101000010110000000011111001100111101010"

def body (x y a : Term) := x ◇ (a ◇ (y ◇ a))
def h (x : Term) := lam (lam (lam (body x (var 2) (var 0))))
def j (x y : Term) := lam (lam (body x y (var 0)))
def l (x y : Term) := lam (body x y (var 0))
def f := lam (var 0 ◇ h (var 3) ◇ var 0)

def grade (i j : Nat) := max (i-1) (j-2)
def price (i j : Nat) := max (max 1 i) (j-4)

inductive G : Term → Nat → Prop where
  | start : G f 1
  | first : G x i → G (h x) (max 1 i + 2)
  | second : G x i → G y k → G (j x y) (price i k + 1)
  | third : G x i → G y k → G (l x y) (price i k)
  | call : G x i → G y k → G (x ◇ y) (grade i k)

def Fixed (x : Term) := (∀ n, lift n x = x) ∧ (∀ n a, subst n a x = x)
theorem G.fixed (g : G t i) : Fixed t := by
  induction g with
  | start => constructor <;> intros <;> simp [f,h,body,lift,subst] <;> omega
  | first _ ih =>
    constructor <;> intros <;> simp [h,body,lift,subst,ih.1,ih.2] <;> omega
  | second _ _ p q | third _ _ p q | call _ _ p q =>
    constructor <;> intros <;> simp [j,l,body,lift,subst,p.1,p.2,q.1,q.2] <;> omega

theorem sf (g : G t i) : Head (f ◇ t) (t ◇ h t ◇ t) := by
  have p := Head.root (b := var 0 ◇ h (var 3) ◇ var 0) (a := t)
  simpa [f,subst,h,body,g.fixed.1] using p

theorem sh (a : G x i) (b : G y k) : Head (h x ◇ y) (j x y) := by
  have p := Head.root (b := lam (lam (body x (var 2) (var 0)))) (a := y)
  simpa [h,j,body,subst,a.fixed.2,b.fixed.1] using p

theorem sj (a : G x i) (b : G y k) (v : Term) : Head (j x y ◇ v) (l x y) := by
  have p := Head.root (b := lam (body x y (var 0))) (a := v)
  simpa [j,l,body,subst,a.fixed.2,b.fixed.2] using p

theorem sl (a : G x i) (b : G y k) (v : Term) : Head (l x y ◇ v) (body x y v) := by
  have p := Head.root (b := body x y (var 0)) (a := v)
  simpa [l,body,subst,a.fixed.2,b.fixed.2] using p

theorem copies (p : Steps x y) : Steps (x ◇ h x ◇ x) (y ◇ h y ◇ y) := by
  refine (p.context (fun u => u ◇ h x ◇ x) (fun d => .left (.left d))).trans ?_
  refine (p.context (fun u => y ◇ h u ◇ x) (fun d =>
    .left (.right (.body (.body (.body (.left d))))))).trans ?_
  exact p.context (fun u => y ◇ h y ◇ u) (fun d => .right d)

def Value (x : Term) := ∃ b, x = lam b

theorem positive (g : G v i) (val : Value v) : 1 ≤ i := by
  cases g <;> simp [price,Value] at * <;> omega

theorem diagonal (g : G v i) (val : Value v) :
    ∃ t k, Steps (v ◇ h v ◇ v) t ∧ G t k ∧ k ≤ i - 2 := by
  cases g with
  | start => exact ⟨_,_,.refl,.call (.call .start (.first .start)) .start,by decide⟩
  | first a =>
    refine ⟨_,_,.next (.left (sh a (.first (.first a))).beta)
      (.next (sj a (.first (.first a)) _).beta .refl),
      .third a (.first (.first a)),?_⟩
    unfold price; omega
  | second a b =>
    refine ⟨_,_,.next (.left (sj a b _).beta) .refl, .call (.third a b) (.second a b),?_⟩
    unfold grade; omega
  | third a b =>
    have c := G.first (.third a b)
    refine ⟨_,_,.next (.left (sl a b _).beta) .refl,
      .call (.call a (.call c (.call b c))) (.third a b),?_⟩
    unfold grade price; omega
  | call => simp [Value] at val

def Reached (t : Term) (i : Nat) := ∃ v k, Steps t v ∧ Value v ∧ G v k ∧ k ≤ i

theorem reached (n : Nat) :
    ∀ {t i m}, G t i → Stops t m → m ≤ n → Reached t i := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro t i m g s le
    induction g generalizing m with
    | start => exact ⟨_,_,.refl,⟨_,rfl⟩,.start,(Nat.le_refl _)⟩
    | first a => exact ⟨_,_,.refl,⟨_,rfl⟩,.first a,(Nat.le_refl _)⟩
    | second a b => exact ⟨_,_,.refl,⟨_,rfl⟩,.second a b,(Nat.le_refl _)⟩
    | third a b => exact ⟨_,_,.refl,⟨_,rfl⟩,.third a b,(Nat.le_refl _)⟩
    | @call x i y k gx gy ix _ =>
      obtain ⟨_,l₀,s₀⟩ := project s rfl
      obtain ⟨v,p,st,val,gv,bnd⟩ := ix s₀ (by omega)
      have left := st.context (fun u => u ◇ y) (fun d => .left d)
      obtain ⟨_,l₁,s₁⟩ := s.mono left
      have useStep : ∀ {u}, Head (v ◇ y) u →
          (∃ z d, Steps u z ∧ G z d ∧ d ≤ grade i k) → Reached (x ◇ y) (grade i k) := by
        rintro u head ⟨z,d,q,gz,dle⟩
        obtain ⟨_,l₂,s₂⟩ := s₁.tail head
        obtain ⟨r,l₃,s₃⟩ := s₂.mono q
        obtain ⟨a,b,w,va,ga,o⟩ := ih r (by omega) gz s₃ (Nat.le_refl _)
        exact ⟨a,b,left.trans (.next head.beta (q.trans w)),va,ga,by omega⟩
      cases gv with
      | start =>
        obtain ⟨_,l₂,s₂⟩ := s₁.tail (sf gy)
        obtain ⟨_,l₃,s₃⟩ := project s₂ rfl
        obtain ⟨r,l₄,s₄⟩ := project s₃ rfl
        obtain ⟨w,d,q,vw,gw,le'⟩ := ih r (by omega) gy s₄ (Nat.le_refl _)
        obtain ⟨a,b,hp,ga,hb⟩ := diagonal gw vw
        exact useStep (sf gy) ⟨_,_,(copies q).trans hp,ga,by unfold grade; omega⟩
      | first a =>
        apply useStep (sh a gy)
        exact ⟨_,_,.refl,.second a gy,by unfold grade price; omega⟩
      | second a b =>
        apply useStep (sj a b _)
        exact ⟨_,_,.refl,.third a b,by unfold grade; omega⟩
      | third a b =>
        apply useStep (sl a b _)
        refine ⟨_,_,.refl,.call a (.call gy (.call b gy)),?_⟩
        unfold grade price at *; omega
      | call => simp [Value] at val

def program := lam (var 0 ◇ var 0) ◇ f

theorem forever (n : Nat) : ¬ Stops program n := by
  intro s
  have p : Head program (f ◇ f) := .root
  obtain ⟨m,_,q⟩ := s.tail p
  obtain ⟨v,k,_,val,g,b⟩ := reached m (.call .start .start) q (Nat.le_refl _)
  have := positive g val
  unfold grade at b
  omega

theorem divergent : ¬ HasNormalForm program := by
  intro h
  obtain ⟨_,hs⟩ := standard h
  exact forever _ hs

#print axioms divergent
end Scan.Delay
