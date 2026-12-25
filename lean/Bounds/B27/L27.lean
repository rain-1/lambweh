import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s194 : all 23 13 3 (pf 23 6 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s195 : all 23 14 3 (pf 23 5 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s196 : all 23 15 3 (pf 23 4 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s197 : all 23 16 3 (pf 23 3 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s198 : all 23 17 3 (pf 23 2 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound27
