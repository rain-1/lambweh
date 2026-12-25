import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s233 : all 24 19 2 (pf 24 2 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s235 : all 25 2 1 (pf 25 21 1 (good 200 cert)) = true := by decide +kernel
theorem s236 : all 25 3 1 (pf 25 20 1 (good 200 cert)) = true := by decide +kernel
theorem s237 : all 25 4 1 (pf 25 19 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
