import LastSwap

/-! On positive multiples of six the swapped program stops one application
    short of replaying the complete three-step loop. The surviving reversal
    block is normalizable, but cannot yield a Church numeral. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

private theorem sixRounds {n : Nat} (hn : Reversal.Big n) (k : Nat) :
    ∃ p, Reversal.Big p ∧ Red (nest (L n) (3*k) (C (B n))) (C p) := by
  induction k with
  | zero => exact ⟨_,base hn,.refl _⟩
  | succ k ih =>
    rw [Nat.mul_succ, Nat.add_comm (3*k), nest_add]
    obtain ⟨p,hp,r⟩ := ih
    obtain ⟨q,hq,_,s⟩ := Reversal.loop hn hp
    exact ⟨q,hq,(nest_congr _ _ r).trans s⟩

/-- S misses on every positive multiple of six, where J has its large hits. -/
theorem sixSwap {n : Nat} (hn : Reversal.Big n) : Miss (swapped ◇ C n) := by
  have hn6 := hn.1
  have hn0 := hn.2
  let k := (n-3)/3
  obtain ⟨p,hp,r⟩ := sixRounds hn k
  obtain ⟨d,rfl⟩ : ∃ d, p = d+2 := ⟨p-2, by have := hp.1; omega⟩
  have hd : 4 ≤ d := by have := hp.1; omega
  have pre := swapLast (n:=n) (i:=2+3*k) (by omega) (by unfold k; omega)
  rw [nest_add] at pre
  have b : Red (nest (L n) 2 (nest (L n) (3*k) (C (B n)))) (C n ◇ X n (d+1)) :=
    (nest_congr _ _ r).trans (((Red.refl _).app (first _ _)).trans (second n (d+1)))
  have st := (b.app (.refl R)).trans (church_apply _ _ _)
  have h2 : Red (nest (X n (d+1)) 2 R) (C (B n)) :=
    ((Red.refl _).app (turn n d R)).trans (Reversal.self hn _)
  obtain ⟨q,_,_,rq⟩ := Reversal.run (many hn (by omega : 3 ≤ d+1)).2 (base hn) (b12 hn) k
  have endRed : Red (nest (X n (d+1)) n R) (C q ◇ X n d) := by
    conv => lhs; arg 2; rw [show n = 1+(3*k+2) by unfold k; omega]
    rw [nest_add, nest_add]
    exact (nest_congr (X n (d+1)) 1 ((nest_congr _ _ h2).trans rq)).trans (turn n d _)
  have c := pre.trans (.ofRed (st.trans endRed))
  cases d with
  | zero => omega
  | succ i => exact blockMiss i c

theorem zeroBoth : Red (prog ◇ C 0) (C 0) ∧ Red (swapped ◇ C 0) (C 0) :=
  ⟨init 0,swapInit 0⟩

theorem oneBoth : Miss (prog ◇ C 1) ∧ Miss (swapped ◇ C 1) := by
  refine ⟨rowMiss (n:=1) 0 (.ofRed ((init 1).trans (first 1 1))),?_⟩
  exact wrappedMiss 0 (swapLast (n:=1) (i:=0) (by decide) rfl)

theorem twoBoth : Miss (prog ◇ C 2) ∧ Miss (swapped ◇ C 2) := by
  constructor
  · exact blockMiss (n:=2) (w:=2) 0
      (.ofRed ((init 2).trans (((Red.refl _).app (first 2 2)).trans (second 2 1))))
  · exact rowMiss (n:=2) 3 ((swapLast (n:=2) (i:=1) (by decide) rfl).trans
      (.ofRed (((first 2 4).app (.refl R)).trans (turn 2 3 R))))

#print axioms sixSwap
#print axioms zeroBoth
#print axioms oneBoth
#print axioms twoBoth
end Period.Credit
