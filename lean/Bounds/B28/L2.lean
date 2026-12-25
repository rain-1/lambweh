import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s27 : all 20 8 4 (pf 20 10 4 (good 200 cert)) = true := by decide +kernel
theorem s28 : all 20 9 4 (pf 20 9 4 (good 200 cert)) = true := by decide +kernel
theorem s29 : all 20 10 4 (pf 20 8 4 (good 200 cert)) = true := by decide +kernel
theorem s30 : all 20 11 4 (pf 20 7 4 (good 200 cert)) = true := by decide +kernel
theorem s31 : all 20 12 4 (pf 20 6 4 (good 200 cert)) = true := by decide +kernel
theorem s32 : all 20 13 4 (pf 20 5 4 (good 200 cert)) = true := by decide +kernel
theorem s33 : all 20 14 4 (pf 20 4 4 (good 200 cert)) = true := by decide +kernel
theorem s34 : all 20 15 4 (pf 20 3 4 (good 200 cert)) = true := by decide +kernel
theorem s35 : all 20 16 4 (pf 20 2 4 (good 200 cert)) = true := by decide +kernel
theorem s37 : all 21 19 4 (pl (good 200 cert)) = true := by decide +kernel
theorem s38 : all 21 2 3 (pf 21 17 3 (good 200 cert)) = true := by decide +kernel
theorem s39 : all 21 3 3 (pf 21 16 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
