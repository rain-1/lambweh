import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s240 : all 23 18 4 (pl (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s241 : all 23 2 3 (pf 23 16 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s242 : all 23 3 3 (pf 23 15 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s243 : all 23 4 3 (pf 23 14 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s244 : all 23 5 3 (pf 23 13 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s245 : all 23 6 3 (pf 23 12 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s246 : all 23 7 3 (pf 23 11 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s247 : all 23 8 3 (pf 23 10 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s248 : all 23 9 3 (pf 23 9 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s249 : all 23 10 3 (pf 23 8 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound27
