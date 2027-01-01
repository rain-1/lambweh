import Sandwich

/-! The latest even input is the unique maximizer for every cutoff from four. -/
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app

private theorem threeSize {x : Nat} (hx : 9 ≤ x) {w : T}
    (r : Red (P ⬝ C 3) w) (f : Normal w) : bits w ≤ Odd.cost 4 x 4 := by
  have paid : Odd.total 3 ≤ 40*x*x :=
    Nat.le_trans (by decide : Odd.total 3 ≤ 40*9*9) (Nat.mul_le_mul (Nat.mul_le_mul_left _ hx) hx)
  obtain ⟨b,l,_,s,p⟩ := Odd.finalState (u:=3) (x:=x) (by decide) rfl hx (by omega)
  have size := Nat.le_trans s (Odd.compress hx paid)
  have g : x ≤ Odd.cost 4 x 2 := Odd.larger hx _ _
  change Rep 3 2 b (P ⬝ C 3) at p
  obtain ⟨a,h,rigid,c⟩ := Upper.readCap (by decide) (by decide)
    (Nat.le_trans (by decide : 2 ≤ 3) l) p (Nat.le_trans (by omega) g)
    (Nat.le_trans (by omega) g) (Nat.le_trans (by omega) g) size 3
  rw [← Odd.plus] at c
  rw [Standard.same r f h rigid.1]
  exact c

private theorem threeRoom : Odd.cost 4 10 4 < A 8 := by
  have h (x : Nat) (hx : x=8) : Odd.cost 4 (x+2) 4 < A x := by
    have room := Upper.room (by omega : 7 ≤ x) (by omega : 4+1 ≤ x)
    rw [show x-5+1=4 by omega] at room
    exact Nat.lt_of_le_of_lt (Nat.le_add_right _ _) room
  exact h 8 rfl

private theorem early (j : Nat) (hj : j ≤ 3) (ej : j<2 ∨ j=3)
    {w : T} (r : Red (P ⬝ C j) w) (f : Normal w) : bits w < A 8 := by
  rcases (show j=0 ∨ j=1 ∨ j=3 by omega) with rfl|rfl|rfl
  · rw [Standard.same r f zero trivial]
    exact Nat.lt_trans (by decide : 4 < 8) (Upper.diagonalGrows 8 (by decide))
  · rw [Standard.same r f Odd.one.1 Odd.one.2.2]
    have up := Odd.rank (by decide : 0 < 8) (by decide : 2 ≤ 8)
    rw [Odd.rowTwo] at up
    exact Nat.lt_of_lt_of_le (by decide : 17 < 8*2^8) up
  exact Nat.lt_of_le_of_lt (threeSize (x:=10) (by decide) r f) threeRoom

private theorem pastFirst (x k : Nat) (hx : 0 < x) (hk : 1 ≤ k) :
    A x ≤ it A x k := by
  have g := Odd.climbs A Upper.diagonalGrows (Nat.lt_trans hx
    (Upper.diagonalGrows x hx)) (k-1)
  rw [show k=1+(k-1) by omega,Odd.addSteps]
  exact Nat.le_trans (Nat.le_add_right _ _) g

private theorem priorEven (n j : Nat) (en : n%2=0) (ej : j%2=0)
    (hj : 2 ≤ j) (lt : j<n) {w v : T}
    (r : Red (P ⬝ C n) w) (f : Normal w) (p : Red (P ⬝ C j) v) (q : Normal v) :
    6 * bits v < bits w := by
  induction n using Nat.strongRecOn generalizing w with
  | ind n ih =>
    obtain ⟨a,g,_,_,s⟩ := total (n-2)
    have r' := r
    rw [← Nat.sub_add_cancel (by omega : 2 ≤ n)] at r'
    have h := consecutive (n-2) (by omega) (by omega) g s r' f
    by_cases e : j = n-2
    · subst j
      rwa [Standard.same p q g s]
    have := ih (n-2) (by omega) (by omega) (by omega) g s
    omega

theorem winner (n j : Nat) (hn : 4 ≤ n) (en : n%2=0)
    (hj : j ≤ n+1) (ne : j ≠ n) {w v : T}
    (r : Red (P ⬝ C n) w) (f : Normal w) (p : Red (P ⬝ C j) v) (q : Normal v) :
    6 * bits v < bits w := by
  by_cases small : j<2 ∨ j=3
  · have s := early j (by omega) small p q
    obtain ⟨_,_,_,_,h,_,g,_,l⟩ := general n 8 (by omega) (by omega) en
    rw [Standard.same h g r f] at l
    have lo := pastFirst 8 (n/2-1) (by decide) (by omega)
    have hlt := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_lt_of_le s lo) (by decide : 0 < 6)
    exact Nat.lt_of_lt_of_le hlt (Nat.le_trans (Nat.le_add_right _ 6) l)
  by_cases even : j%2=0
  · exact priorEven n j en even (by omega) (by omega) r f p q
  obtain ⟨_,_,a,b,_,_,c,d,_,s⟩ := peaks n j hn en (by omega) (by omega) (by omega)
  rwa [Standard.same a b r f,Standard.same c d p q] at s

theorem running (N : Nat) (h : 4 ≤ N) :
    let n := 2*(N/2)
    ∃ w, Red (P ⬝ C n) w ∧ Standard.Eval (P ⬝ C n) w ∧ Closed w ∧ Normal w ∧
      bits w < it A (n+5) (N/2) ∧
      ∀ j, j ≤ N → j ≠ n → ∀ v, Red (P ⬝ C j) v → Normal v → 6 * bits v < bits w := by
  let n := 2*(N/2)
  have hn : 4 ≤ n := by omega
  have en : n%2=0 := by omega
  obtain ⟨_,a,c,f,_,b⟩ := Upper.upper (by omega) en
  rw [show n/2=N/2 by omega] at b
  exact ⟨_,a,Standard.evaluate a f,c,f,b,
    fun j _ ne _ p q => winner n j hn en (by omega) ne a f p q⟩

#print axioms Thirty.running
