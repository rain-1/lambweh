import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s88 : all 22 18 3 (pf 22 2 3 (good 200 cert)) = true := by decide +kernel
theorem s90 : all 22 19 4 (pl (pl (good 200 cert))) = true := by decide +kernel
theorem s91 : all 22 2 3 (pf 22 17 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s92 : all 22 3 3 (pf 22 16 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s93 : all 22 4 3 (pf 22 15 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s94 : all 22 5 3 (pf 22 14 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound28
