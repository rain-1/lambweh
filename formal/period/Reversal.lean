import Depth

/-! A numeral is converted to a reversal stack of its own height.
    Three steps later a new numeral starts the same process again. -/
namespace Period.Reversal
open Square BLC BLC.Term Feedback Bounds Growth
local infixl:70 " ◇ " => Term.app

def R := lam (lam (var 0 ◇ var 1))
def prog := lam (var 0 ◇ lam (var 0 ◇ R ◇ var 1) ◇ var 0)
def L (n : Nat) := lam (var 0 ◇ R ◇ C n)
def X (n i : Nat) := nest R i (C n)
def B (n : Nat) := n^n

theorem input : Scan.enc prog = "00010110000101100000011011011010" ∧
    fvb prog = 0 ∧ size prog = 32 := by decide +kernel

variable {n z d p : Nat}

theorem init (n : Nat) : Red (prog ◇ C n) (nest (L n) n (C n)) := by
  refine .step (.root _ _) ?_
  simp only [inst, sub, up, scons, ren_C]
  exact church_apply _ _ _

theorem turn (n i : Nat) (t : Term) :
    Red (X n (i+1) ◇ t) (t ◇ X n i) := by
  refine .step (.fn (.root _ _)) (.step (.root _ _) ?_)
  have cancel : sub (scons t var) (ren Nat.succ (nest R i (C n))) = X n i := by
    rw [sub_ren]
    exact sub_var _
  simp only [inst, sub, up, scons, cancel]
  exact .refl _

def Big (n : Nat) := 6 ≤ n ∧ n % 6 = 0

theorem self (hn : Big n) (i : Nat) :
    Red (X n i ◇ X n i) (C (B n)) := by
  induction i with
  | zero => exact church_pow _ _ (by have := hn.1; omega) (by have := hn.1; omega)
  | succ i ih => exact (turn n i _).trans ((turn n i _).trans ih)

theorem power6 (hn : Big n) (hz : 1 ≤ z) : Big (n^z) ∧ 6*z ≤ n^z := by
  obtain ⟨h, r⟩ := hn
  cases z with
  | zero => omega
  | succ z =>
    rw [Nat.pow_succ]
    have hp := Nat.lt_of_lt_of_le (Nat.lt_two_pow_self (n := z))
      (Nat.pow_le_pow_left (by omega : 2 ≤ n) z)
    have h6 := Nat.mul_le_mul h hp
    rw [Nat.mul_comm n] at h6
    exact ⟨⟨by omega, by rw [Nat.mul_mod, r]; simp⟩, h6⟩

theorem base (hn : Big n) : Big (B n) := (power6 hn (by have := hn.1; omega : 1 ≤ n)).1

def Hits (t : Term) (b : Nat) := ∃ y, Big y ∧ b ≤ y ∧ Red t (C y)

theorem move {t s : Term} {a b : Nat} (h : Red t s) (hit : Hits s a) (le : b ≤ a) :
    Hits t b := by
  obtain ⟨y,hy,ly,r⟩ := hit
  exact ⟨y,hy,Nat.le_trans le ly,h.trans r⟩


def Act (n d k : Nat) :=
  ∀ z, Big z → Hits (nest (X n d) k (C z)) (6 * G (d-1) (z/6))

theorem run {k a : Nat} (h : Act n d k) (hz : Big z) (ha : 6*a ≤ z) (i : Nat) :
    Hits (nest (X n d) (k*i) (C z)) (6 * iter (G (d-1)) i a) := by
  induction i with
  | zero => exact ⟨z,hz,ha,.refl _⟩
  | succ i ih =>
    rw [Nat.mul_succ, Nat.add_comm (k*i), nest_add]
    obtain ⟨y,hy,ly,r⟩ := ih
    exact move (nest_congr _ _ r) (h _ hy) (Nat.mul_le_mul_left 6 (G_mono _ (by omega)))

