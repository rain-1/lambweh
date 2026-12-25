import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s611 : all 28 22 0 (pf 28 4 0 (good 200 cert)) = true := by decide +kernel
theorem s612 : all 28 23 0 (pf 28 3 0 (good 200 cert)) = true := by decide +kernel
theorem s613 : all 28 24 0 (pf 28 2 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
