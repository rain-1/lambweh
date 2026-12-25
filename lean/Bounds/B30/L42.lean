import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s1158 : all 28 2 2 (pf 28 22 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1159 : all 28 3 2 (pf 28 21 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s1160 : all 27 2 3 (pl (pf 28 20 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound30
