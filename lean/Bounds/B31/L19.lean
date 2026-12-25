import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s975 : all 28 2 1 (pf 28 24 1 (good 200 cert)) = true := by decide +kernel
theorem s976 : all 28 3 1 (pf 28 23 1 (good 200 cert)) = true := by decide +kernel
theorem s977 : all 27 2 2 (pl (pf 28 22 1 (good 200 cert))) = true := by decide +kernel
theorem s979 : all 28 5 1 (pf 28 21 1 (good 200 cert)) = true := by decide +kernel
theorem s980 : all 27 4 2 (pl (pf 28 20 1 (good 200 cert))) = true := by decide +kernel
theorem s981 : all 27 2 1 (pf 27 2 1 (pf 28 20 1 (good 200 cert))) = true := by decide +kernel
theorem s983 : all 28 7 1 (pf 28 19 1 (good 200 cert)) = true := by decide +kernel
theorem s984 : all 28 8 1 (pf 28 18 1 (good 200 cert)) = true := by decide +kernel
theorem s985 : all 28 9 1 (pf 28 17 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
