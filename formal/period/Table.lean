import Values

/-! No fitted periodicity assumption. Two pairs of steps reach a fixed point
    of the double-step operation. The identities hold at unbounded indices. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def O (i j : Nat) :=
  if i%4 = 1 then 0 else if i%4 = 3 then i-1 else if j%2 = 0 then 0 else i-1

theorem lowerT (i j : Nat) (hi : 0 < i) : T i j < max i j := by
  unfold T
  grind

private theorem two (i j : Nat) :
    T i (T i j) =
    if i%4 = 2 ∧ ((j%4 = 0 ∧ j ≠ 0) ∨ j%4 = 3) then j-2 else O i j := by
  unfold T O
  grind

theorem stable (i j : Nat) : T i (T i (O i j)) = O i j := by
  rw [two]
  unfold O
  grind

theorem fourSteps (i j : Nat) :
    T i (T i (T i (T i j))) = O i j := by
  rw [two i j]
  split
  · rw [two]
    unfold O
    grind
  · exact stable _ _

theorem orbitIndex (i j n : Nat) (hn : Big n) :
    iter (T i) n j = O i j := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    unfold Big at hn
    by_cases h : n = 4
    · subst n
      exact fourSteps i j
    obtain ⟨k, rfl⟩ : ∃ k, n = k+2 := ⟨n-2, by omega⟩
    rw [iter_succ, iter_succ, ih k (by omega) (by unfold Big; omega), stable]

theorem numericalIndex (i j : Nat) (hi : 0 < i) (hj : 0 < j)
    (mode : i = 1 ∨ i%4 = 2) : O j (i-1) = T i j := by
  unfold O T
  grind

theorem trailingIndex (i j : Nat) (hi : 0 < i) (mode : ¬(i = 1 ∨ i%4 = 2)) :
    O (i-2) j < i ∧
    (if O (i-2) j = 0 then i-1 else O (O (i-2) j) (i-1)) = T i j := by
  unfold O T
  grind

end Period
