import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s228 : all 24 14 3 (pf 24 7 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s229 : all 24 15 3 (pf 24 6 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s230 : all 24 16 3 (pf 24 5 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s231 : all 24 17 3 (pf 24 4 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s232 : all 24 18 3 (pf 24 3 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s233 : all 24 19 3 (pf 24 2 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s235 : all 25 2 2 (pf 25 21 2 (good 200 cert)) = true := by decide +kernel
theorem s236 : all 25 3 2 (pf 25 20 2 (good 200 cert)) = true := by decide +kernel
theorem s237 : all 25 4 2 (pf 25 19 2 (good 200 cert)) = true := by decide +kernel
theorem s238 : all 25 5 2 (pf 25 18 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound30
