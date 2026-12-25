import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s251 : all 23 12 3 (pf 23 6 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s252 : all 23 13 3 (pf 23 5 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s253 : all 23 14 3 (pf 23 4 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s254 : all 23 15 3 (pf 23 3 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s255 : all 23 16 3 (pf 23 2 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound26
