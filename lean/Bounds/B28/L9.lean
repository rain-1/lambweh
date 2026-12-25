import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s123 : all 23 17 2 (pf 23 4 2 (good 200 cert)) = true := by decide +kernel
theorem s124 : all 23 18 2 (pf 23 3 2 (good 200 cert)) = true := by decide +kernel
theorem s125 : all 23 19 2 (pf 23 2 2 (good 200 cert)) = true := by decide +kernel
theorem s127 : all 22 18 5 (pl (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s128 : all 22 2 4 (pf 22 16 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s129 : all 22 3 4 (pf 22 15 4 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound28
