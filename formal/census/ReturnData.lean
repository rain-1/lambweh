import Returns
namespace Scan.Returns
def concrete := readTable false false (include_str "concrete.txt")
def abstractDB := readTable true false (include_str "abstract.txt")
def fanDB := readTable true true (include_str "fan.txt")
theorem check10 : ready concrete := by native_decide
theorem check11 : ready abstractDB := by native_decide
theorem check2 : ready fanDB := by native_decide

theorem divergent10 : ¬ Limb.Trap.HasNormalForm (program false false) :=
  sound concrete check10
theorem divergent11 : ¬ Limb.Trap.HasNormalForm (program true false) :=
  sound abstractDB check11
theorem divergent2 : ¬ Limb.Trap.HasNormalForm (program true true) :=
  sound fanDB check2
#print axioms divergent10
#print axioms divergent11
#print axioms divergent2
end Scan.Returns