theorem one (hn : Big n) : Act n 1 1 := by
  intro z hz
  have a := hz.1
  obtain ⟨hp,_⟩ := power6 hn (by omega : 1 ≤ z)
  have low : 6 * G (1-1) (z/6) ≤ n^z := by
    change 6*(z/6*(z/6)) ≤ n^z
    have := Nat.mul_le_mul (show 6*(z/6) ≤ z by omega) (show z/6 ≤ z by omega)
    rw [Nat.mul_assoc] at this
    apply Nat.le_trans this
    have h := Nat.le_of_lt (Nat.lt_two_pow_self (n := z))
    have s := Nat.mul_le_mul h h
    rw [← Nat.pow_two (2^z), ← Nat.pow_mul, Nat.mul_comm z 2, Nat.pow_mul] at s
    exact Nat.le_trans s (Nat.pow_le_pow_left (by have := hn.1; omega : 4 ≤ n) _)
  exact ⟨_,hp,low,(turn n 0 _).trans (church_pow _ _ (by omega) (by have := hn.1; omega))⟩

theorem two_steps (hn : Big n) (hz : Big z) (i : Nat) :
    Red (nest (X n (i+2)) 2 (C z)) (nest (X n (i+1)) (z-1) (C (B n))) := by
  have h := (turn n (i+1) (C z)).app (Red.refl (X n (i+1)))
  have a := (turn n (i+1) (X n (i+2) ◇ C z)).trans (h.trans (church_apply _ _ _))
  rw [show z = z-1+1 by have := hz.1; omega, nest_add] at a
  rw [Nat.sub_add_cancel (by have := hz.1; omega : 1 ≤ z)] at a
  exact a.trans (nest_congr _ _ (self hn _))

theorem b12 (hn : Big n) : 6*2 ≤ B n := by
  have := hn.1
  have := (power6 hn (by omega : 1 ≤ n)).2
  unfold B
  omega

theorem reach {k i : Nat} (h : Act n d k) (hn : Big n) (le : z/6 ≤ i) :
    Hits (nest (X n d) (k*i) (C (B n))) (6*G (d-1+1) (z/6)) := by
  have r : Rising (G (d-1)) := ⟨G_grows _,fun _ _ _ l => G_mono _ l⟩
  exact move (.refl _) (run h (base hn) (b12 hn) i)
    (Nat.mul_le_mul_left 6 (r.more (Nat.le_refl _) le))

theorem two (hn : Big n) : Act n 2 2 := by
  intro z hz
  have a := reach (z := z) (one hn) hn (show z/6 ≤ z-1 by have := hz.1; omega)
  rw [Nat.one_mul] at a
  exact move (two_steps hn hz 0) a (Nat.le_refl _)

def Pair (n d : Nat) :=
  ∀ z, Big z → ∃ w, Big w ∧ 6*G (d-1) (z/6) ≤ w ∧
    Red (nest (X n d) 2 (C z)) (C w ◇ X n 1)

theorem initial_pair (hn : Big n) : Pair n 3 := by
  intro z hz
  obtain ⟨a,b⟩ := hz
  obtain ⟨w,hw,lo,r⟩ := reach (z := z) (two hn) hn
    (show z/6 ≤ (z-2)/2 by omega)
  refine ⟨w,hw,lo,(two_steps hn ⟨a,b⟩ 1).trans ?_⟩
  rw [show z-1 = 1+2*((z-2)/2) by omega, nest_add]
  exact (nest_congr _ _ r).trans (turn _ _ _)

theorem next_pair (hn : Big n) (hd : 3 ≤ d) (h : Pair n d) (g : Act n d 3) :
    Pair n (d+1) := by
  intro z hz
  obtain ⟨a,b⟩ := hz
  obtain ⟨w,hw,lo,r⟩ := reach (z := z) g hn (show z/6 ≤ (z-3)/3 by omega)
  obtain ⟨u,hu,low,e⟩ := h _ hw
  rw [Nat.sub_add_cancel (by omega : 1 ≤ d)] at lo
  have ge : w ≤ u := by
    have := hw.2
    have hh := hw.1
    by_cases h2 : 2 ≤ w/6
    · have := G_grows (d-1) _ h2
      omega
    · have hg : 2 ≤ G (d-1) (w/6) := by
        rw [show d-1 = (d-2)+1 by omega, G_succ]
        exact Nat.le_trans (Nat.le_add_right _ _) (iter_grows (G_grows _) _)
      omega
  have p := two_steps hn (z := z) ⟨a,b⟩ (d-1)
  rw [show d-1+2 = d+1 by omega, show d-1+1 = d by omega] at p
  refine ⟨u,hu,Nat.le_trans lo ge,p.trans ?_⟩
  rw [show z-1 = 2+3*((z-3)/3) by omega, nest_add]
  exact (nest_congr _ _ r).trans e

