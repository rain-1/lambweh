import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s763 : all 27 2 2 (pl (pf 28 22 1 (good 200 cert))) = true := by decide +kernel
theorem s765 : all 28 5 1 (pf 28 21 1 (good 200 cert)) = true := by decide +kernel
theorem s766 : all 27 4 2 (pl (pf 28 20 1 (good 200 cert))) = true := by decide +kernel
theorem s767 : all 27 2 1 (pf 27 2 1 (pf 28 20 1 (good 200 cert))) = true := by decide +kernel
theorem s769 : all 28 7 1 (pf 28 19 1 (good 200 cert)) = true := by decide +kernel
theorem s770 : all 28 8 1 (pf 28 18 1 (good 200 cert)) = true := by decide +kernel
theorem s771 : all 28 9 1 (pf 28 17 1 (good 200 cert)) = true := by decide +kernel
theorem s772 : all 28 10 1 (pf 28 16 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound30
