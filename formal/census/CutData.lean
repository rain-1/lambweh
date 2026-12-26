import CutCheck
namespace Scan.Cut
def data6 : String := include_str "cuts6.txt"
def data5 : String := include_str "cuts5.txt"

theorem check6 : replay true data6 := by native_decide
theorem check5 : replay false data5 := by native_decide
theorem halts6 : A (program true) := replaySound true data6 check6
theorem halts5 : A (program false) := replaySound false data5 check5
#print axioms halts6
#print axioms halts5
end Scan.Cut
