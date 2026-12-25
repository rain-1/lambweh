import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s250 : all 23 11 3 (pf 23 7 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s251 : all 23 12 3 (pf 23 6 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s252 : all 23 13 3 (pf 23 5 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s253 : all 23 14 3 (pf 23 4 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s254 : all 23 15 3 (pf 23 3 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s255 : all 23 16 3 (pf 23 2 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s257 : all 24 2 2 (pf 24 18 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s258 : all 24 3 2 (pf 24 17 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s259 : all 24 4 2 (pf 24 16 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound27
