import Blocks
import Trees

/-! The two literal programs act on *two* sorts of objects, Church numerals
    and iteration blocks. The action on blocks is derived from the action
    on numerals by the same theorem in both examples. -/
namespace Square
open BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def D := C 2
def L := branch D
def S := branch L
def p46 := lam (var 0 ◇ var 0) ◇ S
def p48 := lam (var 0 ◇ var 0 ◇ var 0 ◇ var 0 ◇ var 0) ◇ L

def src46 := "0100011010000101100001011000000111001110101010"
def src48 := "010001010101101010101000010110000001110011101010"

theorem input46 : Scan.enc p46 = src46 ∧ fvb p46 = 0 ∧ size p46 = 46 := by decide +kernel
theorem input48 : Scan.enc p48 = src48 ∧ fvb p48 = 0 ∧ size p48 = 48 := by decide +kernel

theorem Lnum (n : Nat) (p : 0 < n) : Red (L ◇ C n) (C (f n)) :=
  (branch_apply D (C n) (fun _ => rfl)).trans
    (((church_pow n 2 p (by decide)).app (.refl _)).trans
      (church_pow (2^n) n (Nat.pow_pos (by decide)) p))

theorem f_pos (n : Nat) (hn : 0 < n) : 0 < f n := Nat.pow_pos hn

theorem Snum (n : Nat) (p : 0 < n) : Red (S ◇ C n) (C (R n)) :=
  (branch_apply L (C n) (fun _ => rfl)).trans (numbers L f Lnum f_pos n n p).1

theorem Rpos (n : Nat) (p : 0 < n) : 0 < R n := (numbers L f Lnum f_pos n n p).2

/-- For *any* numeral transformer, the other occurrence of its block
    survives. Acting on two gives the multiplier for that very block. -/
theorem update (A : Term) (u : Nat → Nat)
    (act : ∀ i, 0 < i → Red (A ◇ C i) (C (u i)))
    (pos : ∀ i, 0 < i → 0 < u i) (i : Nat) :
    Conv (L ◇ block A i) (block A (i * iter u i 2)) :=
  (Conv.ofRed ((branch_apply D (block A i) (fun _ => rfl)).trans
    ((numbers A u act pos i 2 (by decide)).1.app (.refl _)))).trans
      (blocks A i (iter u i 2))

theorem Lblock (i : Nat) : Conv (L ◇ block L i) (block L (g i)) :=
  update L f Lnum f_pos i

theorem Sblock (i : Nat) : Conv (L ◇ block S i) (block S (h i)) :=
  update S R Snum Rpos i

theorem LL : Red (L ◇ L) (block L 16) :=
  (branch_apply D L (fun _ => rfl)).trans ((Lnum 2 (by decide)).app (.refl _))

theorem spine (n : Nat) (p : 0 < n) :
    Conv (block L n ◇ L) (block L (iter g (n-1) 16)) := by
  cases n with
  | zero => exact False.elim (Nat.lt_irrefl 0 p)
  | succ j =>
    refine (Conv.ofRed (church_apply (j+1) L L)).trans ?_
    change Conv (nest L (j+1) L) (block L (iter g j 16))
    rw [nest_add L j 1 L]
    exact (Conv.ofRed (nest_congr L j LL)).trans (orbit L (block L) g Lblock j 16)

theorem triple : Conv (L ◇ L ◇ L) (block L k3) :=
  ((Conv.ofRed LL).left L).trans (spine 16 (by decide))

theorem four : Conv (L ◇ L ◇ L ◇ L) (block L k4) :=
  (triple.left L).trans (spine k3 (Nat.lt_of_lt_of_le (by decide : 0 < 16) k3_large))

theorem five : Conv (L ◇ L ◇ L ◇ L ◇ L) (block L k5) :=
  (four.left L).trans (spine k4 (Nat.lt_of_lt_of_le (by decide : 0 < 16) k4_large))

theorem spine_program : Conv p48 (block L k5) :=
  (Conv.ofRed (show Red p48 (L ◇ L ◇ L ◇ L ◇ L) from .step (.root _ _) (.refl _))).trans five

/-- Beta under the binder, without eta. -/
theorem S1 : Red (block S 1) S :=
  (church_first 1 S).trans (.lam (.step (.root _ _) (.refl _)))

theorem square_start : Red p46 (L ◇ L ◇ L ◇ S) :=
  .step (.root _ _) (.step (.root _ _) (.step (.fn (.root _ _)) (.refl _)))

theorem square_program : Conv p46 (block S e) :=
  ((((Conv.ofRed square_start).trans (triple.left S)).trans
    (Conv.ofRed (church_apply k3 L S))).trans
      (Conv.ofRed (nest_congr L k3 S1)).symm).trans
        (orbit L (block S) h Sblock k3 1)

end Square