theorem finish_pair (hn : Big n) (h : Pair n (d+2))
    (start : Hits (nest (X n d) n (C n)) 0) : Act n (d+2) 3 := by
  intro z hz
  obtain ⟨w, hw, lw, p⟩ := h z hz
  have r := (turn n (d+1) _).trans ((p.app (.refl (X n (d+1)))).trans
    (church_apply w _ _))
  have a := (turn n 0 (X n (d+1))).trans (turn n d (C n))
  have b := (turn n 0 (X n 1 ◇ X n (d+1))).trans ((a.app (.refl (C n))).trans
    (church_apply n _ _))
  have launch := move b start (Nat.le_refl _)
  have tail (i : Nat) : Hits (nest (X n 1) i (nest (X n 1) 2 (X n (d+1)))) (i+2) := by
    induction i with
    | zero =>
      obtain ⟨y,hy,_,e⟩ := launch
      exact ⟨y,hy,by have := hy.1; omega,e⟩
    | succ i ih =>
      obtain ⟨y,hy,ly,e⟩ := ih
      obtain ⟨big,lb⟩ := power6 hn (by omega : 1 ≤ y)
      exact ⟨_,big,by omega, ((Red.refl _).app e).trans
        ((turn n 0 _).trans (church_pow _ _ (by omega) (by have := hn.1; omega)))⟩
  have t := tail (w-2)
  rw [← nest_add, Nat.sub_add_cancel (by have := hw.1; omega : 2 ≤ w)] at t
  exact move r t lw

