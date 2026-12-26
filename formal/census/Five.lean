import FortyFour
import Theory.Church

namespace Scan
open Limb.Trap Limb.Trap.Term Limb.Theory.Church
def five : BLC.Term :=
  .app (.lam (.app (.app (.var 0) (.lam (.app (.var 0)
     (.lam (.app (.var 0) (.var 1)))))) (.var 0)))
     (.lam (.lam (.app (.var 1) (.app (.var 1) (.var 0)))))

theorem five_bits : enc five = "0100010110000110000110110100000011100111010" := by decide +kernel

abbrev D := num 2

theorem expose : Steps (castTerm five) (app (app (app (app D D) D) D) D) := by
  refine .next .root ?_
  refine .next (.left .root) ?_
  refine .next .root ?_
  refine .next (.right .root) ?_
  refine .next (.right .root) ?_
  refine .next (.right (.body .root)) ?_
  refine .next (.right (.body (.left .root))) ?_
  refine .next .root ?_
  refine .next .root ?_
  refine .next (.left .root) ?_
  refine .next (.left .root) ?_
  refine .next .root ?_
  refine .next (.right .root) ?_
  exact .next .root .refl

set_option exponentiation.threshold 65536 in
theorem exact_five : Steps (castTerm five) (num (2 ^ 65536)) := by
  have two : Steps D (num 2) := .refl
  have four := pair two two (by decide)
  have sixteen := pair four two (by decide)
  have top := pair sixteen two (by decide)
  have pos : 0 < 65536 := by decide
  have last : Steps (app (app (app (app D D) D) D) D) (num (2 ^ 65536)) :=
    pair (a := 65536) top two pos
  exact expose.trans last

theorem five_normalizes : BLC.WN five :=
  (bridge five).mpr ⟨_,exact_five,normal _⟩

#print axioms five_normalizes
end Scan
