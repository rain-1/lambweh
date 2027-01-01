import Main
import Odd

namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app

/-- At every even n from four, compare with any odd input in [5, 4n-5].
In particular this covers both adjacent odd inputs. -/
theorem peaks (n j : Nat) (hn : 4 ≤ n) (en : n%2=0)
    (hj : 5 ≤ j) (ej : j%2=1) (h : j+5 ≤ 4*n) :
    ∃ w b, Red (P ⬝ C n) (lam w) ∧ Normal (lam w) ∧ Closed (lam w) ∧
      (∀ y, w ≠ lam y) ∧ Red (P ⬝ C j) (C (j^b)) ∧
      Normal (C (j^b)) ∧ Closed (C (j^b)) ∧
      6 * bits (C (j^b)) < bits (lam w) := by
  obtain ⟨_,_,_,w,r,c,f,s,g⟩ := extended n (j+5) h (by omega) en
  obtain ⟨b,_,_,p,l,q,_,z⟩ := Odd.numerical hj ej
  have up : A (j+5) ≤ it A (j+5) (n/2-1) := by
    have hg : ∀ t, 0 < t → t < A t := fun t => Odd.grows t t
    have hp := hg (j+5) (by omega)
    have k := Odd.climbs A hg (by omega : 0 < A (j+5)) (n/2-2)
    rw [show n/2-1=1+(n/2-2) by omega,Odd.addSteps]
    exact Nat.le_trans (Nat.le_add_right _ _) k
  exact ⟨w,b,r,f,c,s,p,q,l,by omega⟩

#print axioms Thirty.peaks
