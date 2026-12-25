import Bounds.B28.Table
namespace BLC.Bound28
open Term
set_option maxRecDepth 100000
theorem s327 : all 26 2 1 (pf 26 22 1 (good 200 cert)) = true := by decide +kernel
theorem s328 : all 26 3 1 (pf 26 21 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound28
