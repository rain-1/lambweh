import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s211 : all 23 14 4 (pf 23 5 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s212 : all 23 15 4 (pf 23 4 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s213 : all 23 16 4 (pf 23 3 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s214 : all 23 17 4 (pf 23 2 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s216 : all 24 2 3 (pf 24 19 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s217 : all 24 3 3 (pf 24 18 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s218 : all 24 4 3 (pf 24 17 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s219 : all 24 5 3 (pf 24 16 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s220 : all 24 6 3 (pf 24 15 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s221 : all 24 7 3 (pf 24 14 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s222 : all 24 8 3 (pf 24 13 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s223 : all 24 9 3 (pf 24 12 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s224 : all 24 10 3 (pf 24 11 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound29