theorem many (hn : Big n) (hd : 3 ≤ d) : Pair n d ∧ Act n d 3 := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    have pair : Pair n d := by
      by_cases eq : d = 3
      · rw [eq]; exact initial_pair hn
      · have prev := ih (d-1) (by omega) (by omega)
        have h := next_pair hn (by omega : 3 ≤ d-1) prev.1 prev.2
        rwa [Nat.sub_add_cancel (by omega : 1 ≤ d)] at h
    refine ⟨pair, ?_⟩
    have start : Hits (nest (X n (d-2)) n (C n)) 0 := by
      have use {i k : Nat} (h : Act n i k) (e : k*(n/k) = n) :
          Hits (nest (X n i) n (C n)) 0 := by
        have r := run h hn (by omega : 6*0 ≤ n) (n/k)
        rw [e] at r
        exact move (.refl _) r (Nat.zero_le _)
      have := hn.2
      by_cases eq : d = 3
      · rw [eq]; exact use (one hn) (by omega)
      by_cases eq' : d = 4
      · rw [eq']; exact use (two hn) (by omega)
      exact use (ih (d-2) (by omega) (by omega)).2 (by omega)
    rw [show d = d-2+2 by omega] at pair ⊢
    exact finish_pair hn pair start

theorem loop (hn : Big n) (hp : Big p) : Hits (nest (L n) 3 (C p)) (6*G (p-2) 2) := by
  have hn6 := hn.1
  have hn0 := hn.2
  have hp6 := hp.1
  have a : Red (L n ◇ C p) (X n p) := by
    refine .step (.root _ _) ?_
    simp only [inst, sub, sub_C]
    exact church_apply _ _ _
  have s (i : Nat) : Red (X n (i+1) ◇ R) (X n (i+1)) := turn n i R
  let d := p-2
  have e : p = d+2 := by unfold d; omega
  rw [e] at a
  have b : Red (L n ◇ (L n ◇ C (d+2))) (C n ◇ X n (d+1)) := by
    refine ((Red.refl _).app a).trans (.step (.root _ _) ?_)
    simp only [inst, sub, sub_C]
    exact ((s (d+1)).app (.refl _)).trans (turn n (d+1) _)
  have st : Red (nest (L n) 3 (C (d+2))) (nest (X n (d+1)) n R ◇ C n) := by
    refine ((Red.refl _).app b).trans (.step (.root _ _) ?_)
    simp only [inst, sub, sub_C]
    exact (church_apply _ _ _).app (.refl _)
  have h2 : Red (nest (X n (d+1)) 2 R) (C (B n)) :=
    ((Red.refl _).app (s d)).trans (self hn _)
  have hd : 4 ≤ d := by omega
  let k := (n-3)/3
  have h := run (many hn (by omega : 3 ≤ d+1)).2 (base hn) (b12 hn) k
  obtain ⟨q,hq,lq,rq⟩ := h
  have cq : 6*G d 2 ≤ q := by
    have g : Rising (G d) := ⟨G_grows _,fun _ _ _ l => G_mono _ l⟩
    exact Nat.le_trans (Nat.mul_le_mul_left 6 (g.more (Nat.le_refl 2)
      (show 1 ≤ k by unfold k; omega))) lq
  have first : Red (nest (X n (d+1)) n R) (C q ◇ X n d) := by
    conv => lhs; arg 2; rw [show n = 1+(3*k+2) by unfold k; omega]
    rw [nest_add, nest_add]
    exact (nest_congr (X n (d+1)) 1 ((nest_congr _ _ h2).trans rq)).trans (turn n d _)
  have last := run (many hn (by omega : 3 ≤ d)).2 hn (by omega : 6*1 ≤ n) (q/3)
  rw [show 3*(q/3) = q by have := hq.2; omega] at last
  have gl : 1+q/3 ≤ iter (G (d-1)) (q/3) 1 := by
    suffices h : ∀ i, 1+i ≤ iter (G (d-1)) i 1 from h _
    intro i
    induction i with
    | zero => exact Nat.le_refl _
    | succ i ih =>
      rw [iter_succ]
      by_cases eq : i = 0
      · subst i
        rw [show d-1 = d-2+1 by omega, G_succ]
        exact Nat.le_trans (Nat.le_add_right _ _) (iter_grows (G_grows _) _)
      have := G_grows (d-1) (iter (G (d-1)) i 1) (by omega)
      omega
  rw [e]
  exact move (st.trans ((first.app (.refl _)).trans (church_apply _ _ _))) last
    (by change 6*G d 2 ≤ _; omega)

theorem row2 (i : Nat) : i + 4 ≤ G i 2 := by
  induction i with
  | zero => exact Nat.le_refl _
  | succ i ih =>
    have := G_index i (Nat.le_refl 2)
    omega

theorem rounds (hn : Big n) (k : Nat) :
    Hits (nest (L n) (3*(k+1)) (C n)) (iter (scale 0) k (n+5) + 4) := by
  induction k with
  | zero =>
    have := row2 (n-2)
    have := hn.1
    exact move (.refl _) (loop hn hn) (by rw [iter_zero]; omega)
  | succ k ih =>
    obtain ⟨p,hp,l,r⟩ := ih
    let x := iter (scale 0) k (n+5)
    have hn6 := hn.1
    have low := (rising 0).start (by omega : 2 ≤ n+5) k
    have hx : 2 ≤ x := by unfold x; omega
    have lx : x ≤ p-3 := by unfold x; omega
    have a := row2 (p-3)
    have e : G x x ≤ G (p-2) 2 := by
      rw [show p-2 = (p-3)+1 by omega]
      exact Nat.le_trans (levels lx hx) (G_mono (p-3) (by omega : x ≤ G (p-3) 2))
    have step := G_grows x x hx
    rw [Nat.mul_succ, Nat.add_comm (3*(k+1)), nest_add]
    exact move (nest_congr _ _ r) (loop hn hp) (by change G x x + 4 ≤ _; omega)

/-- On every positive multiple of six, the literal output is large enough
    to cover even the following five cutoffs in the record experiment. -/
theorem witness (hn : Big n) :
    ∃ z, Big z ∧ iter (scale 0) (n/3-1) (n+5) < z ∧
      Result (prog ◇ C n) (C z) (5*z+6) := by
  obtain ⟨z,hz,lo,r⟩ := rounds hn (n/3-1)
  rw [show 3*(n/3-1+1) = n by obtain ⟨h,e⟩ := hn; omega] at r
  exact ⟨z,hz,by omega, numeral ((init _).trans r)⟩

#print axioms input
#print axioms witness
end Period.Reversal
